// functions/api/_middleware.js
// เด่นทองแจ้งเตือน: ส่งข้อความเข้าไลน์กลุ่มทุกครั้งที่มีการบันทึกงานหรือวันถ่ายในเว็บ
//
// ต้องตั้งค่าใน Cloudflare Pages > Settings > Variables and Secrets:
//   LINE_TOKEN     (Secret)  Channel access token ของบอท Denthong
//   LINE_GROUP_ID  (Text)    Group ID ของไลน์กลุ่ม (หลายกลุ่มคั่นด้วย , ได้)
// กลุ่มอื่นที่เชิญน้องเข้าไป จะถูกเพิ่มเองอัตโนมัติ (ต้องผูก KV)
// และผูก KV namespace ชื่อ DENTHONG (ใช้เก็บการตั้งค่าจากคำสั่งในไลน์กลุ่ม
// ถ้าไม่ผูก จะแจ้งทุกเรื่องตลอดเวลา)
//
// ไฟล์นี้ทำงานก่อนและหลังไฟล์ API เดิมของเว็บ โดยไม่ต้องแก้ไฟล์เดิมเลย
// ถ้าส่ง LINE ไม่สำเร็จ การบันทึกในเว็บยังทำงานตามปกติ

const HEAD = 'เด่นทองแจ้งเตือน📣📣 : ';
const SITE = 'https://plan-mkt.pages.dev/';

const STATUS_EMOJI = {
  'For Review': '🔴',
  'Editing': '🟡',
  'Approved': '🟢',
  'In Queue': '⚪',
  'Posted': '🟢',
};
// ชื่อสถานะภาษาไทย (ในชีตยังเก็บเป็นภาษาอังกฤษเหมือนเดิม)
const TH = { 'For Review': 'รอตรวจ', Editing: 'กำลังตัด', Approved: 'ผ่านแล้ว', 'In Queue': 'อยู่ในคิว' };
// แจ้งส่งงาน/แก้งานเฉพาะงานที่สถานะเป็น รอตรวจ หรือ ผ่านแล้ว
const NOTIFY_ST = ['For Review', 'Approved'];
const st = (s) => (s ? TH[s] || s : '-');

// เวลาไทย เช่น 15/12/69 และ 09:30
function thaiNow() {
  const d = new Date(Date.now() + 7 * 3600 * 1000);
  const p = (n) => String(n).padStart(2, '0');
  return {
    date: `${d.getUTCDate()}/${d.getUTCMonth() + 1}/${String(d.getUTCFullYear() + 543).slice(-2)}`,
    time: `${p(d.getUTCHours())}:${p(d.getUTCMinutes())}`,
  };
}

// 2026-12-15 -> 15/12/69
function thaiDate(iso) {
  const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(iso || '');
  if (!m) return iso || '-';
  return `${+m[3]}/${+m[2]}/${String(+m[1] + 543).slice(-2)}`;
}

// ทุกกลุ่มที่จะแจ้ง = กลุ่มใน LINE_GROUP_ID (ใส่หลายกลุ่มคั่นด้วย , ได้)
// + กลุ่มที่น้องถูกเชิญเข้าไป (บันทึกอัตโนมัติใน KV ชื่อ groups)
async function allGroups(env) {
  const ids = String(env.LINE_GROUP_ID || '').split(/[\s,]+/).filter(Boolean);
  let muted = [];
  if (env.DENTHONG) {
    try {
      ids.push(...((await env.DENTHONG.get('groups', 'json')) || []));
      muted = (await env.DENTHONG.get('muted', 'json')) || [];
    } catch {}
  }
  return [...new Set(ids)].filter((g) => !muted.includes(g));
}

// คนที่จะแท็กจริง (@ten): บอทจำรหัสคนในกลุ่มไว้ใน KV 'members' ตอนเขาพิมพ์ในกลุ่ม
// members = { userId: { name, groups: [groupId] } } · หา displayName ที่มีคำว่า ten / เท็น
const TAG_RE = /ten|เท็น/i;
// คนที่แท็กได้: key = ชื่อใน {ปีกกา} · at = ข้อความในแจ้งเตือนที่จะกลายเป็นแท็กจริง · re = หา displayName
const TAGS = [
  { key: 'ten', at: '@ten', re: TAG_RE },
  { key: 'chiyue', at: '@chiyue 𓍯𓂃', re: /chiyue/i },
  { key: 'kaimook', at: '@kaimook', re: /kaimook|ไข่มุก/i },
];
async function findTags(env) {
  if (!env.DENTHONG) return [];
  try {
    const m = Object.entries((await env.DENTHONG.get('members', 'json')) || {});
    return TAGS.map((t) => {
      const hit = m.find(([, v]) => t.re.test(v.name || ''));
      return hit ? { ...t, id: hit[0], name: hit[1].name, groups: hit[1].groups || [] } : null;
    }).filter(Boolean);
  } catch {
    return [];
  }
}
async function findTag(env) {
  return (await findTags(env)).find((t) => t.key === 'ten') || null;
}

function lineMessage(text, tags, to) {
  const use = (tags || []).filter((t) => t.groups.includes(to) && text.includes(t.at));
  if (!use.length) return { type: 'text', text };
  // textV2: {ten} = แท็กจริง · ปีกกาอื่นต้องเขียนซ้ำสองตัว
  let t = text.replace(/[{}]/g, (c) => c + c);
  const substitution = {};
  for (const u of use) {
    t = t.split(u.at).join('{' + u.key + '}');
    substitution[u.key] = { type: 'mention', mentionee: { type: 'user', userId: u.id } };
  }
  return { type: 'textV2', text: t, substitution };
}

async function pushLine(env, texts) {
  if (!env.LINE_TOKEN || !texts.length) return;
  // รวมหลายแจ้งเตือนเป็นข้อความเดียว เพื่อประหยัดโควตา
  const text = texts.join('\n\n━━━━━━━━━━\n\n').slice(0, 4900);
  const tag = await findTags(env);
  for (const to of await allGroups(env)) {
    const send = (msg) => fetch('https://api.line.me/v2/bot/message/push', {
      method: 'POST',
      headers: { Authorization: `Bearer ${String(env.LINE_TOKEN).trim()}`, 'Content-Type': 'application/json' },
      body: JSON.stringify({ to, messages: [msg] }),
    });
    let msg = lineMessage(text, tag, to);
    let r = await send(msg);
    // ถ้าแท็กไม่ผ่าน ส่งเป็นข้อความธรรมดาแทน
    if (!r.ok && msg.type === 'textV2') {
      console.log('LINE mention failed', r.status, await r.text());
      msg = { type: 'text', text };
      r = await send(msg);
    }
    console.log('LINE push', to.slice(0, 6), msg.type, r.status, r.ok ? '' : await r.text());
  }
}

// ---------- การตั้งค่า (เปลี่ยนด้วยคำสั่งในไลน์กลุ่ม เก็บใน Cloudflare KV ที่ผูกชื่อ DENTHONG) ----------
const DEFAULT_CATS = ['send'];

// เอาลิงก์เดียว (ลิงก์ Google Drive ก่อน ถ้าไม่มีใช้ลิงก์แรก)
function oneLink(text) {
  const urls = String(text || '').match(/https?:\/\/[^\s,]+/g) || [];
  return urls.find((u) => u.includes('drive.google.com')) || urls[0] || String(text || '').trim();
}
async function loadSettings(env) {
  // ค่าเริ่มต้น: แจ้งเฉพาะส่งงาน/แก้งาน (เปิดเรื่องอื่นได้ด้วย /แจ้งเฉพาะ หรือ /แจ้งทั้งหมด)
  const def = { on: true, cats: DEFAULT_CATS, quiet: null };
  if (!env.DENTHONG) return def;
  try {
    return { ...def, ...((await env.DENTHONG.get('settings', 'json')) || {}) };
  } catch {
    return def;
  }
}
// quiet = "22:00-08:00" ตามเวลาไทย
function inQuietTime(settings) {
  const m = /^(\d{1,2}):(\d{2})-(\d{1,2}):(\d{2})$/.exec(settings.quiet || '');
  if (!m) return false;
  const d = new Date(Date.now() + 7 * 3600 * 1000);
  const now = d.getUTCHours() * 60 + d.getUTCMinutes();
  const a = +m[1] * 60 + +m[2];
  const b = +m[3] * 60 + +m[4];
  return a <= b ? now >= a && now < b : now >= a || now < b;
}

// อ่านข้อมูลปัจจุบันของเว็บ (ใช้เทียบว่าอะไรเปลี่ยน)
async function readJson(request, path) {
  try {
    const r = await fetch(new URL(path, request.url), {
      headers: {
        'cache-control': 'no-store',
        'x-denthong': 'skip',
        // ส่งรหัสผ่านเว็บต่อ (ถ้าตั้ง APP_PASSWORD ไว้)
        ...(request.headers.get('Authorization') ? { Authorization: request.headers.get('Authorization') } : {}),
      },
    });
    return r.ok ? await r.json() : null;
  } catch {
    return null;
  }
}

// ---------- งานในตาราง (หน้า /api/tasks) ----------
function taskMessages(body, before, after) {
  const out = [];
  const f = body.f || {};
  const rowsBefore = (before && before.rows) || [];
  const rowsAfter = (after && after.rows) || [];

  if (body.op === 'add') {
    const r = rowsAfter.find((x) => x.t === f.t) || f;
    out.push({ cat: 'new', text:
      `${HEAD}เพิ่มงานใหม่ครับผม\n` +
        `${r.n ? 'No. ' + r.n + ' ' : ''}${f.t}\n` +
        `Editor: ${f.e || '-'}\nสถานะ: ${st(f.s)}` });
    return out;
  }

  if (body.op !== 'update') return out;
  const old = rowsBefore.find((x) => String(x.row) === String(body.row)) || {};
  const cur = { ...old, ...f };
  const title = `No. ${cur.n || body.n || '-'} ${cur.t || ''}`.trim();
  const editor = cur.e || '-';

  // ส่งงาน = ใส่ลิงก์ใหม่ · แก้งาน = เปลี่ยนลิงก์ที่มีอยู่แล้ว · หรือเปลี่ยนสถานะ
  // แจ้งเฉพาะเมื่อสถานะเป็น รอตรวจ หรือ ผ่านแล้ว
  const linkChanged = !!f.l && f.l !== old.l;
  const stChanged = !!f.s && f.s !== old.s;
  if (linkChanged || stChanged) {
    if (NOTIFY_ST.includes(cur.s)) {
      const verb = linkChanged ? (old.l ? 'แก้งาน' : 'ส่งงาน') : 'อัปเดตสถานะงาน';
      const link = oneLink(cur.l);
      const body = `${cur.t || title}${link ? '\n' + link : ''}`;
      // ผ่านแล้ว: แท็ก chiyue ให้เอาไปลงได้เลย
      out.push({ cat: 'send', text: cur.s === 'Approved'
        ? `เด่นทอง Update คร้าบ @chiyue 𓍯𓂃\n: อัปเดตสถานะงาน ผ่านแล้วครับ ✅\n🔥ลงได้เลยคร้าบ🔥\n\n${body}`
        : `เด่นทอง Update คร้าบ @ten\n: ${verb}โดยน้อง ${editor} ครับผม\n\nสถานะ: ${st(cur.s)}ครับ\n${body}` });
    }
  } else if (f.p && f.p !== old.p) {
    out.push({ cat: 'post', text: `${HEAD}อัปเดตการโพสต์ครับผม\n${title}\nโพสต์: ${st(f.p)}` });
  } else if (Object.keys(f).length) {
    out.push({ cat: 'edit', text: `${HEAD}แก้ไขงานครับผม\n${title}\nEditor: ${editor}\nสถานะ: ${st(cur.s)}` });
  }
  return out;
}

// ---------- วันถ่าย (หน้า /api/state) ----------
function shootMessages(before, after) {
  const out = [];
  const now = thaiNow();
  // อ่านข้อมูลเดิมไม่ได้: แจ้งสั้น ๆ ครั้งเดียว แทนการแจ้งทุกวันถ่าย
  if (!before || !before.S) {
    return [{ cat: 'shoot', text: `${HEAD}มีการอัปเดตแพลนงานครับผม\n${SITE}\nบันทึกเมื่อ ${now.date} เวลา ${now.time} น.` }];
  }
  const oldS = (before && before.S) || [];
  const newS = (after && after.S) || [];
  const byCode = Object.fromEntries(oldS.map((s) => [s.c, s]));

  for (const s of newS) {
    const o = byCode[s.c];
    if (o && o.d === s.d && o.br === s.br && o.who === s.who) continue;
    const verb = o ? 'แก้ไขวันถ่ายเป็นวันที่' : 'ลงบันทึกวันถ่ายในวันที่';
    out.push({ cat: 'shoot', text:
      `${HEAD}${verb} ${thaiDate(s.d)}\n` +
        `สาขา: ${s.br || '-'}${s.bc ? ' (' + s.bc + ')' : ''}\n` +
        (s.who ? `ถ่าย: ${s.who}\n` : '') +
        `บันทึกเมื่อ ${now.date} เวลา ${now.time} น.` });
  }
  const newCodes = new Set(newS.map((s) => s.c));
  for (const o of oldS) {
    if (!newCodes.has(o.c)) {
      out.push({ cat: 'shoot', text: `${HEAD}ยกเลิกวันถ่ายวันที่ ${thaiDate(o.d)}\nสาขา: ${o.br || '-'}` });
    }
  }
  return out;
}

// ---------- ลงแพลนตัด (หน้า /api/state) ----------
// คลิปอยู่ในแพลนตัดเมื่อมีวันลง (d) และวันตัด (ed) และถ่ายแล้ว (สถานะไม่ใช่ ยังไม่ถ่าย หรือถึงวันถ่ายแล้ว) — เหมือน edMap() ในหน้าเว็บ
function onEditPlan(state) {
  const sd = {};
  ((state && state.S) || []).forEach((s) => { sd[s.c] = s.d; });
  const now = new Date(Date.now() + 7 * 3600 * 1000).toISOString().slice(0, 10);
  const out = {};
  ((state && state.P) || []).forEach((r) => {
    if (!r.ed) return;
    if (r.st === 'ยังไม่ถ่าย' && !(sd[r.sh] && sd[r.sh] <= now)) return;
    out[r.id || r.code || r.t] = r;
  });
  return out;
}
// มีคลิปใหม่เข้าแพลนตัด: แจ้งหนึ่งข้อความต่อวันถ่าย พร้อมสรุปคลิปทั้งหมดของวันถ่ายนั้นที่อยู่ในแพลนตัด
function editPlanMessages(before, after) {
  if (!before || !before.P || !after || !after.P) return [];
  const was = onEditPlan(before);
  const now = onEditPlan(after);
  const fresh = Object.keys(now).filter((k) => !was[k]).map((k) => now[k]);
  const rounds = [...new Set(fresh.map((r) => r.sh).filter(Boolean))];
  const out = [];
  for (const c of rounds) {
    const s = (after.S || []).find((x) => x.c === c);
    if (!s) continue;
    const pre = s.c === 'SS' || /งาน SS/.test(s.who || '') ? 'SS' : 'DP';
    const bc = s.bc || '-';
    const clips = Object.values(now).filter((r) => r.sh === c)
      .sort((a, b) => (+a.code || 0) - (+b.code || 0))
      .map((r) => `${r.code ? r.code + ' ' : ''}VDO ${pre} (${bc}) x ${r.t || ''}`);
    out.push({ cat: 'edplan', key: `${c}|${s.d}`, text:
      `เด่นทอง Update คร้าบ\n: งานถ่ายวันที่ ${thaiDate(s.d)} ${pre} (${bc})\nลงแพลนตัดแล้วครับ @kaimook\n\n` +
        `สรุปงานถ่ายทั้งหมด\n${clips.join('\n')}` });
  }
  return out;
}

// คลิปใหม่ในแพลนตัดที่มีเลขแล้วแต่ยังไม่มีในชีต Task Status: เพิ่มลงชีตให้ (No. = เลขคลิป)
async function syncTasks(request, before, after) {
  if (!before || !before.P || !after || !after.P) return;
  const was = onEditPlan(before);
  const now = onEditPlan(after);
  const fresh = Object.keys(now).filter((k) => !was[k]).map((k) => now[k])
    .filter((r) => /^\d+$/.test(String(r.code || '')))
    .sort((a, b) => +a.code - +b.code);
  if (!fresh.length) return;
  const tasks = await readJson(request, '/api/tasks');
  if (!tasks || !tasks.rows) return;
  const have = new Set(tasks.rows.map((x) => String(x.n)));
  for (const r of fresh) {
    if (have.has(String(r.code))) continue;
    const s = (after.S || []).find((x) => x.c === r.sh);
    const t = `VDO DP (${s && s.bc ? s.bc : 'MKT'}) x  ${r.t || ''}`;
    const res = await fetch(new URL('/api/tasks', request.url), {
      method: 'POST',
      headers: {
        'content-type': 'application/json',
        'x-denthong': 'skip',
        ...(request.headers.get('Authorization') ? { Authorization: request.headers.get('Authorization') } : {}),
      },
      body: JSON.stringify({ op: 'add', f: { n: String(r.code), t, c: 'Kaimook', e: 'Not know', s: 'In Queue', p: 'In Queue', l: '', d: '' } }),
    });
    console.log('task sync', r.code, res.status);
  }
}

// โควตาข้อความ LINE ของเดือนนี้: limit = จำนวนที่ส่งได้ (null = ไม่จำกัด) · used = ส่งไปแล้ว
async function lineQuota(env) {
  if (!env.LINE_TOKEN) return null;
  const get = async (path) => {
    const r = await fetch('https://api.line.me/v2/bot/message/' + path, {
      headers: { Authorization: `Bearer ${String(env.LINE_TOKEN).trim()}` },
    });
    if (!r.ok) throw new Error('LINE ' + r.status);
    return r.json();
  };
  try {
    const [q, c] = await Promise.all([get('quota'), get('quota/consumption')]);
    return { limit: q.type === 'limited' ? q.value : null, used: c.totalUsage };
  } catch (e) {
    return { error: String(e.message || e) };
  }
}

export async function onRequest(context) {
  const { request, env } = context;
  const url = new URL(request.url);
  // หน้าเว็บถามว่าบอทพร้อมส่งอัตโนมัติไหม (ไม่บอกค่า token)
  if (url.pathname === '/api/line-status') {
    const auto = !!env.LINE_TOKEN && (await allGroups(env)).length > 0;
    const t = await findTag(env);
    const tags = (await findTags(env)).map((x) => x.key + ': ' + x.name);
    const quota = await lineQuota(env);
    return new Response(JSON.stringify({ auto, tag: t ? t.name : null, tags, quota }), {
      headers: { 'content-type': 'application/json', 'cache-control': 'no-store' },
    });
  }
  const isSave = request.method === 'POST' || request.method === 'PUT';

  // คำขออ่านข้อมูลธรรมดา หรือคำขอจากไฟล์นี้เอง: ปล่อยผ่าน
  if (!isSave || request.headers.get('x-denthong') === 'skip') return context.next();

  let kind = null;
  if (url.pathname === '/api/tasks') kind = 'tasks';
  if (url.pathname === '/api/state') kind = 'state';
  if (!kind) return context.next();

  let body = null;
  try {
    body = await request.clone().json();
  } catch {}
  const before = await readJson(request, '/api/' + kind);

  const response = await context.next();
  if (!response.ok) return response;

  context.waitUntil(
    (async () => {
      try {
        let texts = [];
        if (kind === 'tasks' && body) {
          const after = body.op === 'add' ? await readJson(request, '/api/tasks') : null;
          texts = taskMessages(body, before, after);
        } else if (kind === 'state' && body) {
          texts = shootMessages(before, body).concat(editPlanMessages(before, body));
          try { await syncTasks(request, before, body); } catch (e) { console.log('task sync failed', e); }
        }
        const settings = await loadSettings(env);
        if (!settings.on || inQuietTime(settings)) return;
        // แจ้งลงแพลนตัดเสมอ (เหมือนส่งงาน) ไม่ขึ้นกับหมวดที่เลือก
        texts = texts.filter((m) => m.cat === 'edplan' || settings.cats.includes(m.cat));
        // วันถ่ายเดียวกันแจ้งลงแพลนตัดแค่ครั้งเดียว (จำไว้ใน KV 'edplan_sent')
        const eds = texts.filter((m) => m.cat === 'edplan');
        if (eds.length && env.DENTHONG) {
          let sent = ['T2|2026-12-10'];
          try { sent = (await env.DENTHONG.get('edplan_sent', 'json')) || sent; } catch {}
          texts = texts.filter((m) => m.cat !== 'edplan' || !sent.includes(m.key));
          const add = texts.filter((m) => m.cat === 'edplan').map((m) => m.key);
          if (add.length) await env.DENTHONG.put('edplan_sent', JSON.stringify([...sent, ...add].slice(-300)));
        }
        texts = texts.map((m) => m.text);
        console.log('LINE alert', kind, body && body.op, texts.length);
        await pushLine(env, texts);
      } catch (e) {
        console.log('LINE alert failed', e);
      }
    })()
  );
  return response;
}
