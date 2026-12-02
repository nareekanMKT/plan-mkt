import seed from '../../seed.json';

const H = { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' };
const valid = (o) => o && ['P', 'S', 'O', 'Q', 'D'].every((k) => Array.isArray(o[k]));

export async function onRequestGet({ env }) {
  const saved = await env.STATE.get('state', 'json');
  return new Response(JSON.stringify(saved || seed), { headers: H });
}

export async function onRequestPut({ env, request }) {
  let obj;
  try { obj = await request.json(); } catch (e) { return new Response('bad request', { status: 400 }); }
  if (!valid(obj)) return new Response('bad request', { status: 400 });
  const text = JSON.stringify(obj);
  if (text.length > 5000000) return new Response('too large', { status: 413 });
  await env.STATE.put('state', text);
  // สำรองรายวัน เก็บไว้ 30 วัน
  const day = new Date().toISOString().slice(0, 10);
  await env.STATE.put('backup-' + day, text, { expirationTtl: 60 * 60 * 24 * 30 });
  return new Response('{"ok":true}', { headers: H });
}
