# MKT DP แพลนคอนเทนต์ (Cloudflare Pages, ฟรี)

ใช้ Cloudflare Pages + KV แพ็กเกจฟรี ไม่ต้องใส่บัตรเครดิต

## วิธี deploy
1. อัปโหลดโฟลเดอร์นี้ขึ้น GitHub (repo ใหม่)
2. สมัคร dash.cloudflare.com (ฟรี) → Workers & Pages → Create → Pages → Connect to Git → เลือก repo
3. ตั้งค่า build: Framework = None, Build command = (เว้นว่าง), Build output directory = `public` → Save and Deploy
4. สร้างที่เก็บข้อมูล: Storage & Databases → KV → Create namespace ชื่อ `mkt-dp`
5. กลับไปที่โปรเจกต์ Pages → Settings → Bindings (หรือ Functions) → Add → KV namespace
   - Variable name = `STATE` (ตัวพิมพ์ใหญ่ ต้องตรงเป๊ะ)
   - เลือก namespace `mkt-dp`
6. (แนะนำ) Settings → Variables and Secrets → เพิ่ม `APP_PASSWORD` เป็นรหัสผ่าน (ชนิด Secret)
7. Deployments → กด Retry deployment (หรือ push ใหม่) เพื่อให้ค่าที่ตั้งมีผล

ลิงก์เว็บจะเป็น `https://ชื่อโปรเจกต์.pages.dev`

## หมายเหตุ
- ไม่ตั้ง `APP_PASSWORD` = ใครมีลิงก์ก็เข้าและแก้ได้
- ถ้า 2 คนแก้พร้อมกัน คนที่บันทึกทีหลังจะทับ
- ข้อมูลเริ่มต้นอยู่ใน `seed.json` ใช้ตอนที่ยังไม่เคยบันทึก
