import seed from '../seed.json';

// หน้าเว็บ: ดึงเทมเพลต แล้วใส่ข้อมูลล่าสุดจาก KV เข้าไป
export async function onRequestGet(context) {
  const { env, request } = context;
  const tpl = await env.ASSETS.fetch(new URL('/app.tpl', request.url));
  const html = await tpl.text();
  let state = seed;
  try {
    const saved = await env.STATE.get('state', 'json');
    if (saved) state = saved;
  } catch (e) {}
  const json = JSON.stringify(state).replace(/</g, '\\u003c');
  return new Response(html.replace('__STATE__', () => json), {
    headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' },
  });
}
