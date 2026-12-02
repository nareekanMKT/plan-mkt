// ถ้าตั้งรหัสผ่าน (APP_PASSWORD) จะต้องใส่รหัสก่อนเข้าเว็บ (ชื่อผู้ใช้อะไรก็ได้)
export async function onRequest(context) {
  const pass = context.env.APP_PASSWORD;
  if (pass) {
    const h = context.request.headers.get('Authorization') || '';
    let ok = false;
    if (h.startsWith('Basic ')) {
      try {
        const given = atob(h.slice(6)).split(':').slice(1).join(':');
        ok = given === pass;
      } catch (e) {}
    }
    if (!ok) {
      return new Response('ต้องใส่รหัสผ่าน', {
        status: 401,
        headers: { 'WWW-Authenticate': 'Basic realm="MKT DP"' },
      });
    }
  }
  return context.next();
}
