// functions/api/line-webhook.js
// รับคำสั่งจากไลน์กลุ่ม แล้วให้น้องเด่นทองเปลี่ยนการตั้งค่าตัวเอง
// น้องตอบเฉพาะข้อความที่ขึ้นต้นด้วย /  แชทปกติจะไม่ตอบ
//
// Webhook URL ที่ต้องตั้งใน LINE:  https://plan-mkt.pages.dev/api/line-webhook
//
// ต้องตั้งค่าใน Cloudflare Pages > Settings:
//   LINE_TOKEN           (Secret)  Channel access token
//   LINE_CHANNEL_SECRET  (Secret)  Channel secret (ใช้ยืนยันว่าข้อความมาจาก LINE จริง)
//   LINE_GROUP_ID        (Text)    กลุ่มหลัก (กลุ่มอื่นที่เชิญน้องเข้าไปจะเพิ่มเองอัตโนมัติ)
//   KV binding ชื่อ DENTHONG       ที่เก็บการตั้งค่า

const SITE = 'https://plan-mkt.pages.dev/';
const CATS = {
  send: 'ส่งงาน', // รวมแก้งาน (เปลี่ยนลิงก์งาน)
  status: 'สถานะ',
  shoot: 'วันถ่าย',
  new: 'งานใหม่',
  post: 'โพสต์',
  edit: 'แก้ไขงาน',
};
const ALL_CATS = Object.keys(CATS);
const STATUS_EMOJI = { 'For Review': '🔴', Editing: '🟡', Approved: '🟢', 'In Queue': '⚪' };

const HELP = [
  '🦷 คำสั่งของน้องเด่นทอง',
  '',
  '/ตั้งค่า  ดูการตั้งค่าตอนนี้',
  '/ปิดแจ้งเตือน  หยุดแจ้งเตือนทั้งหมด',
  '/เปิดแจ้งเตือน  แจ้งเตือนตามเดิม',
  '/แจ้งเฉพาะ ส่งงาน สถานะ  เลือกเรื่องที่จะแจ้ง',
  '   (เลือกได้: ' + Object.values(CATS).join(', ') + ')',
  '/แจ้งทั้งหมด  แจ้งทุกเรื่อง',
  '/ปิดเวลา 22:00-08:00  ไม่แจ้งช่วงเวลานี้',
  '/ยกเลิกปิดเวลา  แจ้งได้ตลอดเวลา',
  '/สรุปงาน  สรุปจำนวนงานแต่ละสถานะ',
  '/งานของ ชื่อ  งานที่ยังไม่เสร็จของคนนั้น',
  '/กลุ่มที่แจ้ง  ดูว่าแจ้งกี่กลุ่ม',
  '/ไอดีกลุ่ม  ดู Group ID ของกลุ่มนี้',
  '/หยุดแจ้งกลุ่มนี้ · /แจ้งกลุ่มนี้  เปิด/ปิดเฉพาะกลุ่มนี้',
  '/ช่วยเหลือ  แสดงคำสั่งทั้งหมด',
].join('\n');

async function loadSettings(env) {
  const def = { on: true, cats: ['send'], quiet: null };
  if (!env.DENTHONG) return def;
  return { ...def, ...((await env.DENTHONG.get('settings', 'json')) || {}) };
}
async function saveSettings(env, s) {
  if (!env.DENTHONG) throw new Error('no-kv');
  await env.DENTHONG.put('settings', JSON.stringify(s));
}

function describe(s) {
  return [
    '⚙️ การตั้งค่าน้องเด่นทอง',
    `แจ้งเตือน: ${s.on ? '✅ เปิด' : '⛔ ปิด'}`,
    `แจ้งเรื่อง: ${s.cats.map((c) => CATS[c] || c).join(', ') || '-'}`,
    `ปิดเวลา: ${s.quiet || 'ไม่ได้ตั้ง (แจ้งได้ตลอด)'}`,
  ].join('\n');
}

async function readTasks(request) {
  const r = await fetch(new URL('/api/tasks', request.url), {
    headers: { 'cache-control': 'no-store', 'x-denthong': 'skip' },
  });
  return ((await r.json()) || {}).rows || [];
}

// รายชื่อกลุ่มที่แจ้งเตือน (groups) และกลุ่มที่สั่งหยุดแจ้ง (muted) เก็บใน KV
async function setGroup(env, gid, on, auto = false) {
  if (!env.DENTHONG) throw new Error('no-kv');
  const groups = (await env.DENTHONG.get('groups', 'json')) || [];
  const muted = (await env.DENTHONG.get('muted', 'json')) || [];
  if (auto && (groups.includes(gid) || muted.includes(gid))) return; // มีอยู่แล้ว / สั่งหยุดไว้
  const g = groups.filter((x) => x !== gid);
  const m = muted.filter((x) => x !== gid);
  if (on) g.push(gid);
  else if (!auto) m.push(gid);
  await env.DENTHONG.put('groups', JSON.stringify(g));
  await env.DENTHONG.put('muted', JSON.stringify(m));
}

// จำชื่อ/รหัสคนที่พิมพ์ในกลุ่ม (ใช้แท็ก @ten จริงตอนแจ้งส่งงาน)
async function rememberMember(env, gid, uid) {
  if (!env.DENTHONG) return;
  const m = (await env.DENTHONG.get('members', 'json')) || {};
  const cur = m[uid];
  if (cur && (cur.groups || []).includes(gid)) return;
  let name = cur && cur.name;
  if (!name) {
    const r = await fetch(`https://api.line.me/v2/bot/group/${gid}/member/${uid}`, {
      headers: { Authorization: `Bearer ${String(env.LINE_TOKEN).trim()}` },
    });
    if (!r.ok) { console.log('member profile', r.status); return; }
    name = (await r.json()).displayName || '';
  }
  m[uid] = { name, groups: [...new Set([...((cur && cur.groups) || []), gid])] };
  await env.DENTHONG.put('members', JSON.stringify(m));
  console.log('member saved', name);
}

async function handleCommand(text, env, request, gid) {
  const [cmd, ...rest] = text.trim().split(/\s+/);
  const arg = rest.join(' ').trim();
  let s = await loadSettings(env);

  switch (cmd) {
    case '/ไอดีกลุ่ม':
    case '/groupid':
      return 'Group ID: ' + (gid || 'ไม่ใช่แชทกลุ่ม');

    case '/แจ้งกลุ่มนี้':
      if (!gid) return 'ใช้คำสั่งนี้ในกลุ่มไลน์เท่านั้นครับ';
      await setGroup(env, gid, true);
      return '✅ กลุ่มนี้จะได้รับแจ้งเตือนครับผม';

    case '/หยุดแจ้งกลุ่มนี้':
      if (!gid) return 'ใช้คำสั่งนี้ในกลุ่มไลน์เท่านั้นครับ';
      await setGroup(env, gid, false);
      return '⛔ หยุดแจ้งเตือนในกลุ่มนี้แล้วครับผม (กลุ่มอื่นยังได้ตามปกติ)\nพิมพ์ /แจ้งกลุ่มนี้ เพื่อเปิดอีกครั้ง';

    case '/กลุ่มที่แจ้ง': {
      const muted = (env.DENTHONG && (await env.DENTHONG.get('muted', 'json'))) || [];
      const g = new Set([
        ...String(env.LINE_GROUP_ID || '').split(/[\s,]+/).filter(Boolean),
        ...((env.DENTHONG && (await env.DENTHONG.get('groups', 'json'))) || []),
      ].filter((x) => !muted.includes(x)));
      return `📣 ตอนนี้แจ้งเตือน ${g.size} กลุ่ม\nกลุ่มนี้: ${g.has(gid) ? '✅ ได้รับแจ้งเตือน' : '⛔ ไม่ได้รับแจ้งเตือน'}`;
    }

    case '/ช่วยเหลือ':
    case '/help':
      return HELP;

    case '/ตั้งค่า':
      return describe(s);

    case '/ปิดแจ้งเตือน':
      s.on = false;
      await saveSettings(env, s);
      return '⛔ ปิดแจ้งเตือนแล้วครับผม\nพิมพ์ /เปิดแจ้งเตือน เพื่อเปิดอีกครั้ง';

    case '/เปิดแจ้งเตือน':
      s.on = true;
      await saveSettings(env, s);
      return '✅ เปิดแจ้งเตือนแล้วครับผม\n\n' + describe(s);

    case '/แจ้งเฉพาะ': {
      const names = arg.split(/[\s,]+/).filter(Boolean);
      const picked = ALL_CATS.filter((c) => names.includes(CATS[c]));
      const unknown = names.filter((n) => !Object.values(CATS).includes(n));
      if (!picked.length) {
        return 'ยังไม่รู้จักเรื่องที่เลือกครับ\nเลือกได้: ' + Object.values(CATS).join(', ') +
          '\nตัวอย่าง: /แจ้งเฉพาะ ส่งงาน สถานะ';
      }
      s.cats = picked;
      await saveSettings(env, s);
      return '✅ ตั้งให้แจ้งเฉพาะ: ' + picked.map((c) => CATS[c]).join(', ') + ' ครับผม' +
        (unknown.length ? '\n(ไม่รู้จัก: ' + unknown.join(', ') + ')' : '');
    }

    case '/แจ้งทั้งหมด':
      s.cats = ALL_CATS;
      await saveSettings(env, s);
      return '✅ แจ้งทุกเรื่องแล้วครับผม';

    case '/ปิดเวลา': {
      const m = /^(\d{1,2}):(\d{2})\s*-\s*(\d{1,2}):(\d{2})$/.exec(arg);
      if (!m || +m[1] > 23 || +m[3] > 23 || +m[2] > 59 || +m[4] > 59) {
        return 'รูปแบบเวลาไม่ถูกครับ\nตัวอย่าง: /ปิดเวลา 22:00-08:00';
      }
      const p = (n) => String(+n).padStart(2, '0');
      s.quiet = `${p(m[1])}:${m[2]}-${p(m[3])}:${m[4]}`;
      await saveSettings(env, s);
      return `🌙 ไม่แจ้งเตือนช่วง ${s.quiet} น. ครับผม`;
    }

    case '/ยกเลิกปิดเวลา':
      s.quiet = null;
      await saveSettings(env, s);
      return '✅ แจ้งเตือนได้ตลอดเวลาแล้วครับผม';

    case '/สรุปงาน': {
      const rows = await readTasks(request);
      const count = {};
      rows.forEach((r) => (count[r.s] = (count[r.s] || 0) + 1));
      const posted = rows.filter((r) => r.p === 'Posted').length;
      return [
        '📊 สรุปงานตอนนี้',
        ...['For Review', 'Editing', 'In Queue', 'Approved'].map(
          (k) => `${STATUS_EMOJI[k]} ${k}: ${count[k] || 0} งาน`
        ),
        `📤 โพสต์แล้ว: ${posted} งาน`,
        '',
        SITE,
      ].join('\n');
    }

    case '/งานของ': {
      if (!arg) return 'พิมพ์ชื่อด้วยครับ\nตัวอย่าง: /งานของ Kaimook';
      const who = arg.toLowerCase();
      const rows = (await readTasks(request)).filter(
        (r) => r.s !== 'Approved' && [r.e, r.c].some((x) => (x || '').toLowerCase().includes(who))
      );
      if (!rows.length) return `น้อง ${arg} ไม่มีงานค้างครับผม 🎉`;
      const lines = rows
        .sort((a, b) => (+a.n || 0) - (+b.n || 0))
        .slice(0, 20)
        .map((r) => `${STATUS_EMOJI[r.s] || '⚪'} No. ${r.n} ${r.t}`);
      return [`📋 งานค้างของน้อง ${arg} (${rows.length} งาน)`, ...lines,
        rows.length > 20 ? `...และอีก ${rows.length - 20} งาน` : ''].filter(Boolean).join('\n');
    }

    default:
      return 'ไม่รู้จักคำสั่งนี้ครับ พิมพ์ /ช่วยเหลือ เพื่อดูคำสั่งทั้งหมด';
  }
}

async function validSignature(secret, body, signature) {
  if (!secret || !signature) return false;
  const key = await crypto.subtle.importKey('raw', new TextEncoder().encode(secret),
    { name: 'HMAC', hash: 'SHA-256' }, false, ['sign']);
  const mac = await crypto.subtle.sign('HMAC', key, new TextEncoder().encode(body));
  const expected = btoa(String.fromCharCode(...new Uint8Array(mac)));
  return expected === signature;
}

async function reply(env, replyToken, text) {
  await fetch('https://api.line.me/v2/bot/message/reply', {
    method: 'POST',
    headers: { Authorization: `Bearer ${String(env.LINE_TOKEN).trim()}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({ replyToken, messages: [{ type: 'text', text: text.slice(0, 4900) }] }),
  });
}

export async function onRequestPost(context) {
  const { request, env } = context;
  const body = await request.text();
  if (!(await validSignature(String(env.LINE_CHANNEL_SECRET || '').trim(), body, request.headers.get('x-line-signature')))) {
    return new Response('bad signature', { status: 401 });
  }
  const data = JSON.parse(body || '{}');

  context.waitUntil(
    (async () => {
      for (const ev of data.events || []) {
        const gid = ev.source?.groupId;
        // ถูกเชิญเข้ากลุ่มใหม่: บันทึกกลุ่ม แล้วทักสั้น ๆ ครั้งเดียว
        if (ev.type === 'join' && gid) {
          try {
            await setGroup(env, gid, true);
            await reply(env, ev.replyToken, '📣 น้องเด่นทองจะแจ้งเตือนส่งงาน/แก้งานในกลุ่มนี้ด้วยครับผม\nพิมพ์ /ช่วยเหลือ เพื่อดูคำสั่ง');
          } catch (e) {
            console.log('join failed', e);
          }
          continue;
        }
        if (ev.type === 'leave' && gid) {
          await setGroup(env, gid, false).catch(() => {});
          continue;
        }
        if (ev.type !== 'message') continue;
        // กลุ่มที่น้องอยู่แล้ว: บันทึกเงียบ ๆ เมื่อมีคนพิมพ์ในกลุ่ม (ไม่ตอบ)
        if (gid) await setGroup(env, gid, true, true).catch(() => {});
        if (gid && ev.source?.userId) await rememberMember(env, gid, ev.source.userId).catch(() => {});
        if (ev.message?.type !== 'text') continue;
        const text = (ev.message.text || '').trim();
        if (!text.startsWith('/')) continue; // แชทปกติ: ไม่ตอบ
        let answer;
        try {
          answer = await handleCommand(text, env, request, gid);
        } catch (e) {
          answer = e.message === 'no-kv'
            ? 'ยังบันทึกการตั้งค่าไม่ได้ครับ (ยังไม่ได้ผูก KV ชื่อ DENTHONG ใน Cloudflare)'
            : 'ขอโทษครับ มีข้อผิดพลาด ลองใหม่อีกครั้งนะครับ';
          console.log('command failed', e);
        }
        await reply(env, ev.replyToken, answer);
      }
    })()
  );
  return new Response('OK');
}

export async function onRequestGet() {
  return new Response('Denthong LINE webhook is running');
}
