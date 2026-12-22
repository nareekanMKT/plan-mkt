<!DOCTYPE html>
<html lang="th"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<link rel="manifest" href="/pwa/manifest.webmanifest">
<meta name="theme-color" content="#1a3b54">
<link rel="apple-touch-icon" href="/pwa/icon-180.png">
<link rel="icon" type="image/png" sizes="192x192" href="/pwa/icon-192.png">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="MKT DP">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<title>แพลนคอนเทนต์ MKT DP</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Prompt:wght@400;500&amp;display=swap" rel="stylesheet">
<style>
:root{
--bg:#f3f8fc;--card:#ffffff;--ink:#1a3b54;--mute:#5a6d7d;--line:#d6e6f2;--accent:#2f7fcb;--onacc:#ffffff;
--aw:#7ebfe9;--awtx:#1a3b54;--co:#ffd550;--cotx:#1a3b54;--cv:#1a3b54;--cvtx:#ffffff;
--soft:#e8f3fb;--warn:#fff3c4;--off:#e9edf0;--bad:#b3402a;--scrim:rgba(14,32,45,.45);
--font:'Prompt','Noto Sans Thai',system-ui,sans-serif;
color-scheme:light;
}
@media (prefers-color-scheme:dark){:root{
--bg:#0e202d;--card:#16303f;--ink:#e7f1f8;--mute:#9fb4c4;--line:#29475a;--accent:#7ebfe9;--onacc:#0e202d;
--cv:#e9eff4;--cvtx:#0e202d;--soft:#1b3b4f;--warn:#4a4020;--off:#22394a;--bad:#f0907a;color-scheme:dark}}
*{box-sizing:border-box}
html,body{margin:0}
body{background:var(--bg);color:var(--ink);font-family:var(--font);font-weight:400;font-size:15px;line-height:1.6}
h1,h2,h3{font-weight:500;margin:0;text-wrap:balance}
h2{font-size:20px}h3{font-size:16px}
button,input,select,textarea{font:inherit;color:inherit}
button{cursor:pointer}
:focus-visible{outline:2px solid var(--accent);outline-offset:2px}
.top{position:sticky;top:0;z-index:5;background:var(--bg);border-bottom:1px solid var(--line)}
.wrap{max-width:980px;margin:0 auto;padding:0 16px}
.brand{display:flex;align-items:baseline;gap:10px;padding:12px 0 6px;flex-wrap:wrap}
.brand b{font-weight:500;font-size:18px}
.brand span{color:var(--mute);font-size:13px}
#sv{margin-left:auto;font-size:12px;color:var(--mute)}
.nav{display:flex;gap:6px;overflow-x:auto;padding:4px 0 10px}
.nav button{white-space:nowrap;border:1px solid var(--line);background:var(--card);border-radius:20px;padding:6px 14px;font-size:14px}
.nav button i{font-style:normal;color:var(--mute);margin-right:6px}
.nav button[aria-current="page"]{background:var(--ink);color:var(--bg);border-color:var(--ink)}
.nav button[aria-current="page"] i{color:var(--bg)}
.page{display:none;padding:18px 0 56px}
.page.on{display:block}
.lead{color:var(--mute);margin:4px 0 14px;max-width:62ch}
.bar-r{display:flex;gap:8px;flex-wrap:wrap;align-items:center;margin:0 0 12px}
.btn{border:1px solid var(--line);background:var(--card);border-radius:8px;padding:6px 14px;font-size:14px}
.btn.pri{background:var(--accent);border-color:var(--accent);color:var(--onacc)}
.btn.bad{color:var(--bad);border-color:var(--bad)}
.btn.sm{padding:2px 10px;font-size:12px}
.tiles{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px;margin:0 0 16px}
.tile{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:12px 14px}
.tile .n{font-size:26px;font-weight:500;font-variant-numeric:tabular-nums;line-height:1.2}
.tile .l{font-size:13px;color:var(--mute)}
.tile .bar{height:5px;border-radius:3px;margin-bottom:8px}
.chips{display:flex;flex-wrap:wrap;gap:6px;margin:0 0 10px;align-items:center}
.f{border:1px solid var(--line);background:var(--card);border-radius:16px;padding:3px 11px;font-size:13px}
.f[aria-pressed="true"]{background:var(--accent);border-color:var(--accent);color:var(--onacc)}
.pill{display:inline-block;border-radius:10px;padding:0 9px;font-size:12px;line-height:1.7;white-space:nowrap}
.p-A{background:var(--aw);color:var(--awtx)}.p-C{background:var(--co);color:var(--cotx)}.p-V{background:var(--cv);color:var(--cvtx)}
.tag{display:inline-block;border:1px solid var(--line);border-radius:10px;padding:0 8px;font-size:12px;line-height:1.7;color:var(--mute);white-space:nowrap}
.tag.un{border-style:dashed}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(270px,1fr));gap:10px}
.idea{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:12px 14px;display:flex;flex-direction:column;gap:8px}
.idea .t{font-weight:500}
.idea .row{display:flex;flex-wrap:wrap;gap:5px;align-items:center}
.idea .when{font-size:12px;color:var(--mute);margin-top:auto;display:flex;justify-content:space-between;gap:8px;align-items:center}
.sec{margin:26px 0 10px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap}
.sec span{color:var(--mute);font-size:13px}
.note{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:12px 14px}
.note ul{margin:0;padding:0;list-style:none}
.note li{margin:3px 0;display:flex;gap:8px;align-items:baseline;justify-content:space-between}
.note li button{border:0;background:none;color:var(--mute);font-size:12px;text-decoration:underline;padding:0}
.add{display:flex;gap:6px;margin-top:10px}
.add input{flex:1;min-width:0}
.tw{overflow-x:auto;border:1px solid var(--line);border-radius:10px;background:var(--card)}
table{border-collapse:collapse;width:100%;min-width:760px;font-size:14px}
th{text-align:left;font-weight:500;font-size:12px;color:var(--mute);padding:8px 10px;border-bottom:1px solid var(--line);white-space:nowrap}
td{padding:8px 10px;border-bottom:1px solid var(--line);vertical-align:top}
tr:last-child td{border-bottom:0}
td.d{white-space:nowrap;font-variant-numeric:tabular-nums}
td .sub{display:block;font-size:12px;color:var(--mute)}
.st{font-size:12px;white-space:nowrap}
.st.warn{color:var(--bad)}
.fmt{display:inline-flex;gap:3px;align-items:center;white-space:nowrap;font-size:13px}
.fmt svg{width:15px;height:15px;stroke:currentColor;fill:none;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
.sg{display:grid;grid-template-columns:repeat(auto-fit,minmax(290px,1fr));gap:12px}
.sc{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:14px 16px}
.sc header{display:flex;justify-content:space-between;gap:8px;align-items:baseline;margin-bottom:2px}
.sc .code{font-weight:500;font-size:18px}
.sc .meta{color:var(--mute);font-size:13px}
.sc ol{list-style:none;margin:10px 0;padding:0;display:flex;flex-direction:column;gap:5px}
.sc li{display:flex;gap:8px;font-size:14px}
.sc li b{font-weight:500;min-width:42px;color:var(--accent);font-variant-numeric:tabular-nums}
.sc li span small{display:block;color:var(--mute);font-size:12px}
.sc .ed{border-top:1px dashed var(--line);padding-top:8px;font-size:13px;color:var(--mute);display:flex;justify-content:space-between;gap:8px;align-items:flex-end}
.load{display:flex;flex-direction:column;gap:6px}
.lr{display:grid;grid-template-columns:62px 1fr 34px;gap:8px;align-items:center;font-size:13px}
.lr .b{display:flex;gap:3px}
.lr .b i{height:14px;flex:1;max-width:36px;background:var(--accent);border-radius:3px}
.lr .b i.x{background:var(--bad)}
.lr .c{font-variant-numeric:tabular-nums;color:var(--mute)}
.lg{display:flex;flex-wrap:wrap;gap:6px 14px;font-size:12px;color:var(--mute);margin:0 0 10px;align-items:center}
.lg i{display:inline-block;width:10px;height:10px;border-radius:2px;margin-right:4px;vertical-align:-1px}
.cm{font-weight:500;margin:16px 0 6px}
.cg{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:4px}
.ch{font-size:12px;color:var(--mute);text-align:center}
.cd{position:relative;height:62px;border:1px solid var(--line);border-radius:6px;background:var(--card);padding:3px 4px 10px;text-align:left;font-size:13px;line-height:1.25;display:flex;flex-direction:column;align-items:flex-start;justify-content:flex-start;width:100%;min-width:0;overflow:hidden}
.cd.e{border:0;background:transparent;cursor:default}
.cd.sh{background:var(--warn)}.cd.of{background:var(--off)}
.cd[aria-pressed="true"]{outline:2px solid var(--accent)}
.cd .bar{position:absolute;left:4px;right:4px;bottom:4px;height:5px;border-radius:3px}
.cd .ic{position:absolute;right:3px;top:3px;display:flex;gap:1px;color:var(--mute)}
.cd .ic svg{width:12px;height:12px;stroke:currentColor;fill:none;stroke-width:1.9;stroke-linecap:round;stroke-linejoin:round}
.cd .tg{font-size:11px;line-height:1.3;color:var(--mute)}
.cd.ed{background:var(--soft)}.cd.ov{background:var(--soft);border-color:var(--bad)}
.cd .tg{white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:100%}
.det{margin-top:14px;padding:12px 14px;border:1px solid var(--line);border-radius:10px;background:var(--card);min-height:84px}
.det .dd{font-weight:500}
.det .item{margin-top:8px}
.dt-h{color:var(--mute);font-size:13px}
input,select,textarea{background:var(--card);border:1px solid var(--line);border-radius:8px;padding:6px 10px;width:100%;font-size:14px}
.scrim{position:fixed;inset:0;background:var(--scrim);z-index:20;display:flex;align-items:flex-start;justify-content:center;overflow-y:auto;padding:24px 12px}
.scrim[hidden]{display:none}
.dlg{background:var(--bg);border:1px solid var(--line);border-radius:14px;padding:16px;width:100%;max-width:520px}
.dlg h3{margin-bottom:10px}
.fg{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.fg .w{grid-column:1/-1}
.fg label{display:block;font-size:12px;color:var(--mute)}
.acts{display:flex;gap:8px;margin-top:14px;flex-wrap:wrap}
.acts .sp{flex:1}
@media (max-width:520px){.cd{height:58px;font-size:12px;padding:2px 3px 10px}.cd .tg{font-size:10px}.cd .ic svg{width:10px;height:10px}.fg{grid-template-columns:1fr}}
@media (prefers-reduced-motion:no-preference){.page.on{animation:in .18s ease-out}@keyframes in{from{opacity:.4}to{opacity:1}}}
</style>
<style>#pl{display:none!important}</style>
</head>
<body>
<header class="top"><div class="wrap">
<div class="brand"><b>MKT DP</b><span>แพลนคอนเทนต์การตลาด</span><span id="sv" aria-live="polite"></span></div>
<nav class="nav" id="nav" aria-label="หน้าทำงาน">
<button data-p="calendar">ปฏิทินงาน</button>
<button data-p="ideas" data-g="ideas summary">คอนเทนต์</button>
<button data-p="shoot">แพลนถ่าย</button>
<button data-p="edit">แพลนตัด</button>
<button data-p="task">Task Status</button>
<button data-p="share">SHARE Calendar</button>
<button data-p="sst">SS Testimonial</button>
<button data-p="dpt">DP Testimonial</button>
<button data-p="dpp">DP Photo lists</button>
</nav>
</div></header>
<main class="wrap">

<section class="page" id="p-ideas" aria-labelledby="h-ideas">
<div class="chips subp" aria-label="เลือกหน้าคอนเทนต์"></div>
<h2 id="h-ideas">คิดคอนเทนต์</h2>
<p class="lead">คิดไอเดียเพิ่ม แก้ หรือลบได้เลย ไอเดียที่ใส่วันแล้วจะเข้าไปอยู่ในหน้าสรุปคอนเทนต์และปฏิทินโดยอัตโนมัติ</p>
<div class="bar-r"><button class="btn pri" id="add-idea">เพิ่มไอเดีย</button></div>
<div class="tiles" id="ft"></div>
<div class="chips" id="fm" role="group" aria-label="กรองตามเดือน"></div>
<div class="chips" id="fs" role="group" aria-label="กรองตามที่มา"></div>
<div class="chips" id="fr" role="group" aria-label="กรองตามทรีตเมนต์"></div>
<div class="grid" id="ig"></div>
<div class="sec"><h3>ห้ามซ้ำ</h3><span>ลงไปแล้ว เช็กจากชีตบันทึกโพสต์ถึง 7 ธ.ค. และคิวไข่มุก ไม่ได้เปิดเพจจริง</span></div>
<div class="note"><ul id="dup"></ul><div class="add"><input id="dup-in" placeholder="เพิ่มหัวข้อที่เคยลงแล้ว" aria-label="เพิ่มหัวข้อที่เคยลงแล้ว"><button class="btn" id="dup-add">เพิ่ม</button></div></div>
</section>

<section class="page" id="p-summary" aria-labelledby="h-summary">
<div class="chips subp" aria-label="เลือกหน้าคอนเทนต์"></div>
<h2 id="h-summary">สรุปคอนเทนต์</h2>
<p class="lead">ทุกโพสต์ที่ใส่วันแล้ว เรียงตามวัน กดแก้ไขที่ท้ายแถวเพื่อเปลี่ยนวัน หัวข้อ Funnel หรือสถานะ</p>
<div class="bar-r"><button class="btn pri" id="add-post">เพิ่มโพสต์</button></div>
<div class="tiles" id="st"></div>
<div class="chips" id="sx" role="group" aria-label="กรองตามเดือน"></div>
<div class="chips" id="sf" role="group" aria-label="กรอง Funnel"></div>
<div class="chips" id="sr" role="group" aria-label="กรองทรีตเมนต์"></div>
<div class="chips" id="sm" role="group" aria-label="กรองรูปแบบ"></div>
<div class="tw"><table><thead><tr><th>วัน</th><th>หัวข้อ</th><th>Funnel</th><th>ทรีตเมนต์</th><th>รูปแบบ</th><th>ช่องทาง</th><th>สถานะ</th><th></th></tr></thead><tbody id="tb"></tbody></table></div>
</section>

<section class="page" id="p-shoot" aria-labelledby="h-shoot">
<h2 id="h-shoot">แพลนถ่าย</h2>
<p class="lead">ไข่มุกเป็นทั้งคนถ่ายและคนตัด จึงไม่ตัดในวันถ่าย และตัดวันละไม่เกิน 3 คลิป ถ่ายอาทิตย์ละ 2–3 วัน เลขคลิปต่อจาก 181 ชื่อคลิปตามรูปแบบ VDO DP (สาขา) x ชื่อคอนเทนต์ รหัสสาขา: RS รังสิต, WG เวสต์เกต, RM รามอินทรา, PH พหลโยธิน</p>
<div class="bar-r"><button class="btn pri" id="add-shoot">เพิ่มวันถ่าย</button></div>
<div class="chips" id="hx" role="group" aria-label="กรองตามเดือน"></div>
<div class="sg" id="sg"></div>
</section>

<section class="page" id="p-edit" aria-labelledby="h-edit">
<h2 id="h-edit">แพลนตัด</h2>
<p class="lead">ไข่มุกตัดวันละไม่เกิน 3 คลิป ไม่ตัดในวันถ่าย วันประชุม หรือวันหยุด แต่ละการ์ดคือคลิปที่ต้องตัดในวันนั้น แก้วันตัดได้ที่หน้าสรุปคอนเทนต์</p>
<div class="sg" id="ep"></div>
<div class="sec"><h3>ภาระตัดต่อรายวัน</h3><span>แถบแดงคือเกิน 3 คลิปต่อวัน</span></div>
<div class="note"><div class="load" id="ld"></div></div>
<div class="sec"><h3>ข้อจำกัดของวัน</h3><span>วันที่ไข่มุกหยุดหรือติดงานอื่น</span></div>
<div class="note"><ul id="ob"></ul><div class="add"><input type="date" id="ob-d" aria-label="วันที่" style="max-width:170px"><input id="ob-l" placeholder="เช่น ไข่มุกหยุด" aria-label="รายละเอียด"><button class="btn" id="ob-add">เพิ่ม</button></div></div>
<div class="sec"><h3>ต้องเช็กกับไข่มุก</h3><span>คลิปในคิวที่ยังไม่เห็นในล็อกโพสต์</span></div>
<div class="note"><ul id="cq"></ul><div class="add"><input id="cq-in" placeholder="เพิ่มข้อที่ต้องเช็ก" aria-label="เพิ่มข้อที่ต้องเช็ก"><button class="btn" id="cq-add">เพิ่ม</button></div></div>
</section>

<section class="page" id="p-task" aria-labelledby="h-task">
<h2 id="h-task">Task Status</h2>
<p class="lead">งานในชีต Working Schedule - MKT DP (แท็บ Kaimook-2026) แก้สถานะ ใส่ลิงก์งานที่เสร็จ หรือเพิ่มงานที่นี่ ชีตจะอัปเดตตามทันที ถ้าแก้ในชีต กดรีเฟรชที่นี่ก็เห็นตรงกัน</p>
<div class="bar-r"><button class="btn pri" id="tk-add">เพิ่มงาน</button> <button class="btn" id="tk-rf">รีเฟรชจากชีต</button> <a class="btn" href="https://docs.google.com/spreadsheets/d/1zuiBiwOuoqxA0hyXuJv7licVQXJyZXRGnK9K8PykT0o/edit?gid=1654396933" target="_blank" rel="noopener noreferrer">เปิดชีต</a> <span id="tk-sv" style="font-size:13px;color:var(--mute)"></span></div>
<div class="bar-r"><label>ปี <select id="tk-y"></select></label> <label>เดือน <select id="tk-m"></select></label></div>
<div class="tiles" id="tk-t"></div>
<div class="chips" id="tk-fs" role="group" aria-label="กรองสถานะงาน"></div>
<div class="chips" id="tk-fp" role="group" aria-label="กรองสถานะโพสต์"></div>
<div class="bar-r"><input id="tk-q" type="search" placeholder="ค้นหาชื่องาน เลขงาน หรือชื่อคน" style="max-width:360px;width:100%"></div>
<div class="tw"><table><thead><tr><th>No.</th><th>งาน</th><th>Cam Op</th><th>Editor</th><th>Status</th><th>งานที่เสร็จ</th><th>Post</th><th></th></tr></thead><tbody id="tk-b"></tbody></table></div>
</section>

<section class="page" id="p-share" aria-labelledby="h-share">
<h2 id="h-share">SHARE Content Calendar</h2>
<p class="lead">ปฏิทินโพสต์จากชีต SHARE Content Calendar (แท็บ Posting Chanel) กดที่คลิปเพื่อแก้ชื่อหรือสี ติ๊กช่องทางที่โพสต์แล้ว หรือกด + เพิ่มคลิป ชีตจะอัปเดตตามทันที</p>
<div class="bar-r"><button class="btn" id="sh-rf">รีเฟรชจากชีต</button> <a class="btn" href="https://docs.google.com/spreadsheets/d/13MtEK7fkVfTcOAh_nwFWuWXhbeTAbtP3VfJHv0IbC-Q/edit?gid=1151531116" target="_blank" rel="noopener noreferrer">เปิดชีต</a> <span id="sh-sv" style="font-size:13px;color:var(--mute)"></span></div>
<div class="bar-r"><label>ปี <select id="sh-y"></select></label> <label>เดือน <select id="sh-m"></select></label></div>
<div id="sh-lg" style="display:flex;flex-wrap:wrap;gap:6px;margin:8px 0"></div>
<div id="sh-g" style="overflow-x:auto"></div>
</section>
<section class="page" id="p-sst"></section>
<section class="page" id="p-dpt"></section>
<section class="page" id="p-dpp"></section>
<section class="page" id="p-calendar" aria-labelledby="h-calendar">
<h2 id="h-calendar">ปฏิทินงาน</h2>
<p class="lead">เลือกดูได้ 4 แบบ: ภาพรวมว่าแต่ละวันชิชาและไข่มุกทำอะไร ปฏิทินถ่าย ปฏิทินตัด และปฏิทินโพสต์ กดที่วันเพื่อดูรายละเอียดของวันนั้น</p>
<div class="chips" id="cmode" role="group" aria-label="มุมมองปฏิทิน"></div>
<div class="lg" id="lg1"></div>
<div id="cal"></div>
<div class="det" id="det" aria-live="polite"><span class="dt-h">กดที่วันเพื่อดูรายละเอียด</span></div>
</section>
</main>
<div class="scrim" id="scrim" hidden><div class="dlg" id="dlg" role="dialog" aria-modal="true"></div></div>

<script type="application/json" id="state">__STATE__</script>

<script>
var FN={A:'Awareness',C:'Consideration',V:'Conversion'};
var FD={A:'ให้ความรู้ เช็กตัวเอง เทศกาล',C:'เคส รีวิว เลือกคลินิก ค่าใช้จ่าย',V:'โปร แพ็กเกจ นัดปรึกษา'};
var FMT={v:'คลิป',a:'Artwork',p:'คลิป + Artwork'};
var SRC={boss:'ลิสต์เจ้านาย',queue:'คิวไข่มุก',ready:'พร้อมโพสต์',new:'ไอเดียทีม',claude:'Claude เสนอ'};
var TR=['จัดฟัน','รากฟันเทียม','ครอบฟัน','ทั้ง 3','ทั่วไป'];
var STS=['ยังไม่ถ่าย','ยังไม่ตัด','รอเช็กคิว','ต้องทำ AW','กำลังตัด','พร้อมโพสต์','โพสต์แล้ว'];
var CH=['TikTok + FB','TikTok','FB'];
var WD=['อา','จ','อ','พ','พฤ','ศ','ส'],MN=['ม.ค.','ก.พ.','มี.ค.','เม.ย.','พ.ค.','มิ.ย.','ก.ค.','ส.ค.','ก.ย.','ต.ค.','พ.ย.','ธ.ค.'];
var S=JSON.parse(document.getElementById('state').textContent);
var iS='all',iT='all',sF='all',sT='all',sM='all',curDay=null,calMode='all';
var $=function(i){return document.getElementById(i)};
function pd(s){var a=s.split('-');return new Date(+a[0],+a[1]-1,+a[2])}
function fd(s){var d=pd(s);return d.getDate()+' '+MN[d.getMonth()]}
function fw(s){return s?WD[pd(s).getDay()]+' '+fd(s):'ยังไม่ใส่วัน'}
function esc(s){return String(s==null?'':s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;')}
function two(n){return (n<10?'0':'')+n}
var SV='<svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="6" width="13" height="12" rx="2"/><path d="M16 10l5-3v10l-5-3"/></svg>';
var SI='<svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="4" width="18" height="16" rx="2"/><circle cx="9" cy="10" r="1.6"/><path d="M4 18l5-5 4 4 3-3 4 4"/></svg>';
function ic(f){return f==='v'?SV:f==='a'?SI:SV+SI}
function fmt(f){return '<span class="fmt">'+ic(f)+FMT[f]+'</span>'}
function pill(f){return '<span class="pill p-'+f+'">'+FN[f]+'</span>'}
function sched(){return S.P.filter(function(r){return r.d}).sort(function(a,b){return a.d<b.d?-1:a.d>b.d?1:0})}
function colr(f){return f==='A'?'var(--aw)':f==='C'?'var(--co)':'var(--cv)'}

/* บันทึกไปที่เซิร์ฟเวอร์ */
var saveTimer=null;
function setSv(t){$('sv').textContent=t}
function save(){
setSv('กำลังบันทึก…');clearTimeout(saveTimer);
saveTimer=setTimeout(function(){saveTimer=null;
fetch('/api/state',{method:'PUT',headers:{'Content-Type':'application/json'},body:JSON.stringify(S)})
.then(function(r){if(!r.ok)throw 0;setSv('บันทึกแล้ว')})
.catch(function(){setSv('บันทึกไม่สำเร็จ ลองแก้อีกครั้ง')})
},600)}
function changed(){drawAll();save()}
/* กลับมาเปิดหน้านี้อีกครั้ง ให้ดึงข้อมูลล่าสุดที่เพื่อนร่วมทีมแก้ไว้ */
document.addEventListener('visibilitychange',function(){
if(document.visibilityState!=='visible'||!$('scrim').hasAttribute('hidden')||saveTimer)return;
fetch('/api/state',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(JSON.stringify(j)!==JSON.stringify(S)){S=j;drawAll();setSv('อัปเดตข้อมูลล่าสุดแล้ว')}}).catch(function(){})});

function chips(el,list,cur,cb){el.innerHTML='';list.forEach(function(o){var b=document.createElement('button');b.className='f';b.textContent=o[1];b.setAttribute('aria-pressed',String(cur()===o[0]));b.onclick=function(){cb(o[0]);Array.prototype.forEach.call(el.children,function(x,i){x.setAttribute('aria-pressed',String(list[i][0]===cur()))})};el.appendChild(b)})}
function dd(el,list,cur,cb){el.innerHTML='';el.style.cssText='display:inline-flex;margin:0 8px 10px 0;vertical-align:middle';var s=document.createElement('select');s.setAttribute('aria-label',el.getAttribute('aria-label')||'');s.style.cssText='width:auto;flex:0 0 auto;padding:9px 14px;border-radius:12px;border:1px solid var(--line);background:var(--card);font-weight:500;color:var(--ink)';list.forEach(function(o){var op=document.createElement('option');op.value=o[0];op.textContent=o[1];if(o[0]===cur())op.selected=true;s.appendChild(op)});s.onchange=function(){cb(s.value)};el.appendChild(s)}
function tiles(el,rows){el.innerHTML='';['A','C','V'].forEach(function(f){var n=rows.filter(function(r){return r.f===f}).length;var d=document.createElement('div');d.className='tile';d.innerHTML='<div class="bar" style="background:'+colr(f)+'"></div><div class="n">'+n+'</div><div class="l">'+FN[f]+'</div><div class="l">'+FD[f]+'</div>';el.appendChild(d)})}

var iM='all';var MNAME=['มกราคม','กุมภาพันธ์','มีนาคม','เมษายน','พฤษภาคม','มิถุนายน','กรกฎาคม','สิงหาคม','กันยายน','ตุลาคม','พฤศจิกายน','ธันวาคม'];
function mk(r){return r.d?r.d.slice(0,7):'none'}
function mn(k){return k==='none'?'ยังไม่จัดวัน':MNAME[+k.slice(5,7)-1]+' '+k.slice(0,4)}
function monthKeys(){var o={};S.P.forEach(function(r){o[mk(r)]=1});return Object.keys(o).sort(function(a,b){return a==='none'?1:b==='none'?-1:(a<b?-1:1)})}
function drawIdeas(){tiles($('ft'),S.P);var g=$('ig');g.innerHTML='';
var rows=S.P.filter(function(r){return (iS==='all'||r.src===iS)&&(iT==='all'||r.tr===iT)&&mm(r,iM)});
rows.sort(function(a,b){return (a.d||'9')<(b.d||'9')?-1:1});
var lastM=null;rows.forEach(function(r){var m=mk(r);if(m!==lastM){lastM=m;var h=document.createElement('div');h.className='mh';h.style.cssText='grid-column:1/-1;font-weight:500;font-size:16px;margin:8px 0 0;padding:8px 2px 0;border-top:1px solid var(--line)';h.textContent=mn(m)+' · '+rows.filter(function(x){return mk(x)===m}).length+' ไอเดีย';h.style.cursor='pointer';h.title='กดเพื่อดูเฉพาะเดือนนี้';h.onclick=function(){iM=m;drawFm();drawIdeas()};g.appendChild(h)}var d=document.createElement('div');d.className='idea';
d.innerHTML='<div class="t">'+esc(r.t)+'</div><div class="row">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span><span class="tag">'+esc(SRC[r.src]||r.src)+'</span>'+fmt(r.fm)+'</div>'+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'')+'<div class="when"><span class="'+(r.d?'':'tag un')+'">'+(r.d?'โพสต์ '+fw(r.d)+(r.code?' · '+esc(r.code):''):'ยังไม่จัดวัน')+'</span><button class="btn sm">'+(r.d?'แก้ไข':'แก้ไข / ใส่วัน')+'</button></div>';
d.querySelector('button').onclick=function(){editPost(r.id)};g.appendChild(d)});
if(!g.children.length)g.innerHTML='<div class="note">ไม่มีไอเดียที่ตรงกับตัวกรอง</div>'}

var sX='all',hX='all';
function mm(r,v){if(v==='all')return true;if(v==='none')return !r.d;if(!r.d)return false;var p=v.split('-'),y=p[0],m=p[1];return (!y||r.d.slice(0,4)===y)&&(!m||r.d.slice(5,7)===m)}
function monthSel(el,list,cur,cb){el.innerHTML='';el.style.cssText='display:flex;gap:10px;align-items:center;flex-wrap:wrap';var ys={},hasNone=false;list.forEach(function(o){if(/^\d{4}-/.test(o[0]))ys[o[0].slice(0,4)]=1;if(o[0]==='none')hasNone=true});
var v=cur(),y=v==='none'?'none':(v==='all'?'':v.split('-')[0]),m=(v==='all'||v==='none')?'':(v.split('-')[1]||'');
function mkSel(lab,opts,val,on){var w=document.createElement('label');w.style.cssText='display:flex;gap:6px;align-items:center;font-size:13px;color:var(--mute)';w.appendChild(document.createTextNode(lab));var s=document.createElement('select');s.setAttribute('aria-label',lab);s.style.cssText='width:auto;flex:0 0 auto;padding:9px 14px;border-radius:12px;border:1px solid var(--line);background:var(--card);font-weight:500;color:var(--ink)';opts.forEach(function(o){var op=document.createElement('option');op.value=o[0];op.textContent=o[1];if(o[0]===val)op.selected=true;s.appendChild(op)});s.onchange=function(){on(s.value)};w.appendChild(s);return [w,s]}
var yo=[['','ทุกปี']].concat(Object.keys(ys).sort().map(function(k){return [k,k]}));if(hasNone)yo.push(['none','ยังไม่จัดวัน']);
var mo=[['','ทุกเดือน']].concat(MNAME.map(function(n,i){return [('0'+(i+1)).slice(-2),n]}));
function go(){var yy=ys1.value,mmv=ms1.value;cb(yy==='none'?'none':(!yy&&!mmv?'all':(yy+'-'+mmv)))}
var a=mkSel('ปี',yo,y,function(){go()}),b=mkSel('เดือน',mo,m,function(){go()});var ys1=a[1],ms1=b[1];if(y==='none')ms1.disabled=true;el.appendChild(a[0]);el.appendChild(b[0])}
function monthKeysOf(a){var o={};a.forEach(function(r){o[mk(r)]=1});return Object.keys(o).sort(function(x,y){return x==='none'?1:y==='none'?-1:(x<y?-1:1)})}
function lkOk(r){return !!(r&&r.lk&&/^https?:\/\//i.test(r.lk))}
function lkIc(r){return lkOk(r)?' <a href="'+esc(r.lk)+'" target="_blank" rel="noopener noreferrer" title="เปิดงานที่เสร็จแล้ว">🔗</a>':''}
function lkRow(r){return lkOk(r)?'<div style="display:flex;gap:6px;flex-wrap:wrap;margin:6px 0"><a class="btn sm pri" href="'+esc(r.lk)+'" target="_blank" rel="noopener noreferrer">เปิดงานที่เสร็จแล้ว</a><button class="btn sm" data-u="'+esc(r.lk)+'" onclick="try{navigator.clipboard.writeText(this.dataset.u);this.textContent=\'คัดลอกแล้ว\'}catch(e){}">คัดลอกลิงก์</button></div>':(r.lk?'<div class="dt-h">ลิงก์: '+esc(r.lk)+'</div>':'')}
function drawSx(){monthSel($('sx'),[['all','ทุกเดือน']].concat(monthKeysOf(sched()).map(function(k){return [k,mn(k)]})),function(){return sX},function(v){sX=v;drawSum()})}
function drawHx(){monthSel($('hx'),[['all','ทุกเดือน']].concat(monthKeysOf(S.S).map(function(k){return [k,mn(k)]})),function(){return hX},function(v){hX=v;drawShoot()})}
function drawSum(){drawSx();var rows=sched().filter(function(r){return mm(r,sX)});tiles($('st'),rows);
var t=$('st'),x=document.createElement('div');x.className='tile';x.innerHTML='<div class="n">'+rows.length+'</div><div class="l">โพสต์ในแผน</div><div class="l">'+rows.filter(function(r){return r.fm==='p'}).length+' โพสต์เป็นคลิปคู่ Artwork</div>';t.appendChild(x);
var tb=$('tb');tb.innerHTML='';var lastM=null;
rows.filter(function(r){return (sF==='all'||r.f===sF)&&(sT==='all'||r.tr===sT)&&(sM==='all'||r.fm===sM)}).forEach(function(r){var m=mk(r);if(m!==lastM){lastM=m;var hr=document.createElement('tr');hr.innerHTML='<td colspan="8" style="font-weight:500;padding-top:14px">'+mn(m)+'</td>';tb.appendChild(hr)}var tr=document.createElement('tr');
tr.innerHTML='<td class="d">'+fw(r.d)+'</td><td>'+esc(r.t)+lkIc(r)+(r.n?'<span class="sub">'+esc(r.n)+'</span>':'')+'</td><td>'+pill(r.f)+'</td><td>'+esc(r.tr)+'</td><td>'+fmt(r.fm)+'</td><td>'+esc(r.ch)+'</td><td class="st'+(r.st==='รอเช็กคิว'?' warn':'')+'">'+esc(r.st)+'</td><td><button class="btn sm">แก้ไข</button></td>';
tr.querySelector('button').onclick=function(){editPost(r.id)};tb.appendChild(tr)})}

function edMap(){var m={},sd={},n=new Date(),td=n.getFullYear()+'-'+('0'+(n.getMonth()+1)).slice(-2)+'-'+('0'+n.getDate()).slice(-2);S.S.forEach(function(s){sd[s.c]=s.d});
/* คลิปที่ยังไม่ได้ถ่าย (สถานะยังไม่ถ่าย และวันถ่ายยังไม่ถึง) ยังไม่ลงแพลนตัด */
S.P.forEach(function(r){if(!r.ed)return;if(r.st==='ยังไม่ถ่าย'&&!(sd[r.sh]&&sd[r.sh]<=td))return;(m[r.ed]=m[r.ed]||[]).push(r)});return m}
function drawShoot(){drawHx();var sg=$('sg');sg.innerHTML='';var lastH=null;
S.S.slice().filter(function(s){return mm(s,hX)}).sort(function(a,b){return a.d<b.d?-1:1}).forEach(function(s){if(mk(s)!==lastH){lastH=mk(s);var hh=document.createElement('div');hh.style.cssText='grid-column:1/-1;font-weight:500;font-size:16px;margin:8px 0 0;padding:8px 2px 0;border-top:1px solid var(--line)';hh.textContent=mn(mk(s));sg.appendChild(hh)}
var clips=S.P.filter(function(r){return r.sh===s.c}).sort(function(a,b){return (+a.code||0)-(+b.code||0)});
var eds={};clips.forEach(function(r){if(r.ed)eds[r.ed]=1});
var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ถ่าย '+fw(s.d)+'</span><span class="meta">'+esc(s.br)+' ('+esc(s.bc||'-')+')</span></header><div class="meta">'+esc(s.who)+'</div>'+(s.tp||s.sl?'<div class="meta" style="white-space:pre-line;margin-top:6px;padding:8px 10px;background:var(--soft);border-radius:8px">'+(s.tp?'<b>หัวข้อที่จะถ่าย</b>\n'+esc(s.tp):'')+(/^https?:\/\//i.test(s.sl||'')?(s.tp?'\n':'')+'<a href="'+esc(s.sl)+'" target="_blank" rel="noopener noreferrer">📄 เปิดสคริปต์</a>':'')+'</div>':'')+'<ol>'+(clips.map(function(r){return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s.bc||'')+') x '+esc(r.t)+'<small>'+(r.d?'ลง '+fw(r.d):'ยังไม่จัดวัน')+'</small></span></li>'}).join('')||'<li class="dt-h">ยังไม่มีคลิป กดแก้ไขเพื่อเลือกคลิป</li>')+'</ol><div class="ed"><span>'+clips.length+' คลิป · ตัด '+(Object.keys(eds).sort().map(fd).join(', ')||'ยังไม่กำหนด')+'<br>'+esc(s.n)+'</span><button class="btn sm">แก้ไข</button></div>';
c.querySelector('button').onclick=function(){editShoot(s.c)};sg.appendChild(c)});
var E=edMap(),ld=$('ld');ld.innerHTML='';
Object.keys(E).sort().forEach(function(k){var n=E[k].length,b='';for(var i=0;i<n;i++)b+='<i'+(i>=3?' class="x"':'')+'></i>';ld.innerHTML+='<div class="lr"><span>'+fd(k)+'</span><span class="b">'+b+'</span><span class="c">'+n+'</span></div>'});
listUl('ob',S.O.slice().sort(function(a,b){return a.d<b.d?-1:1}),function(o){return fd(o.d)+' '+esc(o.l)},function(i,o){S.O.splice(S.O.indexOf(o),1);changed()});
listUl('cq',S.Q,function(x){return esc(x)},function(i){S.Q.splice(i,1);changed()})}
function listUl(id,arr,lab,del){var ul=$(id);ul.innerHTML='';arr.forEach(function(x,i){var li=document.createElement('li');li.innerHTML='<span>'+lab(x)+'</span><button type="button">ลบ</button>';li.querySelector('button').onclick=function(){del(i,x)};ul.appendChild(li)})}

function drawCal(){var calEl=$('cal');calEl.innerHTML='';
$('lg1').innerHTML='<span><i style="background:var(--aw)"></i>Awareness</span><span><i style="background:var(--co)"></i>Consideration</span><span><i style="background:var(--cv)"></i>Conversion</span><span>ไอคอนมุมขวา = รูปแบบ · เทา = วันที่ไข่มุกหยุดหรือติดงาน</span>';if(calMode==='shoot')$('lg1').innerHTML='<span>เหลือง = วันถ่าย ตัวอักษรคือรหัสสาขา ตามด้วยจำนวนคลิป</span><span>เทา = ไข่มุกหยุดหรือติดงานอื่น</span>';if(calMode==='all')$('lg1').innerHTML='<span><i style="background:var(--warn)"></i>วันถ่าย</span><span><i style="background:var(--soft)"></i>วันตัด</span><span><i style="background:var(--off)"></i>ไข่มุกหยุดหรือติดงาน</span><span>มุก = ไข่มุก · ชิชา = โพสต์ที่ต้องลงวันนั้น และวันที่ต้องเข้ากอง</span>';if(calMode==='edit')$('lg1').innerHTML='<span>ฟ้า = วันที่ไข่มุกตัดต่อ เลขหลัง # คือเลขคลิป</span><span>กรอบแดง = เกิน 3 คลิปต่อวัน</span><span>เหลือง = วันถ่าย (ไม่ตัด)</span>';
var byD={};sched().forEach(function(r){(byD[r.d]=byD[r.d]||[]).push(r)});
var E=edMap(),SH={};S.S.forEach(function(s){SH[s.d]=s});var OF={},OFC={};S.O.forEach(function(o){if(/ชิชา/.test(o.l||''))OFC[o.d]=o.l;else OF[o.d]=o.l});
var MS=window.calMS?calMS():[['ธันวาคม 2026',2026,11,2],['มกราคม 2027',2027,0,5]];
MS.forEach(function(m){var t=document.createElement('div');t.className='cm';t.textContent=m[0];calEl.appendChild(t);
var g=document.createElement('div');g.className='cg';
WD.forEach(function(w){var h=document.createElement('div');h.className='ch';h.textContent=w;g.appendChild(h)});
for(var i=0;i<m[3];i++){var e=document.createElement('div');e.className='cd e';g.appendChild(e)}
var dim=new Date(m[1],m[2]+1,0).getDate();
for(var d=1;d<=dim;d++){(function(d){var k=m[1]+'-'+two(m[2]+1)+'-'+two(d),rs=byD[k],r=rs&&rs[0];
var b=document.createElement('button');b.className='cd';b.setAttribute('aria-pressed',String(curDay===k));
var inner='';if(calMode==='all'){var mk2=[],ck2=[];if(SH[k]){b.classList.add('sh');mk2.push('ถ่าย '+(SH[k].bc||''));if(/ชิชา/.test(SH[k].who||''))ck2.push('เข้ากอง')}if(E[k]){if(!SH[k])b.classList.add(E[k].length>3?'ov':'ed');mk2.push('ตัด '+E[k].length)}if(OF[k]&&!SH[k]){b.classList.add('of');mk2.push('หยุด')}if(OFC[k])ck2.push('หยุด');if(rs)ck2.push('โพสต์ '+rs.length);inner=(mk2.length?'<span class="tg">มุก: '+esc(mk2.join(' · '))+'</span>':'')+(ck2.length?'<span class="tg">ชิชา: '+esc(ck2.join(' · '))+'</span>':'')}else if(calMode==='post'){inner=(r?'<span class="ic">'+ic(r.fm)+'</span><span class="tg">'+(rs.length>1?rs.length+' โพสต์':esc(r.ch))+'</span><span class="bar" style="background:'+colr(r.f)+'"></span>':'');if(OF[k]||OFC[k])b.classList.add('of')}else if(calMode==='shoot'){if(SH[k]){b.classList.add('sh');var sc=S.P.filter(function(x){return x.sh===SH[k].c}).length;inner='<span class="tg">'+esc(SH[k].bc||'')+'</span><span class="tg">'+sc+' คลิป</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}else{var ec=E[k];if(ec){b.classList.add(ec.length>3?'ov':'ed');inner='<span class="tg">ตัด '+ec.length+' คลิป</span><span class="tg">#'+ec.map(function(x){return x.code}).join(',')+'</span>'}else if(SH[k]){b.classList.add('sh');inner='<span class="tg">ถ่าย</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}
b.innerHTML='<span>'+d+'</span>'+inner;
b.setAttribute('aria-label',d+' '+MN[m[2]]+(r?' '+r.t:''));
b.onclick=function(){curDay=k;Array.prototype.forEach.call(document.querySelectorAll('.cd'),function(x){x.setAttribute('aria-pressed','false')});b.setAttribute('aria-pressed','true');showDay(k)};
g.appendChild(b)})(d)}
calEl.appendChild(g)});
if(curDay)showDay(curDay)}
function showModeDay(k){var det=$('det');det.innerHTML='<div class="dd">'+fw(k)+'</div>';var ob=S.O.filter(function(o){return o.d===k});
if(calMode==='shoot'){var ss=S.S.filter(function(s){return s.d===k});
ss.forEach(function(s){var cl=S.P.filter(function(r){return r.sh===s.c}).sort(function(a,b){return (+a.code||0)-(+b.code||0)});var it=document.createElement('div');it.className='item';
it.innerHTML='<div>ถ่ายครั้งที่ '+esc(String(s.c).replace('T',''))+' · '+esc(s.br)+' ('+esc(s.bc||'-')+')</div><div class="dt-h">'+esc(s.who)+'</div>'+(cl.length?'<ol style="margin:8px 0;padding-left:20px">'+cl.map(function(r){return '<li>'+esc(r.code)+' · VDO DP ('+esc(s.bc||'')+') x '+esc(r.t)+'</li>'}).join('')+'</ol>':'<div class="dt-h">ยังไม่มีคลิป กดแก้ไขเพื่อเลือกคลิป</div>')+(s.n?'<div class="dt-h">'+esc(s.n)+'</div>':'')+'<button class="btn sm" style="margin-top:8px">แก้ไขวันถ่าย</button>';
it.querySelector('button').onclick=function(){editShoot(s.c)};det.appendChild(it)});
if(!ss.length){var p=document.createElement('div');p.className='dt-h';p.textContent='ไม่มีวันถ่าย';det.appendChild(p)}
}else{var es=edMap()[k]||[];es.slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)}).forEach(function(r){var it=document.createElement('div');it.className='item';it.innerHTML='<div>'+esc(r.code)+' · '+esc(r.t)+'</div><div class="dt-h">ลง '+fw(r.d)+' · '+esc(r.st)+'</div><button class="btn sm" style="margin-top:6px">แก้ไขคลิป</button>';it.querySelector('button').onclick=function(){editPost(r.id)};det.appendChild(it)});
if(!es.length){var p2=document.createElement('div');p2.className='dt-h';p2.textContent='ไม่มีคลิปต้องตัดวันนี้ กดแก้ไขคลิปที่หน้าสรุปเพื่อใส่วันตัด';det.appendChild(p2)}}
if(ob.length){var n=document.createElement('div');n.className='dt-h';n.style.marginTop='8px';n.textContent=ob.map(function(o){return o.l}).join(' · ');det.appendChild(n)}
if(calMode==='shoot'){var a=document.createElement('button');a.className='btn sm';a.style.marginTop='10px';a.textContent='เพิ่มวันถ่ายวันนี้';a.onclick=function(){editShoot(null,k)};det.appendChild(a)}}
function showAllDay(k){var det=$('det');det.innerHTML='<div class="dd">'+fw(k)+'</div>';
var ss=S.S.filter(function(x){return x.d===k}),es=(edMap()[k]||[]).slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)}),ob=S.O.filter(function(o){return o.d===k}),ps=sched().filter(function(r){return r.d===k});
function grp(name,lines){var g=document.createElement('div');g.className='item';g.innerHTML='<div style="font-weight:500">'+name+'</div>'+(lines.length?'<ul style="margin:4px 0 0;padding-left:20px">'+lines.map(function(x){return '<li>'+x+'</li>'}).join('')+'</ul>':'<div class="dt-h">ไม่มีงานในแพลน</div>');det.appendChild(g)}
var m=[];ss.forEach(function(x){m.push('ถ่ายครั้งที่ '+esc(String(x.c).replace('T',''))+' · '+esc(x.br)+' ('+esc(x.bc||'-')+') '+S.P.filter(function(r){return r.sh===x.c}).length+' คลิป')});
es.forEach(function(r){m.push('ตัด #'+esc(r.code)+' '+esc(r.t))});ob.forEach(function(o){m.push(esc(o.l))});
var c=[];ss.forEach(function(x){if(/ชิชา/.test(x.who||''))c.push('เข้ากองถ่าย · '+esc(x.br))});
ps.forEach(function(r){c.push('ลงโพสต์: '+esc(r.t)+' <span class="tag">'+esc(r.ch)+'</span> <span class="tag">'+esc(r.st)+'</span>')});
grp('ไข่มุก',m);grp('ชิชา',c)}
function showDay(k){if(calMode==='all'){showAllDay(k);return}if(calMode!=='post'){showModeDay(k);return}var det=$('det'),rs=sched().filter(function(r){return r.d===k}),E=edMap(),notes=[];
S.S.forEach(function(s){if(s.d===k)notes.push('วันถ่ายครั้งที่ '+String(s.c).replace('T','')+' · '+s.br+' ('+(s.bc||'-')+')')});
if(E[k])notes.push('ไข่มุกตัด: '+E[k].map(function(x){return x.code||x.t}).join(', '));
S.O.forEach(function(o){if(o.d===k)notes.push(o.l)});
det.innerHTML='<div class="dd">'+fw(k)+'</div>';
rs.forEach(function(r){var it=document.createElement('div');it.className='item';
it.innerHTML='<div>'+esc(r.t)+'</div><div class="row" style="display:flex;gap:6px;flex-wrap:wrap;margin:6px 0;align-items:center">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span>'+fmt(r.fm)+'<span class="tag">'+esc(r.ch)+'</span><span class="tag">'+esc(r.st)+'</span><button class="btn sm">แก้ไข</button></div>'+lkRow(r)+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'');
it.querySelector('button').onclick=function(){editPost(r.id)};det.appendChild(it)});
if(!rs.length){var p=document.createElement('div');p.className='dt-h';p.textContent='ไม่มีโพสต์วันนี้';det.appendChild(p)}
if(notes.length){var n=document.createElement('div');n.className='dt-h';n.style.marginTop='8px';n.textContent=notes.join(' · ');det.appendChild(n)}
var a=document.createElement('button');a.className='btn sm';a.style.marginTop='10px';a.textContent='เพิ่มโพสต์วันนี้';a.onclick=function(){editPost(null,k)};det.appendChild(a)}

function drawEdit(){var E=edMap(),ep=$('ep');ep.innerHTML='';var ks=Object.keys(E).sort();
if(!ks.length){ep.innerHTML='<div class="note">ยังไม่มีคลิปที่กำหนดวันตัด</div>';return}
ks.forEach(function(k){var rs=E[k].slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)});var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ตัด '+fw(k)+'</span><span class="meta" style="'+(rs.length>3?'color:var(--bad)':'')+'">'+rs.length+' คลิป</span></header><ol>'+rs.map(function(r){var s=S.S.filter(function(x){return x.c===r.sh})[0];return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s?s.bc||'':'')+') x '+esc(r.t)+'<small>'+(s?'ถ่าย '+fw(s.d)+' · ':'')+(r.d?'ลง '+fw(r.d):'ยังไม่กำหนดวันลง')+'</small></span></li>'}).join('')+'</ol>';ep.appendChild(c)})}
function drawDup(){listUl('dup',S.D,function(x){return esc(x)},function(i){S.D.splice(i,1);changed()})}
function drawAll(){drawIdeas();drawSum();drawShoot();drawCal();drawEdit();drawDup()}

function opts(list,val,pair){return list.map(function(o){var v=pair?o[0]:o,l=pair?o[1]:o;return '<option value="'+esc(v)+'"'+(v===val?' selected':'')+'>'+esc(l)+'</option>'}).join('')}
function openDlg(html){$('dlg').innerHTML=html;$('scrim').removeAttribute('hidden');var f=$('dlg').querySelector('input,select,textarea');if(f)f.focus()}
function closeDlg(){$('scrim').setAttribute('hidden','');$('dlg').innerHTML=''}
function editPost(id,day){
var r=id?S.P.filter(function(x){return x.id===id})[0]:{id:'',d:day||'',t:'',f:'A',tr:'จัดฟัน',ty:'',ch:'TikTok + FB',code:'',ed:'',st:'ยังไม่ถ่าย',fm:'v',src:'new',n:''};
openDlg('<h3>'+(id?'แก้ไขโพสต์':'เพิ่มไอเดียหรือโพสต์')+'</h3><div class="fg">'+
'<div class="w"><label for="e-t">หัวข้อ</label><input id="e-t" value="'+esc(r.t)+'"></div>'+
'<div><label for="e-d">วันโพสต์ (เว้นว่างถ้ายังไม่จัดวัน)</label><input type="date" id="e-d" value="'+esc(r.d)+'"></div>'+
'<div><label for="e-f">Funnel</label><select id="e-f">'+opts([['A','Awareness'],['C','Consideration'],['V','Conversion']],r.f,1)+'</select></div>'+
'<div><label for="e-tr">ทรีตเมนต์</label><select id="e-tr">'+opts(TR,r.tr)+'</select></div>'+
'<div><label for="e-fm">รูปแบบ</label><select id="e-fm">'+opts([['v','คลิป'],['a','Artwork'],['p','คลิป + Artwork']],r.fm,1)+'</select></div>'+
'<div><label for="e-ty">ประเภท (เช่น สัมภาษณ์หมอ)</label><input id="e-ty" value="'+esc(r.ty)+'"></div>'+
'<div><label for="e-ch">ช่องทาง</label><select id="e-ch">'+opts(CH,r.ch)+'</select></div>'+
'<div><label for="e-code">เลขคลิป (ต่อจาก 181)</label><input id="e-code" value="'+esc(r.code)+'"></div>'+'<div><label for="e-sh">วันถ่าย</label><select id="e-sh"><option value="">ไม่ต้องถ่าย</option>'+opts(S.S.map(function(x){return [x.c,'ถ่าย '+fd(x.d)+' '+(x.bc||'')]}),r.sh||'',1)+'</select></div>'+
'<div><label for="e-ed">วันตัดต่อ</label><input type="date" id="e-ed" value="'+esc(r.ed)+'"></div>'+
'<div><label for="e-st">สถานะ</label><select id="e-st">'+opts(STS,r.st)+'</select></div>'+
'<div class="w"><label for="e-src">ที่มา</label><select id="e-src">'+opts(Object.keys(SRC).map(function(k){return [k,SRC[k]]}),r.src,1)+'</select></div>'+
'<div class="w"><label for="e-lk">ลิงก์งานที่เสร็จแล้ว (Drive / TikTok / Facebook)</label><input id="e-lk" type="url" placeholder="https://..." value="'+esc(r.lk||'')+'"></div>'+
'<div class="w"><label for="e-n">โน้ต</label><textarea id="e-n" rows="2">'+esc(r.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="e-ok">บันทึก</button><button class="btn" id="e-cx">ยกเลิก</button><span class="sp"></span>'+(id?'<button class="btn bad" id="e-del">ลบ</button>':'')+'</div>');
$('e-cx').onclick=closeDlg;
$('e-ok').onclick=function(){var t=$('e-t').value.trim();if(!t){$('e-t').focus();$('e-t').setAttribute('placeholder','ใส่หัวข้อก่อน');return}
var o=id?r:{id:'n'+Date.now().toString(36)};
o.t=t;o.d=$('e-d').value;o.f=$('e-f').value;o.tr=$('e-tr').value;o.fm=$('e-fm').value;o.ty=$('e-ty').value.trim();o.ch=$('e-ch').value;o.code=$('e-code').value.trim();o.sh=$('e-sh').value;o.ed=$('e-ed').value;o.st=$('e-st').value;o.src=$('e-src').value;o.n=$('e-n').value.trim();o.lk=$('e-lk').value.trim();
if(!id)S.P.push(o);closeDlg();changed()};
if(id)$('e-del').onclick=function(){var b=$('e-del');if(b.dataset.s){S.P.splice(S.P.indexOf(r),1);closeDlg();changed()}else{b.dataset.s='1';b.textContent='ยืนยันลบ'}}}
function editShoot(c,day){
var mx=0;S.S.forEach(function(x){mx=Math.max(mx,+String(x.c).replace('T','')||0)});
var s=c?S.S.filter(function(x){return x.c===c})[0]:{c:'T'+(mx+1),d:day||'',br:'',bc:'',who:'',n:''};
openDlg('<h3>'+(c?'แก้ไขวันถ่าย':'เพิ่มวันถ่าย')+'</h3><div class="fg">'+
'<div><label for="s-bc">รหัสสาขา (RS รังสิต, WG เวสต์เกต, RM รามอินทรา, PH พหลโยธิน)</label><input id="s-bc" value="'+esc(s.bc||'')+'"></div>'+
'<div><label for="s-d">วันถ่าย</label><input type="date" id="s-d" value="'+esc(s.d)+'"></div>'+
'<div class="w"><label for="s-br">สาขา</label><input id="s-br" value="'+esc(s.br)+'"></div>'+
'<div class="w"><label for="s-who">ถ่ายอะไร กับใคร</label><input id="s-who" value="'+esc(s.who)+'"></div>'+
'<div class="w"><label for="s-tp">หัวข้อที่จะถ่าย (พิมพ์ได้หลายบรรทัด ปรับได้ตลอด)</label><textarea id="s-tp" rows="4" placeholder="เช่น&#10;1. หมอเล่าเคสรากฟันเทียม&#10;2. รีวิวคนไข้จัดฟัน">'+esc(s.tp||'')+'</textarea></div>'+
'<div class="w"><label for="s-sl">ลิงก์สคริปต์ (Google Docs / Drive)</label><input id="s-sl" type="url" placeholder="https://..." value="'+esc(s.sl||'')+'"></div>'+
'<div class="w"><label>คลิปที่ถ่ายในวันนี้ (ติ๊กเลือกได้หลายคลิป)</label><div id="s-cl" style="max-height:180px;overflow-y:auto;border:1px solid var(--line);border-radius:8px;padding:6px 10px;background:var(--card)">'+S.P.filter(function(r){return r.fm!=='a'&&(r.d||r.sh===s.c)}).sort(function(a,b){return (+a.code||0)-(+b.code||0)||(a.d<b.d?-1:1)}).map(function(r){return '<label style="display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0"><input type="checkbox" class="sck" value="'+esc(r.id)+'" style="width:auto;margin-top:5px"'+(r.sh===s.c?' checked':'')+'><span>'+esc(r.code?r.code+' · ':'')+esc(r.t)+'</span></label>'}).join('')+'</div><div style="display:flex;gap:6px;margin-top:6px"><input id="s-nt" placeholder="พิมพ์ชื่อคลิปใหม่ที่ไม่มีในรายการ"><button type="button" class="btn sm" id="s-na" style="white-space:nowrap">+ เพิ่มคลิป</button></div></div>'+
'<div class="w"><label for="s-n">โน้ต</label><textarea id="s-n" rows="2">'+esc(s.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="s-ok">บันทึก</button><button class="btn" id="s-cx">ยกเลิก</button><span class="sp"></span>'+(c?'<button class="btn bad" id="s-del">ลบ</button>':'')+'</div>');
$('s-cx').onclick=closeDlg;
var addClip=function(){var t=$('s-nt').value.trim();if(!t){$('s-nt').focus();return}var l=document.createElement('label');l.style.cssText='display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0';l.innerHTML='<input type="checkbox" class="sck-new" checked style="width:auto;margin-top:5px"><span>ใหม่ · '+esc(t)+'</span>';l.querySelector('input').dataset.t=t;var cl=$('s-cl');cl.appendChild(l);cl.scrollTop=cl.scrollHeight;$('s-nt').value='';$('s-nt').focus()};
$('s-na').onclick=addClip;$('s-nt').onkeydown=function(e){if(e.key==='Enter'){e.preventDefault();addClip()}};
$('s-ok').onclick=function(){var d=$('s-d').value;if(!d){$('s-d').focus();return}
var o=c?s:{};o.c=s.c;o.bc=$('s-bc').value.trim().toUpperCase();o.d=d;o.br=$('s-br').value.trim();o.who=$('s-who').value.trim();o.n=$('s-n').value.trim();o.tp=$('s-tp').value.trim();o.sl=$('s-sl').value.trim();
var ck={};Array.prototype.forEach.call(document.querySelectorAll('.sck'),function(x){ck[x.value]=x.checked});S.P.forEach(function(r){if(ck[r.id])r.sh=s.c;else if(r.sh===s.c&&ck.hasOwnProperty(r.id))r.sh=''});
Array.prototype.forEach.call(document.querySelectorAll('.sck-new'),function(x,i){if(x.checked)S.P.push({id:'n'+Date.now().toString(36)+i,d:'',t:x.dataset.t,f:'A',tr:'',ty:'',ch:'TikTok + FB',code:'',ed:'',st:'ยังไม่ถ่าย',fm:'v',src:'new',n:'',sh:s.c})});
if(!c)S.S.push(o);closeDlg();changed()};
if(c)$('s-del').onclick=function(){var b=$('s-del');if(b.dataset.s){S.P.forEach(function(r){if(r.sh===s.c)r.sh=''});S.S.splice(S.S.indexOf(s),1);closeDlg();changed()}else{b.dataset.s='1';b.textContent='ยืนยันลบ'}}}

$('scrim').addEventListener('click',function(e){if(e.target===$('scrim'))closeDlg()});
document.addEventListener('keydown',function(e){if(e.key==='Escape')closeDlg()});
$('add-idea').onclick=function(){editPost(null)};
$('add-post').onclick=function(){editPost(null)};
$('add-shoot').onclick=function(){editShoot(null)};
$('dup-add').onclick=function(){var v=$('dup-in').value.trim();if(!v)return;S.D.push(v);$('dup-in').value='';changed()};
$('cq-add').onclick=function(){var v=$('cq-in').value.trim();if(!v)return;S.Q.push(v);$('cq-in').value='';changed()};
$('ob-add').onclick=function(){var d=$('ob-d').value,l=$('ob-l').value.trim();if(!d){$('ob-d').focus();return}S.O.push({d:d,l:l||'ไข่มุกไม่ว่าง'});$('ob-d').value='';$('ob-l').value='';changed()};

dd($('fs'),[['all','ที่มาทั้งหมด']].concat(Object.keys(SRC).map(function(k){return [k,SRC[k]]})),function(){return iS},function(v){iS=v;drawIdeas()});
dd($('fr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return iT},function(v){iT=v;drawIdeas()});
function drawFm(){monthSel($('fm'),[['all','ทุกเดือน']].concat(monthKeys().map(function(k){return [k,mn(k)]})),function(){return iM},function(v){iM=v;drawIdeas()});}
drawFm();
dd($('sf'),[['all','Funnel ทั้งหมด'],['A','Awareness'],['C','Consideration'],['V','Conversion']],function(){return sF},function(v){sF=v;drawSum()});
dd($('sr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return sT},function(v){sT=v;drawSum()});
dd($('sm'),[['all','รูปแบบทั้งหมด'],['v','คลิป'],['a','Artwork'],['p','คลิป + Artwork']],function(){return sM},function(v){sM=v;drawSum()});
dd($('cmode'),[['all','ปฏิทินงานภาพรวม'],['shoot','ปฏิทินถ่าย'],['edit','ปฏิทินตัด'],['post','ปฏิทินโพสต์']],function(){return calMode},function(v){calMode=v;drawCal()});
drawAll();

var pages=['ideas','summary','shoot','edit','calendar','task','share','sst','dpt','dpp'];
function show(){var h=(location.hash||'').replace('#','');if(pages.indexOf(h)<0)h='calendar';
pages.forEach(function(p){$('p-'+p).classList.toggle('on',p===h)});
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){if(b.dataset.p===h||(b.dataset.g||'').split(' ').indexOf(h)>=0)b.setAttribute('aria-current','page');else b.removeAttribute('aria-current')})}
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){b.onclick=function(){location.hash=b.dataset.p;window.scrollTo(0,0)}});
Array.prototype.forEach.call(document.querySelectorAll('.subp'),function(el){dd(el,[['ideas','คิดคอนเทนต์'],['summary','สรุปคอนเทนต์']],function(){return el.parentNode.id.slice(2)},function(v){location.hash=v;window.scrollTo(0,0)})});
window.addEventListener('hashchange',show);show();
var TK=[],tkF={s:'all',p:'all',q:''},TK_ST=['For Review','Editing','Approved','In Queue'],TK_PS=['Posted','In Queue'];
var TK_TH={'For Review':'รอตรวจ','Editing':'กำลังตัด','Approved':'ผ่านแล้ว','In Queue':'อยู่ในคิว'};function tkLab(v){return TK_TH[v]||v}function tkStOpts(l,cur){return opts(l.map(function(v){return [v,tkLab(v)]}),cur,1)}
var TK_COL={'For Review':['#d93025','#fff'],'Editing':['#fff04d','#1a3b54'],'Approved':['#2f6b4f','#fff'],'In Queue':['#e8eaed','#1a3b54'],'Posted':['#2f6b4f','#fff']};
function tkSay(m,bad){var x=$('tk-sv');x.textContent=m;x.style.color=bad?'var(--bad)':'var(--mute)'}
function tkUrl(u){return /^https?:[/][/]/i.test(u||'')}
function tkTime(){var d=new Date();return two(d.getHours())+':'+two(d.getMinutes())}
function loadTasks(quiet){if(!quiet)tkSay('กำลังโหลดจากชีต...');
fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){
if(j.error){tkSay(j.error==='not configured'?'ยังไม่ได้เชื่อมชีต (รอตั้งค่า Apps Script)':'เชื่อมชีตไม่สำเร็จ: '+j.error,true);return}
TK=j.rows||[];drawTask();tkSay('ซิงก์กับชีตล่าสุด '+tkTime())}).catch(function(){tkSay('เชื่อมชีตไม่สำเร็จ ลองกดรีเฟรช',true)})}
function tkSend(body,ok){tkSay('กำลังบันทึกลงชีต...');
fetch('/api/tasks',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify(body)}).then(function(r){return r.json()}).then(function(j){
if(j.error){tkSay('บันทึกไม่สำเร็จ: '+j.error,true);loadTasks(true);return}
tkSay('บันทึกลงชีตแล้ว '+tkTime());ok(j)}).catch(function(){tkSay('บันทึกไม่สำเร็จ',true);loadTasks(true)})}
function tkPatch(r,f){tkSend({op:'update',row:r.row,n:r.n,f:f},function(){for(var k in f)r[k]=f[k];drawTask()})}
function tkPill(el,v){var c=TK_COL[v]||['#e8eaed','#1a3b54'];el.style.background=c[0];el.style.color=c[1]}
function tkSel(r,key,list){var s=document.createElement('select');s.style.cssText='border:0;border-radius:999px;padding:5px 10px;font-weight:500;font:inherit;font-weight:500;width:auto';var cur=r[key];var l=list.slice();if(cur&&l.indexOf(cur)<0)l.push(cur);s.innerHTML=key==='s'?tkStOpts(l,cur):opts(l,cur);tkPill(s,cur);s.onchange=function(){tkPill(s,s.value);tkPatch(r,(function(){var o={};o[key]=s.value;return o})())};return s}
function drawTask(){var cnt={};TK.forEach(function(r){cnt[r.s]=(cnt[r.s]||0)+1});var post=TK.filter(function(r){return r.p==='Posted'}).length;
var tl=$('tk-t');tl.innerHTML='';[['Approved',cnt['Approved']||0],['Editing',cnt['Editing']||0],['For Review',cnt['For Review']||0],['In Queue',cnt['In Queue']||0],['Posted',post]].forEach(function(x){var d=document.createElement('div');d.className='tile';d.innerHTML='<div class="bar" style="background:'+(TK_COL[x[0]]||['#ccc'])[0]+'"></div><div class="n">'+x[1]+'</div><div class="l">'+tkLab(x[0])+'</div>';tl.appendChild(d)});
dd($('tk-fs'),[['all','งานทุกสถานะ']].concat(TK_ST.map(function(s){return [s,tkLab(s)]})),function(){return tkF.s},function(v){tkF.s=v;drawTask()});
dd($('tk-fp'),[['all','โพสต์ทั้งหมด']].concat(TK_PS.map(function(s){return [s,s]})),function(){return tkF.p},function(v){tkF.p=v;drawTask()});
var q=tkF.q.toLowerCase();var rows=TK.filter(function(r){return (tkF.s==='all'||r.s===tkF.s)&&(tkF.p==='all'||r.p===tkF.p)&&(!q||(r.t+' '+r.n+' '+r.c+' '+r.e).toLowerCase().indexOf(q)>=0)});
rows.sort(function(a,b){return (+a.n||0)-(+b.n||0)||a.row-b.row});
var tb=$('tk-b');tb.innerHTML='';
rows.forEach(function(r){var tr=document.createElement('tr');
tr.innerHTML='<td class="d">'+esc(r.n)+'</td><td>'+esc(r.t)+(r.d?'<span class="sub">ส่งงาน '+esc(r.d)+'</span>':'')+'</td><td class="c-c"></td><td class="c-e"></td><td class="c-s"></td><td class="c-l"></td><td class="c-p"></td><td><button class="btn sm">แก้ไข</button></td>';
tr.querySelector('.c-c').appendChild(tkSel(r,'c',TK_PPL));tr.querySelector('.c-e').appendChild(tkSel(r,'e',TK_PPL));tr.querySelector('.c-s').appendChild(tkSel(r,'s',TK_ST));tr.querySelector('.c-p').appendChild(tkSel(r,'p',TK_PS));
tr.querySelector('.c-l').innerHTML=tkUrl(r.l)?'<a href="'+esc(r.l)+'" target="_blank" rel="noopener noreferrer">เปิดงาน</a>':(r.l?esc(r.l):'<span class="dt-h">ยังไม่มีลิงก์</span>');
tr.querySelector('button').onclick=function(){editTask(r)};tb.appendChild(tr)});
if(!rows.length){tb.innerHTML='<tr><td colspan="8" class="dt-h">'+(TK.length?'ไม่พบงานที่ตรงกับตัวกรอง':'ยังไม่มีข้อมูลจากชีต')+'</td></tr>'}}
function editTask(r){var isNew=!r;r=r||{row:0,n:'',d:'',t:'',c:'Kaimook',e:'Kaimook',s:'In Queue',l:'',p:'In Queue'};
function uniq(k){var o={};TK.forEach(function(x){if(x[k])o[x[k]]=1});return Object.keys(o)}
openDlg('<h3>'+(isNew?'เพิ่มงานใหม่ลงชีต':'แก้ไขงาน No. '+esc(r.n))+'</h3><div class="fg">'+
'<div class="w"><label for="k-t">ชื่องาน (Job Description)</label><input id="k-t" value="'+esc(r.t)+'"></div>'+
'<div><label for="k-c">Cam Op</label><input id="k-c" list="k-cl" value="'+esc(r.c)+'"><datalist id="k-cl">'+uniq('c').map(function(x){return '<option value="'+esc(x)+'">'}).join('')+'</datalist></div>'+
'<div><label for="k-e">Editor</label><input id="k-e" list="k-el" value="'+esc(r.e)+'"><datalist id="k-el">'+uniq('e').map(function(x){return '<option value="'+esc(x)+'">'}).join('')+'</datalist></div>'+
'<div><label for="k-s">Status</label><select id="k-s">'+tkStOpts(TK_ST,r.s)+'</select></div>'+
'<div><label for="k-p">Post Status</label><select id="k-p">'+opts(TK_PS,r.p)+'</select></div>'+
'<div class="w"><label for="k-l">ลิงก์งานที่เสร็จแล้ว (Drive Link)</label><input id="k-l" type="url" placeholder="https://..." value="'+esc(r.l)+'"></div>'+
'<div class="w"><label for="k-d">วันที่ส่งงาน (Assign Date)</label><input id="k-d" placeholder="เช่น 08 / 12 / 26" value="'+esc(r.d)+'"></div></div>'+
'<div class="acts"><button class="btn pri" id="k-ok">บันทึกลงชีต</button><button class="btn" id="k-cx">ยกเลิก</button></div>');
$('k-cx').onclick=closeDlg;
$('k-ok').onclick=function(){var t=$('k-t').value.trim();if(!t){$('k-t').focus();return}
var nv={t:t,c:$('k-c').value.trim(),e:$('k-e').value.trim(),s:$('k-s').value,p:$('k-p').value,l:$('k-l').value.trim(),d:$('k-d').value.trim()};
if(isNew){closeDlg();tkSend({op:'add',f:nv},function(){loadTasks(true)});return}
var f={},any=false;for(var k in nv){if(nv[k]!==r[k]){f[k]=nv[k];any=true}}
closeDlg();if(any)tkPatch(r,f)}}
$('tk-add').onclick=function(){editTask(null)};
$('tk-rf').onclick=function(){loadTasks()};
$('tk-q').oninput=function(){tkF.q=this.value.trim();drawTask()};
window.addEventListener('hashchange',function(){if(location.hash==='#task')loadTasks()});
document.addEventListener('visibilitychange',function(){if(!document.hidden&&location.hash==='#task'&&$('dlg').innerHTML==='')loadTasks(true)});
if(location.hash==='#task')loadTasks();


/* ===== แพลนงานรายเดือน: Task Status ผูกกับโพสต์ในหน้า 1-5 ===== */
var PL={y:'',m:''};
var PL_ST=['For Review','Editing','Approved','In Queue'];
function plKeys(){var o={};S.P.forEach(function(r){if(r.d)o[r.d.slice(0,7)]=1});return Object.keys(o).sort()}
function plTask(r){if(!r.tk)return null;for(var i=0;i<TK.length;i++){if(String(TK[i].n)===String(r.tk))return TK[i]}return null}
function plDate(d){var p=d.split('-');return (+p[2])+' '+MNAME[+p[1]-1].slice(0,3)}
function plNorm(s){return String(s||'').toLowerCase().replace(/[ .,:;()|/_x×-]+/g,'')}
function plSel(lab,opts,val,on){var w=document.createElement('label');w.style.cssText='display:flex;gap:6px;align-items:center;font-size:13px;color:var(--mute)';w.appendChild(document.createTextNode(lab));var s=document.createElement('select');s.setAttribute('aria-label',lab);s.style.cssText='width:auto;padding:9px 14px;border-radius:12px;border:1px solid var(--line);background:var(--card);font-weight:500;color:var(--ink)';opts.forEach(function(o){var op=document.createElement('option');op.value=o[0];op.textContent=o[1];if(o[0]===val)op.selected=true;s.appendChild(op)});s.onchange=function(){on(s.value)};w.appendChild(s);return w}
function plStSel(val,list,on,dis){var s=document.createElement('select');s.style.cssText='width:auto;padding:7px 10px;border-radius:999px;border:1px solid var(--line);font-weight:600;font-size:13px';var c=TK_COL[val];if(c){s.style.background=c[0];s.style.color=c[1]}list.forEach(function(v){var o=document.createElement('option');o.value=v;o.textContent=list===PL_ST?tkLab(v):v;if(v===val)o.selected=true;s.appendChild(o)});s.disabled=!!dis;s.onchange=function(){on(s.value)};return s}
function plBtn(txt,fn,pri){var b=document.createElement('button');b.className='btn'+(pri?' pri':'');b.textContent=txt;b.onclick=fn;b.style.fontSize='13px';return b}
function drawPlan(){
 var box=$('pl-b');if(!box)return;
 var ks=plKeys();if(!PL.y){var n=new Date(),k=n.getFullYear()+'-'+('0'+(n.getMonth()+1)).slice(-2);if(ks.indexOf(k)<0)k=ks[0]||k;PL.y=k.slice(0,4);PL.m=k.slice(5)}
 var ys={};ks.forEach(function(k){ys[k.slice(0,4)]=1});var yl=Object.keys(ys).sort().map(function(y){return [y,y]});
 var ml=ks.filter(function(k){return k.slice(0,4)===PL.y}).map(function(k){return [k.slice(5),MNAME[+k.slice(5)-1]]});
 if(!ml.some(function(o){return o[0]===PL.m}))PL.m=ml.length?ml[0][0]:'';
 var f=$('pl-f');f.innerHTML='';f.style.cssText='display:flex;gap:10px;flex-wrap:wrap;align-items:center';
 f.appendChild(plSel('ปี',yl,PL.y,function(v){PL.y=v;drawPlan()}));
 f.appendChild(plSel('เดือน',ml,PL.m,function(v){PL.m=v;drawPlan()}));
 var key=PL.y+'-'+PL.m;
 var rows=S.P.filter(function(r){return r.d&&r.d.slice(0,7)===key}).sort(function(a,b){return a.d<b.d?-1:a.d>b.d?1:0});
 var linked=0,appr=0,posted=0;rows.forEach(function(r){var t=plTask(r);if(t){linked++;if(t.s==='Approved')appr++;if(t.p==='Posted')posted++}});
 var tl=$('pl-t');tl.style.cssText='display:flex;gap:8px;flex-wrap:wrap;margin:10px 0';
 tl.innerHTML=[['โพสต์ในเดือนนี้',rows.length],['เชื่อมงานในชีตแล้ว',linked],['งานผ่านแล้ว',appr],['โพสต์แล้ว',posted]].map(function(a){return '<div style="flex:1 1 120px;background:var(--card);border:1px solid var(--line);border-radius:14px;padding:10px 14px"><div style="font-size:22px;font-weight:700">'+a[1]+'</div><div style="font-size:12px;color:var(--mute)">'+a[0]+'</div></div>'}).join('');
 box.innerHTML='';
 if(!rows.length){box.innerHTML='<p class="lead">เดือนนี้ยังไม่มีโพสต์ในแพลน</p>';return}
 rows.forEach(function(r){
  var t=plTask(r);
  var c=document.createElement('div');c.style.cssText='background:var(--card);border:1px solid var(--line);border-radius:16px;padding:12px 14px;margin:8px 0;display:flex;flex-direction:column;gap:8px';
  var h=document.createElement('div');h.style.cssText='display:flex;gap:10px;align-items:flex-start';
  h.innerHTML='<span style="flex:0 0 auto;background:#e8f1fb;color:#1a3b54;border-radius:10px;padding:4px 10px;font-weight:700;font-size:13px">'+esc(plDate(r.d))+'</span><div style="flex:1 1 auto"><div style="font-weight:600">'+esc(r.t)+'</div><div style="font-size:12px;color:var(--mute)">'+esc([r.ch,r.ty,r.tr].filter(Boolean).join(' · '))+'</div></div>';
  c.appendChild(h);
  var a=document.createElement('div');a.style.cssText='display:flex;gap:8px;flex-wrap:wrap;align-items:center';
  if(!TK.length){a.textContent='กำลังโหลดงานจากชีต…';a.style.color='var(--mute)'}
  else if(!t){
   var m=document.createElement('span');m.textContent='ยังไม่เชื่อมกับงานในชีต';m.style.cssText='font-size:13px;color:var(--mute)';a.appendChild(m);
   a.appendChild(plBtn('เลือกงานในชีต',function(){plPick(r)}));
   a.appendChild(plBtn('สร้างงานใหม่ในชีต',function(){plCreate(r)},true));
  } else {
   var l1=document.createElement('span');l1.textContent='งาน';l1.style.cssText='font-size:12px;color:var(--mute)';a.appendChild(l1);
   a.appendChild(plStSel(t.s,PL_ST,function(v){tkPatch(t,{s:v})}));
   var l2=document.createElement('span');l2.textContent='โพสต์';l2.style.cssText='font-size:12px;color:var(--mute)';a.appendChild(l2);
   a.appendChild(plStSel(t.p,TK_PS,function(v){tkPatch(t,{p:v})}));
   var lk=t.l||r.lk||'';
   if(lk&&/^https?:/i.test(lk)){var an=document.createElement('a');an.href=lk;an.target='_blank';an.rel='noopener noreferrer';an.textContent='🔗 เปิดงาน';an.style.cssText='font-size:13px';a.appendChild(an)}
   a.appendChild(plBtn(lk?'แก้ลิงก์':'ใส่ลิงก์งานเสร็จ',function(){plLink(r,t)}));
   a.appendChild(plBtn('แก้ไขงาน',function(){editTask(t)}));
   a.appendChild(plBtn('ยกเลิกการเชื่อม',function(){delete r.tk;save();drawPlan()}));
   var nn=document.createElement('span');nn.textContent='No. '+t.n+(t.c?' · '+t.c:'')+(t.e?' · '+t.e:'');nn.style.cssText='font-size:12px;color:var(--mute)';a.appendChild(nn);
  }
  c.appendChild(a);box.appendChild(c);
 });
}
function plLink(r,t){
 openDlg('<h3>ลิงก์งานที่เสร็จแล้ว</h3><div class="fg"><label for="pl-l">ลิงก์ (Drive หรืออื่น ๆ)</label><input id="pl-l" type="url" placeholder="https://..." value="'+esc(t.l||r.lk||'')+'"></div><div class="acts"><button class="btn pri" id="pl-ok">บันทึก</button><button class="btn" id="pl-x">ยกเลิก</button></div>');
 $('pl-x').onclick=closeDlg;$('pl-l').focus();
 $('pl-ok').onclick=function(){var v=$('pl-l').value.trim();closeDlg();r.lk=v;save();if(v!==t.l)tkPatch(t,{l:v});else drawPlan()};
}
function plPick(r){
 openDlg('<h3>เลือกงานในชีตให้โพสต์นี้</h3><p class="lead" style="margin:0 0 8px">'+esc(r.t)+'</p><input id="pl-q" type="search" placeholder="ค้นหาชื่องานหรือเลขงาน" style="width:100%"><div id="pl-list" style="max-height:50vh;overflow:auto;margin-top:8px"></div><div class="acts"><button class="btn" id="pl-x">ปิด</button></div>');
 $('pl-x').onclick=closeDlg;
 function dr(){var q=plNorm($('pl-q').value);var used={};S.P.forEach(function(p){if(p.tk)used[p.tk]=1});
  var L=TK.filter(function(t){return !used[t.n]&&(!q||plNorm(t.n+t.t).indexOf(q)>=0)}).sort(function(a,b){return (+b.n||0)-(+a.n||0)}).slice(0,40);
  var el=$('pl-list');el.innerHTML='';
  if(!L.length){el.textContent='ไม่พบงานที่ยังไม่ถูกเชื่อม';return}
  L.forEach(function(t){var b=document.createElement('button');b.className='btn';b.style.cssText='display:block;width:100%;text-align:left;margin:4px 0';b.textContent=t.n+' · '+t.t+' ('+t.s+')';b.onclick=function(){r.tk=String(t.n);closeDlg();save();if(r.lk&&!t.l)tkPatch(t,{l:r.lk});else drawPlan()};el.appendChild(b)})}
 $('pl-q').oninput=dr;dr();
}
function plCreate(r){
 var p=r.d.split('-');var ds=p[2]+' / '+p[1]+' / '+p[0].slice(2);
 tkSend({op:'add',f:{t:r.t,c:'',e:'',s:'In Queue',p:'In Queue',l:r.lk||'',d:ds}},function(){
  fetch('/api/tasks',{cache:'no-store'}).then(function(x){return x.json()}).then(function(j){TK=j.rows||[];var best=null;TK.forEach(function(t){if(t.t===r.t&&(!best||(+t.n||0)>(+best.n||0)))best=t});if(best){r.tk=String(best.n);save()}drawTask()})});
}
function plAuto(){
 var used={};S.P.forEach(function(p){if(p.tk)used[p.tk]=1});var c=0;
 S.P.forEach(function(r){if(r.tk||!r.t)return;var k=plNorm(r.t).slice(0,12);if(k.length<8)return;var ms=TK.filter(function(t){return !used[t.n]&&plNorm(t.t).indexOf(k)>=0});if(ms.length===1){r.tk=String(ms[0].n);used[ms[0].n]=1;c++}});
 if(c)save();tkSay(c?'จับคู่ให้ '+c+' โพสต์':'ไม่พบโพสต์ที่จับคู่ได้ชัดเจน');drawPlan();
}
(function(){
 var sec=$('p-task');if(!sec)return;var lead=sec.querySelector('.lead');
 var box=document.createElement('div');box.id='pl';
 box.innerHTML='<h3 style="margin:18px 0 6px">แพลนงานรายเดือน</h3><p class="lead" style="margin:0 0 8px">โพสต์จากหน้า 1-5 แยกตามเดือน เปลี่ยนสถานะงานหรือใส่ลิงก์งานเสร็จได้ที่นี่ ชีตอัปเดตให้ทันที</p><div id="pl-f"></div><div id="pl-t"></div><div id="pl-b"></div><div class="bar-r"><button class="btn" id="pl-auto">จับคู่งานกับชีตอัตโนมัติ</button></div><h3 style="margin:24px 0 6px">งานทั้งหมดในชีต</h3>';
 lead.parentNode.insertBefore(box,lead.nextSibling);
 $('pl-auto').onclick=plAuto;
})();
var _dtOrig=drawTask;drawTask=function(){_dtOrig();drawPlan()};
window.addEventListener('hashchange',function(){if(location.hash==='#task')drawPlan()});
drawPlan();

var TKM={y:0,m:0};
function tkDates(){var cur='';TK.forEach(function(r){var m=/^\s*(\d+)\s*\/\s*(\d+)\s*\/\s*(\d+)/.exec(r.d||'');if(m){var yy=+m[3];var y=yy>=100?(yy>2400?yy-543:yy):(yy>=60?2500+yy-543:2000+yy);cur=y+'-'+two(+m[2])+'-'+two(+m[1])}r._dt=cur})}
var _dtM=drawTask;
drawTask=function(){var ALL=TK;tkDates();var keys={};ALL.forEach(function(r){if(r._dt)keys[r._dt.slice(0,7)]=1});var ks=Object.keys(keys).sort();
if(!TKM.y&&ks.length){var now=new Date();var nk=now.getFullYear()+'-'+two(now.getMonth()+1);var pick=keys[nk]?nk:ks[ks.length-1];TKM.y=+pick.slice(0,4);TKM.m=+pick.slice(5)}
var ys=[];ks.forEach(function(k){var y=+k.slice(0,4);if(ys.indexOf(y)<0)ys.push(y)});var cy=new Date().getFullYear();[2026,2027,cy,cy+1].forEach(function(y){if(ys.indexOf(y)<0)ys.push(y)});ys.sort();
var ms=[1,2,3,4,5,6,7,8,9,10,11,12];
var sy=$('tk-y'),sm=$('tk-m');sy.innerHTML=ys.map(function(y){return '<option value="'+y+'"'+(y===TKM.y?' selected':'')+'>'+y+'</option>'}).join('');
sm.innerHTML='<option value="0"'+(TKM.m===0?' selected':'')+'>ทุกเดือน</option>'+ms.map(function(m){return '<option value="'+m+'"'+(m===TKM.m?' selected':'')+'>'+MNAME[m-1]+'</option>'}).join('');
sy.onchange=function(){TKM.y=+sy.value;drawTask()};sm.onchange=function(){TKM.m=+sm.value;drawTask()};
TK=ALL.filter(function(r){if(!r._dt)return false;if(+r._dt.slice(0,4)!==TKM.y)return false;return !TKM.m||+r._dt.slice(5,7)===TKM.m});
try{_dtM()}finally{TK=ALL}};
var TK_PPL=['Kaimook','Jame','P,Bas','Not know'];TK_COL['Kaimook']=['#d9ead3','#2f6b4f'];TK_COL['Jame']=['#cfe2f3','#1c4587'];TK_COL['P,Bas']=['#fbd0b5','#7a3b12'];TK_COL['Not know']=['#e8eaed','#1a3b54'];
if(location.hash==='#task'&&TK.length)drawTask();


var SH={months:[],data:null,y:0,m:0,busy:false},SH_PL=['Facebook','Instagram','LINE','Google Business','YouTube','TikTok','Lemon8','อื่นๆ'],SH_PS=['FB','IG','LINE','GBP','YT','TT','L8','+'],SH_TY=[['#b4a7d6','คลิปคอนเทนต์'],['#00ffff','แนะนำทันตแพทย์'],['#00ff00','โฆษณา/โปรโมชัน'],['#ffff00','Event Day'],['#ff9900','วันสำคัญ/เทศกาล'],['#ff00ff','Broadcast Line OA']],SH_DOW=['อาทิตย์','จันทร์','อังคาร','พุธ','พฤหัสบดี','ศุกร์','เสาร์'];
function shSay(m,bad){var x=$('sh-sv');if(!x)return;x.textContent=m;x.style.color=bad?'var(--bad)':'var(--mute)'}
function shGet(y,m,quiet){if(!quiet)shSay('กำลังโหลดจากชีต...');var q=y?'?y='+y+'&m='+m:'';
return fetch('/api/share'+q,{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(j.error){shSay('เชื่อมต่อชีตไม่สำเร็จ ('+j.error+')',true);return null}SH.months=j.months||[];SH.data=j.data;if(j.data){SH.y=j.data.y;SH.m=j.data.m}shSay('ซิงก์กับชีตล่าสุด '+tkTime());drawShare();return j}).catch(function(){shSay('เชื่อมต่อชีตไม่สำเร็จ',true);return null})}
function shInit(){var n=new Date();shGet(n.getFullYear(),n.getMonth()+1).then(function(j){if(j&&!j.data&&SH.months.length){var l=SH.months[SH.months.length-1];shGet(l.y,l.m)}})}
function shSend(body,ok){shSay('กำลังบันทึกลงชีต...');return fetch('/api/share',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify(body)}).then(function(r){return r.json()}).then(function(j){if(j&&j.ok){shSay('บันทึกลงชีตแล้ว '+tkTime());if(ok)ok(j);return shGet(SH.y,SH.m,true)}shSay(j&&j.error==='stale'?'ชีตถูกแก้ไปแล้ว รีเฟรชแล้วลองใหม่':'บันทึกไม่สำเร็จ ('+((j&&j.error)||'?')+')',true);return shGet(SH.y,SH.m,true)}).catch(function(){shSay('บันทึกไม่สำเร็จ',true)})}
function shBg(c){c=(c||'').toLowerCase();return (!c||c==='#ffffff')?'#fff':c}
function shDlg(it,day,wk){var isNew=!it;var sel=isNew?SH_TY[0][0]:shBg(it.bg);
var tys=SH_TY.map(function(x){return '<label style="display:inline-flex;align-items:center;gap:4px;margin:2px 8px 2px 0"><input type="radio" name="sh-c" value="'+x[0]+'"'+(x[0]===sel?' checked':'')+'><span style="background:'+x[0]+';border:1px solid #888;width:16px;height:16px;display:inline-block;border-radius:3px"></span>'+x[1]+'</label>'}).join('');
openDlg('<h3>'+(isNew?'เพิ่มคลิป วันที่ '+day.day:'แก้คลิป')+'</h3><div class="fg"><label for="sh-t">ชื่อรายการ (รูปแบบ: DP All ชื่อคลิป 19.00 / chicha)</label><textarea id="sh-t" rows="3" style="width:100%">'+(isNew?'':esc(it.text))+'</textarea></div><div class="fg"><div>ประเภท (สีช่อง)</div>'+tys+'</div><div class="acts"><button class="btn pri" id="sh-ok">'+(isNew?'เพิ่มลงชีต':'บันทึก')+'</button><button class="btn" id="sh-x">ยกเลิก</button>'+(isNew?'':'<button class="btn" id="sh-del" style="margin-left:auto;color:var(--bad)">ลบคลิป</button>')+'</div>');
$('sh-x').onclick=closeDlg;
function col(){var r=document.querySelector('input[name="sh-c"]:checked');return r?r.value:SH_TY[0][0]}
$('sh-ok').onclick=function(){var txt=$('sh-t').value.trim();if(!txt){$('sh-t').focus();return}var c=col();closeDlg();
if(isNew){shSend({op:'add',numRow:wk.numRow,c0:day.c0,text:txt,color:c})}
else{var jobs=Promise.resolve();if(txt!==it.text)jobs=jobs.then(function(){return shSend({op:'text',row:it.row,c0:day.c0,text:txt,old:it.text})});if(c!==shBg(it.bg))jobs=jobs.then(function(){return shSend({op:'color',row:it.row,c0:day.c0,color:c})})}};
if(!isNew)$('sh-del').onclick=function(){if(!confirm('ลบคลิปนี้ออกจากชีต?'))return;closeDlg();shSend({op:'delete',row:it.row,c0:day.c0,old:it.text})}}
function drawShare(){var d=SH.data;var sy=$('sh-y'),sm=$('sh-m');if(!sy)return;var ys=[];SH.months.forEach(function(x){if(ys.indexOf(x.y)<0)ys.push(x.y)});
sy.innerHTML=ys.map(function(y){return '<option value="'+y+'"'+(y===SH.y?' selected':'')+'>'+y+'</option>'}).join('');
sm.innerHTML=SH.months.filter(function(x){return x.y===SH.y}).map(function(x){return '<option value="'+x.m+'"'+(x.m===SH.m?' selected':'')+'>'+MNAME[x.m-1]+'</option>'}).join('');
sy.onchange=function(){var l=SH.months.filter(function(x){return x.y===+sy.value});var pm=l.filter(function(x){return x.m===SH.m})[0]||l[l.length-1];if(pm)shGet(pm.y,pm.m)};
sm.onchange=function(){shGet(SH.y,+sm.value)};
$('sh-lg').innerHTML=SH_TY.map(function(x){return '<span style="background:'+x[0]+';border:1px solid #888;border-radius:10px;padding:1px 8px;font-size:12px">'+x[1]+'</span>'}).join('');
var g=$('sh-g');if(!d){g.innerHTML='<p>ไม่พบข้อมูลเดือนนี้ในชีต</p>';return}
var h='<table style="border-collapse:collapse;width:100%;min-width:980px;table-layout:fixed"><thead><tr>';SH_DOW.forEach(function(n){h+='<th style="background:#6aa84f;color:#fff;border:1px solid #888;padding:6px">'+n+'</th>'});h+='</tr></thead><tbody>';
d.weeks.forEach(function(wk,wi){h+='<tr>';wk.days.forEach(function(dy,di){if(!dy.day){h+='<td style="background:#ccc;border:1px solid #888"></td>';return}
h+='<td style="border:1px solid #888;vertical-align:top;padding:4px;background:'+(di===0?'#f1f1f1':'#fff')+'"><div style="text-align:right;font-weight:700;font-size:15px">'+dy.day+'</div>';
dy.items.forEach(function(it,ii){h+='<div style="background:'+shBg(it.bg)+';border:1px solid #bbb;border-radius:4px;margin:3px 0;padding:3px 5px;font-size:12px;line-height:1.35"><div class="shi" data-w="'+wi+'" data-d="'+di+'" data-i="'+ii+'" tabindex="0" role="button" style="cursor:pointer;white-space:pre-wrap">'+esc(it.text)+'</div><div style="margin-top:2px">';
it.ticks.forEach(function(tk,p){if(tk===null)return;h+='<button class="sht" data-w="'+wi+'" data-d="'+di+'" data-i="'+ii+'" data-p="'+p+'" aria-pressed="'+tk+'" title="'+SH_PL[p]+'" style="border:1px solid #666;border-radius:10px;font-size:10px;padding:0 5px;margin:1px;cursor:pointer;background:'+(tk?'#2f6b4f':'#fff')+';color:'+(tk?'#fff':'#333')+'">'+SH_PS[p]+'</button>'});
h+='</div></div>'});
h+='<button class="shn btn sm" data-w="'+wi+'" data-d="'+di+'" style="font-size:12px">+ เพิ่มคลิป</button></td>'});h+='</tr>'});h+='</tbody></table>';g.innerHTML=h;
function it_(el){var w=d.weeks[+el.getAttribute('data-w')],dy=w.days[+el.getAttribute('data-d')];return {w:w,dy:dy,it:dy.items[+el.getAttribute('data-i')]}}
Array.prototype.forEach.call(g.querySelectorAll('.shi'),function(el){var o=function(){var x=it_(el);shDlg(x.it,x.dy,x.w)};el.onclick=o;el.onkeydown=function(e){if(e.key==='Enter'||e.key===' '){e.preventDefault();o()}}});
Array.prototype.forEach.call(g.querySelectorAll('.sht'),function(el){el.onclick=function(){var x=it_(el),p=+el.getAttribute('data-p'),nv=!x.it.ticks[p];x.it.ticks[p]=nv;el.setAttribute('aria-pressed',String(nv));el.style.background=nv?'#2f6b4f':'#fff';el.style.color=nv?'#fff':'#333';shSend({op:'tick',row:x.it.row,c0:x.dy.c0,p:p,v:nv})}});
Array.prototype.forEach.call(g.querySelectorAll('.shn'),function(el){el.onclick=function(){var w=d.weeks[+el.getAttribute('data-w')],dy=w.days[+el.getAttribute('data-d')];shDlg(null,dy,w)}})}
$('sh-rf').onclick=function(){shGet(SH.y,SH.m)};
window.addEventListener('hashchange',function(){if(location.hash==='#share'&&!SH.data)shInit()});
document.addEventListener('visibilitychange',function(){if(!document.hidden&&location.hash==='#share'&&SH.y)shGet(SH.y,SH.m,true)});
/*TB*/
var TBS=[{p:'sst',t:'SS Testimonial',gid:1394836363,sub:'ชีต SS Testimonial (Smile Signature) รายชื่อเคสรีวิว/อินฟลูเอนเซอร์'},{p:'dpt',t:'DP Testimonial',gid:1531684820,sub:'ชีต DP Testimonial (Dental Planet) รายชื่อเคสรีวิว/อินฟลูเอนเซอร์'},{p:'dpp',t:'DP Photo lists',gid:1330492082,sub:'ชีต DP Photo lists รายการรูปคนไข้ / Before-After ที่เก็บไว้'}];
var TBD={};
function tbCfg(k){return TBS.filter(function(x){return x.p===k})[0]}
function tbSay(k,m,bad){var e=$('tb-sv-'+k);if(e){e.textContent=m;e.style.color=bad?'#b00020':'var(--mute)'}}
function tbPost(k,body){body.t=tbCfg(k).t;tbSay(k,'กำลังบันทึกลงชีต...');return fetch('/api/share',{method:'POST',headers:{'Content-Type':'text/plain'},body:JSON.stringify(body)}).then(function(r){return r.json()}).then(function(j){if(j.error){tbSay(k,j.error==='stale'?'ข้อมูลในชีตเปลี่ยนไปแล้ว กรุณารีเฟรชแล้วลองใหม่':'บันทึกไม่สำเร็จ: '+j.error,true);tbGet(k,true);return false}return tbGet(k,true).then(function(){tbSay(k,'บันทึกแล้ว '+new Date().toLocaleTimeString('th-TH'));return true})}).catch(function(){tbSay(k,'เชื่อมต่อไม่ได้',true);return false})}
function tbGet(k,quiet){if(!quiet)tbSay(k,'กำลังโหลดจากชีต...');return fetch('/api/share?t='+encodeURIComponent(tbCfg(k).t)+'&_='+Date.now()).then(function(r){return r.json()}).then(function(j){if(j.error){tbSay(k,'โหลดไม่สำเร็จ: '+j.error,true);return}var rows=j.rows.filter(function(r){for(var i=0;i<r.v.length;i++){if(!r.f[i]&&String(r.v[i]).trim()!=='')return true}return false});var d=TBD[k]||{lim:100,q:''};d.head=j.head;d.rows=rows;TBD[k]=d;tbDraw(k);if(!quiet)tbSay(k,'โหลดแล้ว '+rows.length+' แถว')}).catch(function(){tbSay(k,'เชื่อมต่อไม่ได้',true)})}
function tbInit(k){if(!TBD[k]||!TBD[k].rows)tbGet(k)}
function tbShell(c){var k=c.p;var el=$('p-'+k);el.setAttribute('aria-labelledby','h-'+k);el.innerHTML='<h2 id="h-'+k+'">'+esc(c.t)+'</h2><p class="lead">'+esc(c.sub)+' กดที่แถวเพื่อแก้ไข หรือกด + เพิ่มรายการ ชีตจะอัปเดตตามทันที</p><div class="bar-r"><button class="btn" id="tb-rf-'+k+'">รีเฟรชจากชีต</button> <a class="btn" href="https://docs.google.com/spreadsheets/d/13MtEK7fkVfTcOAh_nwFWuWXhbeTAbtP3VfJHv0IbC-Q/edit#gid='+c.gid+'" target="_blank" rel="noopener noreferrer">เปิดชีต</a> <button class="btn pri" id="tb-add-'+k+'">+ เพิ่มรายการ</button> <span id="tb-sv-'+k+'" style="font-size:13px;color:var(--mute)"></span></div><div class="bar-r"><input id="tb-q-'+k+'" type="search" placeholder="ค้นหา..." style="min-width:200px"> <span id="tb-n-'+k+'" style="font-size:13px;color:var(--mute)"></span></div><div id="tb-g-'+k+'" style="overflow-x:auto"></div>';$('tb-rf-'+k).onclick=function(){tbGet(k)};$('tb-add-'+k).onclick=function(){tbEdit(k,0)};$('tb-q-'+k).oninput=function(){var d=TBD[k]||{};d.q=this.value.toLowerCase();d.lim=100;TBD[k]=d;tbDraw(k)}}
function tbDraw(k){var d=TBD[k];if(!d||!d.rows)return;var g=$('tb-g-'+k);if(!g)return;var q=d.q||'';var rows=d.rows.filter(function(r){return !q||r.v.join(' ').toLowerCase().indexOf(q)>=0}).slice().reverse();var tot=rows.length;rows=rows.slice(0,d.lim||100);var nc=Math.min(d.head.length,k==='dpp'?6:8);var h='<table style="border-collapse:collapse;width:100%;font-size:13px"><thead><tr>';for(var i=0;i<nc;i++)h+='<th style="text-align:left;padding:6px 8px;background:#e8f1fb;border:1px solid #cfd8e3;white-space:nowrap">'+esc(d.head[i])+'</th>';h+='<th style="padding:6px 8px;background:#e8f1fb;border:1px solid #cfd8e3"></th></tr></thead><tbody>';rows.forEach(function(r){h+='<tr data-r="'+r.row+'" style="cursor:pointer">';for(var i=0;i<nc;i++){var x=String(r.v[i]);h+='<td style="padding:5px 8px;border:1px solid #e0e6ee;max-width:260px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap" title="'+esc(x)+'">'+esc(x)+'</td>'}h+='<td style="padding:5px 8px;border:1px solid #e0e6ee"><button class="btn" data-e="'+r.row+'">แก้ไข</button></td></tr>'});h+='</tbody></table>';if(tot>rows.length)h+='<p><button class="btn" id="tb-more-'+k+'">แสดงเพิ่ม ('+(tot-rows.length)+' แถวที่เหลือ)</button></p>';g.innerHTML=h;$('tb-n-'+k).textContent='ทั้งหมด '+tot+' แถว (เรียงใหม่สุดไว้บน)';Array.prototype.forEach.call(g.querySelectorAll('tr[data-r]'),function(tr){tr.onclick=function(){tbEdit(k,+tr.getAttribute('data-r'))}});var mb=$('tb-more-'+k);if(mb)mb.onclick=function(){d.lim=(d.lim||100)+200;tbDraw(k)}}
function tbEdit(k,row){var d=TBD[k];if(!d||!d.rows)return;var r=null;if(row){r=d.rows.filter(function(x){return x.row===row})[0];if(!r)return}var h='<h3>'+(r?'แก้ไขรายการ (แถว '+r.row+')':'เพิ่มรายการใหม่')+' - '+esc(tbCfg(k).t)+'</h3><div class="fg" style="max-height:60vh;overflow:auto">';d.head.forEach(function(name,i){var v=r?String(r.v[i]):'';var ro=r&&r.f[i];var long=v.length>45||v.indexOf('\n')>=0;var dl='';if(/^(type|types|status|branch)\s*$/i.test(String(name).trim())){var seen={};d.rows.forEach(function(x){var s=String(x.v[i]).trim();if(s)seen[s]=1});var ks=Object.keys(seen);if(ks.length<=14)dl=ks}h+='<label for="tb-f'+i+'">'+esc(name)+(ro?' (สูตร แก้ในชีตเท่านั้น)':'')+'</label>';if(long)h+='<textarea id="tb-f'+i+'" rows="3"'+(ro?' disabled':'')+'>'+esc(v)+'</textarea>';else h+='<input id="tb-f'+i+'" value="'+esc(v)+'"'+(ro?' disabled':'')+(dl?' list="tb-dl'+i+'"':'')+'>'+(dl?'<datalist id="tb-dl'+i+'">'+dl.map(function(s){return'<option value="'+esc(s)+'">'}).join('')+'</datalist>':'')});h+='</div><div class="acts">'+(r?'<button class="btn" id="tb-del" style="margin-right:auto;color:#b00020">ลบรายการ</button>':'')+'<button class="btn" id="tb-cx">ยกเลิก</button><button class="btn pri" id="tb-ok">บันทึก</button></div>';openDlg(h);$('tb-cx').onclick=closeDlg;$('tb-ok').onclick=function(){var vals=d.head.map(function(n,i){var e=$('tb-f'+i);return e&&!e.disabled?e.value:null});closeDlg();if(r)tbPost(k,{op:'row',row:r.row,values:vals,old:[r.v[0]]});else{var any=vals.some(function(x){return x});if(!any){tbSay(k,'ยังไม่ได้กรอกข้อมูล',true);return}tbPost(k,{op:'add',values:vals})}};var db=$('tb-del');if(db)db.onclick=function(){if(!confirm('ลบรายการนี้ออกจากชีต? (จะล้างข้อมูลแถวนั้น)'))return;closeDlg();tbPost(k,{op:'delete',row:r.row,old:[r.v[0]]})}}
TBS.forEach(function(c){tbShell(c)});
window.addEventListener('hashchange',function(){var h=(location.hash||'').replace('#','');if(tbCfg(h))tbInit(h)});
(function(){var h=(location.hash||'').replace('#','');if(tbCfg(h))tbInit(h)})();
if(location.hash==='#share')shInit();

</script>
</body></html>
<style>#tk-t{display:none!important}</style>
<section class="page" id="p-drive" aria-labelledby="h-drive">
<h2 id="h-drive">Google Drive</h2>
<p class="lead">โฟลเดอร์สำหรับอัปงานที่เสร็จแล้ว กด "อัปโหลดงาน" จะเปิดโฟลเดอร์ใน Google Drive แล้วลากไฟล์ลงไปได้เลย ถ้ารายการไฟล์ด้านล่างไม่ขึ้น ให้ล็อกอิน Google ด้วยบัญชีที่มีสิทธิ์เข้าโฟลเดอร์</p>
<div class="sec"><h3>VDO Contents Marketing</h3><a class="btn pri" href="https://drive.google.com/drive/folders/18xXXgOF8ZsKn9Si50tZcjZcA4IfaggXN" target="_blank" rel="noopener noreferrer">อัปโหลดงาน</a></div>
<iframe src="https://drive.google.com/embeddedfolderview?id=18xXXgOF8ZsKn9Si50tZcjZcA4IfaggXN#grid" title="VDO Contents Marketing" loading="lazy" style="width:100%;height:420px;border:1px solid var(--line);border-radius:10px;background:var(--card)"></iframe>
<div class="sec"><h3>Testimonial - SS DP</h3><a class="btn pri" href="https://drive.google.com/drive/folders/1uPCKUfwn08Cou520FLHpUIq-pVq_wriD" target="_blank" rel="noopener noreferrer">อัปโหลดงาน</a></div>
<iframe src="https://drive.google.com/embeddedfolderview?id=1uPCKUfwn08Cou520FLHpUIq-pVq_wriD#grid" title="Testimonial - SS DP" loading="lazy" style="width:100%;height:420px;border:1px solid var(--line);border-radius:10px;background:var(--card)"></iframe>
</section>
<script>(function(){var sec=document.getElementById('p-drive');document.querySelector('main.wrap').appendChild(sec);
var b=document.createElement('button');b.dataset.p='drive';b.textContent='Google Drive';b.onclick=function(){location.hash='drive';window.scrollTo(0,0)};document.getElementById('nav').appendChild(b);
pages.push('drive');show()})();</script>
<section class="page" id="p-art" aria-labelledby="h-art">
<h2 id="h-art">Artwork</h2>
<p class="lead">โพสต์ที่ต้องทำ Artwork ทั้งหมด เรียงตามวันลง กดแก้ไขเพื่อเปลี่ยนสถานะ ใส่ลิงก์งาน หรือเลื่อนวัน</p>
<div class="tiles" id="aw-t"></div>
<div class="chips" id="aw-m" aria-label="กรองตามเดือน"></div>
<div class="chips" id="aw-f" aria-label="กรองรูปแบบ"></div>
<div class="chips" id="aw-s" aria-label="กรองสถานะ"></div>
<div class="tw"><table><thead><tr><th>วัน</th><th>หัวข้อ</th><th>Funnel</th><th>ทรีตเมนต์</th><th>รูปแบบ</th><th>ช่องทาง</th><th>สถานะ</th><th></th></tr></thead><tbody id="aw-b"></tbody></table></div>
</section>
<script>(function(){var sec=document.getElementById('p-art');document.querySelector('main.wrap').appendChild(sec);
var nav=document.getElementById('nav'),b=document.createElement('button');b.dataset.p='art';b.textContent='Artwork';b.onclick=function(){location.hash='art';window.scrollTo(0,0)};
var tk=nav.querySelector('[data-p="task"]');nav.insertBefore(b,tk||null);
var aM='all',aF='all',aS='all';
function drawArt(){var all=sched().filter(function(r){return r.fm==='a'||r.fm==='p'});
var t=$('aw-t');t.innerHTML='';[['โพสต์ที่มี Artwork',all.length],['ต้องทำ AW',all.filter(function(r){return r.st==='ต้องทำ AW'}).length],['Artwork อย่างเดียว',all.filter(function(r){return r.fm==='a'}).length],['คลิป + Artwork',all.filter(function(r){return r.fm==='p'}).length]].forEach(function(x){var d=document.createElement('div');d.className='tile';d.innerHTML='<div class="n">'+x[1]+'</div><div class="l">'+x[0]+'</div>';t.appendChild(d)});
var ms=[];all.forEach(function(r){var k=mk(r);if(ms.indexOf(k)<0)ms.push(k)});
dd($('aw-m'),[['all','ทุกเดือน']].concat(ms.map(function(k){return [k,mn(k)]})),function(){return aM},function(v){aM=v;drawArt()});
dd($('aw-f'),[['all','รูปแบบทั้งหมด'],['a','Artwork อย่างเดียว'],['p','คลิป + Artwork']],function(){return aF},function(v){aF=v;drawArt()});
var ss=[];all.forEach(function(r){if(r.st&&ss.indexOf(r.st)<0)ss.push(r.st)});
dd($('aw-s'),[['all','ทุกสถานะ']].concat(STS.filter(function(s){return ss.indexOf(s)>=0}).concat(ss.filter(function(s){return STS.indexOf(s)<0})).map(function(s){return [s,s]})),function(){return aS},function(v){aS=v;drawArt()});
var tb=$('aw-b');tb.innerHTML='';var lastM=null,rows=all.filter(function(r){return (aM==='all'||mk(r)===aM)&&(aF==='all'||r.fm===aF)&&(aS==='all'||r.st===aS)});
if(!rows.length)tb.innerHTML='<tr><td colspan="8" class="dt-h">ไม่มีโพสต์ที่ตรงกับตัวกรอง</td></tr>';
rows.forEach(function(r){var m=mk(r);if(m!==lastM){lastM=m;var hr=document.createElement('tr');hr.innerHTML='<td colspan="8" style="font-weight:500;padding-top:14px">'+mn(m)+'</td>';tb.appendChild(hr)}var tr=document.createElement('tr');
tr.innerHTML='<td class="d">'+fw(r.d)+'</td><td>'+esc(r.t)+lkIc(r)+(r.n?'<span class="sub">'+esc(r.n)+'</span>':'')+'</td><td>'+pill(r.f)+'</td><td>'+esc(r.tr)+'</td><td>'+fmt(r.fm)+'</td><td>'+esc(r.ch)+'</td><td class="st'+(r.st==='ต้องทำ AW'?' warn':'')+'">'+esc(r.st)+'</td><td><button class="btn sm">แก้ไข</button></td>';
tr.querySelector('button').onclick=function(){editPost(r.id)};tb.appendChild(tr)})}
var da=drawAll;drawAll=function(){da();drawArt()};drawArt();
pages.push('art');show()})();</script>
<script>(function(){var ids=[['sst','SS Testimonial'],['dpt','DP Testimonial'],['dpp','DP Photo lists']],nav=document.getElementById('nav');
var b=nav.querySelector('[data-p="sst"]');if(!b)return;b.textContent='Testimonial';b.dataset.g='sst dpt dpp';
['dpt','dpp'].forEach(function(p){var x=nav.querySelector('[data-p="'+p+'"]');if(x)x.remove()});
ids.forEach(function(o){var sec=document.getElementById('p-'+o[0]);if(!sec)return;var d=document.createElement('div');d.className='chips';d.setAttribute('aria-label','เลือกหน้า Testimonial');sec.insertBefore(d,sec.firstChild);
dd(d,ids,function(){return o[0]},function(v){location.hash=v;window.scrollTo(0,0)})});show()})();</script>
<script>(function(){var ids=[['shoot','แพลนถ่าย'],['edit','แพลนตัด'],['task','Task Status']],nav=document.getElementById('nav');
var b=nav.querySelector('[data-p="shoot"]');if(!b)return;b.textContent='Video';b.dataset.g='shoot edit task';
['edit','task'].forEach(function(p){var x=nav.querySelector('[data-p="'+p+'"]');if(x)x.remove()});
ids.forEach(function(o){var sec=document.getElementById('p-'+o[0]);if(!sec)return;var d=document.createElement('div');d.className='chips';d.setAttribute('aria-label','เลือกหน้า Video');sec.insertBefore(d,sec.firstChild);
dd(d,ids,function(){return o[0]},function(v){location.hash=v;window.scrollTo(0,0)})});show()})();</script>
<style>#cal .cd{height:auto;min-height:62px}</style>
<script>(function(){var WHO={k:'ไข่มุก',c:'ชิชา'};
function W(){if(!Array.isArray(S.W))S.W=[];return S.W}
var oc=drawCal;drawCal=function(){oc();if(calMode!=='all')return;var by={};W().forEach(function(w){(by[w.d]=by[w.d]||[]).push(w)});
var cal=$('cal');if(!cal)return;var y=0,m=0;Array.prototype.forEach.call(cal.children,function(el){if(el.classList.contains('cm')){var p=el.textContent.trim().split(' ');m=MNAME.indexOf(p[0])+1;y=+p[1];return}
if(!el.classList.contains('cg')||!m)return;var d=0;Array.prototype.forEach.call(el.querySelectorAll('button.cd'),function(b){d++;var k=y+'-'+two(m)+'-'+two(d),ws=by[k];if(!ws)return;
var left=ws.filter(function(w){return !w.x}).length;var s=document.createElement('span');s.className='tg';s.style.color='var(--accent)';s.textContent='+ งาน '+ws.length+(left<ws.length?' (เสร็จ '+(ws.length-left)+')':'');b.appendChild(s)})})};
var os=showAllDay;showAllDay=function(k){os(k);var det=$('det'),ws=W().filter(function(w){return w.d===k});
var g=document.createElement('div');g.className='item';g.innerHTML='<div style="font-weight:500;margin-top:6px">งานที่เพิ่มเอง</div>';
if(!ws.length){var e=document.createElement('div');e.className='dt-h';e.textContent='ยังไม่มี';g.appendChild(e)}
ws.forEach(function(w){var r=document.createElement('div');r.style.cssText='display:flex;gap:8px;align-items:center;margin:4px 0';
r.innerHTML='<input type="checkbox" aria-label="ทำเสร็จแล้ว"'+(w.x?' checked':'')+' style="width:auto"><span class="tag">'+esc(WHO[w.w]||w.w)+'</span><span style="flex:1'+(w.x?';text-decoration:line-through;color:var(--mute)':'')+'">'+esc(w.t)+'</span><button class="btn sm">ลบ</button>';
r.querySelector('input').onchange=function(){w.x=this.checked;changed()};r.querySelector('button').onclick=function(){S.W.splice(S.W.indexOf(w),1);changed()};g.appendChild(r)});
var f=document.createElement('div');f.className='add';f.innerHTML='<select aria-label="ใครทำ" style="width:auto"><option value="k">ไข่มุก</option><option value="c">ชิชา</option></select><input placeholder="เพิ่มงานของวันนี้" aria-label="งาน"><button class="btn pri">เพิ่มงาน</button>';
var add=function(){var t=f.querySelector('input').value.trim();if(!t){f.querySelector('input').focus();return}W().push({d:k,w:f.querySelector('select').value,t:t});changed()};
f.querySelector('button').onclick=add;f.querySelector('input').onkeydown=function(e){if(e.key==='Enter')add()};g.appendChild(f);det.appendChild(g)};
drawCal()})();</script>
<script>(function(){var ids=[['shoot','แพลนถ่าย'],['edit','แพลนตัด'],['task','Task Status']];
ids.forEach(function(o){var sec=document.getElementById('p-'+o[0]);if(!sec)return;var el=sec.querySelector('.chips[aria-label="เลือกหน้า Video"]');if(!el)return;el.style.cssText='';el.setAttribute('role','group');
chips(el,ids,function(){return o[0]},function(v){location.hash=v;window.scrollTo(0,0)});Array.prototype.forEach.call(el.children,function(b){b.style.cssText='font-size:14px;padding:6px 16px'})})})();</script>
<script>(function(){var ids=[['task','Task Status'],['edit','แพลนตัด'],['shoot','แพลนถ่าย']],v=document.querySelector('#nav [data-g="shoot edit task"]');if(v){v.dataset.p='task';v.onclick=function(){location.hash='task';window.scrollTo(0,0)}}
ids.forEach(function(o){var sec=document.getElementById('p-'+o[0]);if(!sec)return;var el=sec.querySelector('.chips[aria-label="เลือกหน้า Video"]');if(!el)return;
chips(el,ids,function(){return o[0]},function(x){location.hash=x;window.scrollTo(0,0)});Array.prototype.forEach.call(el.children,function(b){b.style.cssText='font-size:14px;padding:6px 16px'})})})();</script>
<script>(function(){var c=$('cal'),d=$('det');if(!c||!d)return;c.parentNode.insertBefore(d,c);d.style.margin='0 0 14px';
if(!curDay){var t=new Date();curDay=t.getFullYear()+'-'+two(t.getMonth()+1)+'-'+two(t.getDate());drawCal()}})();</script>
<style>#det .eb{margin-left:6px}#tb tr,#aw-b tr,#tk-b tr{cursor:pointer}</style>
<script>(function(){var WHO={k:'ไข่มุก',c:'ชิชา'};function W(){if(!Array.isArray(S.W))S.W=[];return S.W}
function btn(lab,fn){var b=document.createElement('button');b.className='btn sm eb';b.textContent=lab;b.onclick=fn;return b}
function grp(det,name){var g=document.createElement('div');g.className='item';g.innerHTML='<div style="font-weight:500">'+name+'</div>';var ul=document.createElement('ul');ul.style.cssText='margin:4px 0 0;padding-left:20px';g.appendChild(ul);det.appendChild(g);return ul}
function li(ul,html,lab,fn){var l=document.createElement('li');l.style.margin='4px 0';l.innerHTML=html;if(fn)l.appendChild(btn(lab,fn));ul.appendChild(l)}
showAllDay=function(k){var det=$('det');det.innerHTML='<div class="dd">'+fw(k)+'</div>';
var ss=S.S.filter(function(x){return x.d===k}),es=(edMap()[k]||[]).slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)}),ob=S.O.filter(function(o){return o.d===k}),ps=sched().filter(function(r){return r.d===k});
var m=grp(det,'ไข่มุก');
ss.forEach(function(x){li(m,'ถ่ายครั้งที่ '+esc(String(x.c).replace('T',''))+' · '+esc(x.br)+' ('+esc(x.bc||'-')+') '+S.P.filter(function(r){return r.sh===x.c}).length+' คลิป'+(x.who?'<div class="dt-h">'+esc(x.who)+'</div>':''),'แก้ไขวันถ่าย',function(){editShoot(x.c)})});
es.forEach(function(r){li(m,'ตัด #'+esc(r.code)+' '+esc(r.t)+' <span class="tag">'+esc(r.st)+'</span>','แก้ไขคลิป',function(){editPost(r.id)})});
ob.forEach(function(o){li(m,esc(o.l),'ลบวันหยุด',function(){S.O.splice(S.O.indexOf(o),1);changed()})});
if(!m.children.length)li(m,'<span class="dt-h">ไม่มีงานในแพลน</span>');
var c=grp(det,'ชิชา');
ss.forEach(function(x){if(/ชิชา/.test(x.who||''))li(c,'เข้ากองถ่าย · '+esc(x.br),'แก้ไข',function(){editShoot(x.c)})});
ps.forEach(function(r){li(c,'ลงโพสต์: '+esc(r.t)+' <span class="tag">'+esc(r.ch)+'</span> <span class="tag">'+esc(r.st)+'</span>','แก้ไขโพสต์',function(){editPost(r.id)})});
if(!c.children.length)li(c,'<span class="dt-h">ไม่มีงานในแพลน</span>');
var ws=W().filter(function(w){return w.d===k});var g=document.createElement('div');g.className='item';g.innerHTML='<div style="font-weight:500">งานที่เพิ่มเอง</div>';
if(!ws.length){var e=document.createElement('div');e.className='dt-h';e.textContent='ยังไม่มี';g.appendChild(e)}
ws.forEach(function(w){var r=document.createElement('div');r.style.cssText='display:flex;gap:8px;align-items:center;margin:4px 0';
r.innerHTML='<input type="checkbox" aria-label="ทำเสร็จแล้ว" style="width:auto"><select aria-label="ใครทำ" style="width:auto"><option value="k">ไข่มุก</option><option value="c">ชิชา</option></select><input aria-label="งาน" style="flex:1'+(w.x?';text-decoration:line-through;color:var(--mute)':'')+'"><button class="btn sm">ลบ</button>';
var q=r.querySelectorAll('input');q[0].checked=!!w.x;q[1].value=w.t;r.querySelector('select').value=w.w;
q[0].onchange=function(){w.x=this.checked;changed()};r.querySelector('select').onchange=function(){w.w=this.value;changed()};
q[1].onchange=function(){var v=this.value.trim();if(v){w.t=v;changed()}};r.querySelector('button').onclick=function(){S.W.splice(S.W.indexOf(w),1);changed()};g.appendChild(r)});
var f=document.createElement('div');f.className='add';f.innerHTML='<select aria-label="ใครทำ" style="width:auto"><option value="k">ไข่มุก</option><option value="c">ชิชา</option></select><input placeholder="เพิ่มงานของวันนี้" aria-label="งาน"><button class="btn pri">เพิ่มงาน</button>';
var add=function(){var t=f.querySelector('input').value.trim();if(!t){f.querySelector('input').focus();return}W().push({d:k,w:f.querySelector('select').value,t:t});changed()};
f.querySelector('button').onclick=add;f.querySelector('input').onkeydown=function(e){if(e.key==='Enter')add()};g.appendChild(f);det.appendChild(g);
var a=document.createElement('div');a.style.cssText='display:flex;gap:6px;flex-wrap:wrap;margin-top:10px';a.appendChild(btn('+ โพสต์วันนี้',function(){editPost(null,k)}));a.appendChild(btn('+ วันถ่ายวันนี้',function(){editShoot(null,k)}));
var obC=ob.filter(function(o){return /ชิชา/.test(o.l||'')});if(obC.length===ob.length)a.appendChild(btn('+ ไข่มุกหยุดวันนี้',function(){S.O.push({d:k,l:'ไข่มุกไม่ว่าง'});changed()}));if(!obC.length)a.appendChild(btn('+ ชิชาหยุดวันนี้',function(){S.O.push({d:k,l:'ชิชาไม่ว่าง'});changed()}));det.appendChild(a)};
document.addEventListener('click',function(e){var tr=e.target.closest&&e.target.closest('#tb tr,#aw-b tr,#tk-b tr');if(!tr||e.target.closest('button,a,input,select,textarea,label'))return;var b=tr.querySelector('button.btn');if(b)b.click()});
if(curDay&&calMode==='all')showDay(curDay)})();</script>
<script>(function(){var el=$('cmode');if(!el)return;el.style.cssText='';el.setAttribute('role','group');chips(el,[['all','ปฏิทินงานภาพรวม'],['shoot','ปฏิทินถ่าย'],['edit','ปฏิทินตัด'],['post','ปฏิทินโพสต์']],function(){return calMode},function(v){calMode=v;drawCal()});Array.prototype.forEach.call(el.children,function(b){b.style.cssText='font-size:14px;padding:6px 16px'})})();</script>
<script>(function(){var t=new Date(),cY=t.getFullYear(),cM=t.getMonth();window.calMS=function(){return [[MNAME[cM]+' '+cY,cY,cM,new Date(cY,cM,1).getDay()]]};var c=$('cmode');if(!c)return;
var y=document.createElement('div'),m=document.createElement('div');y.setAttribute('aria-label','ปี');m.setAttribute('aria-label','เดือน');c.parentNode.insertBefore(y,c);c.parentNode.insertBefore(m,c);
var ys={};ys[cY]=1;ys[cY+1]=1;S.P.concat(S.S).forEach(function(r){if(r&&/^\d{4}/.test(r.d||''))ys[r.d.slice(0,4)]=1});
dd(y,Object.keys(ys).sort().map(function(k){return [k,k]}),function(){return String(cY)},function(v){cY=+v;drawCal()});
dd(m,MNAME.map(function(n,i){return [String(i),n]}),function(){return String(cM)},function(v){cM=+v;drawCal()});drawCal()})();</script>
<script>(function(){function msg(t,l){return 'รบกวนตรวจงานให้ด้วยค่ะ\n'+String(t||'').replace(/\s+/g,' ').trim()+'\n'+l}
function share(m){return 'https://line.me/R/share?text='+encodeURIComponent(m)}
window.lineAsk=function(t,l){var m=msg(t,l);openDlg('<h3>ส่งงานเข้า LINE กลุ่ม DP x DVT</h3><pre style="white-space:pre-wrap;background:var(--soft);padding:10px;border-radius:10px;margin:8px 0">'+esc(m)+'</pre><p class="dt-h" style="margin:0 0 8px">กดส่งเข้า LINE แล้วเลือกกลุ่ม DP x DVT จากนั้นกดส่ง</p><div class="acts"><a class="btn pri" id="ln-go" target="_blank" rel="noopener noreferrer" href="'+esc(share(m))+'">ส่งเข้า LINE</a><button class="btn" id="ln-cp">คัดลอกข้อความ</button><button class="btn" id="ln-x">ไม่ส่ง</button></div>');
$('ln-go').addEventListener('click',function(){setTimeout(closeDlg,300)});$('ln-x').onclick=closeDlg;
$('ln-cp').onclick=function(){var b=this;(navigator.clipboard?navigator.clipboard.writeText(m):Promise.reject()).then(function(){b.textContent='คัดลอกแล้ว'},function(){b.textContent='คัดลอกไม่ได้'})}};
var oP=tkPatch;tkPatch=function(r,f){var t=f.t||r.t;oP(r,f);if(f.l&&tkUrl(f.l))lineAsk(t,f.l)};
var oS=tkSend;tkSend=function(b,ok){oS(b,ok);if(b&&b.op==='add'&&b.f&&tkUrl(b.f.l)&&$('dlg').innerHTML==='')lineAsk(b.f.t,b.f.l)};
var oD=drawTask;drawTask=function(){oD();Array.prototype.forEach.call(document.querySelectorAll('#tk-b tr'),function(tr){var a=tr.querySelector('.c-l a'),td=tr.children[1];if(!a||!td||tr.querySelector('.ln-s'))return;var t=td.firstChild&&td.firstChild.nodeType===3?td.firstChild.nodeValue:td.textContent;
var s=document.createElement('a');s.className='ln-s';s.href='#';s.textContent='ส่ง LINE';s.style.cssText='display:block;margin-top:4px;color:#06c755;font-weight:500';s.onclick=function(e){e.preventDefault();lineAsk(t,a.getAttribute('href'))};a.parentNode.appendChild(s)})};
if(location.hash==='#task'&&TK.length)drawTask()})();</script>
<style>.cpb{margin-left:8px;font-size:12px;padding:2px 10px;white-space:nowrap}.cpw{flex:0 0 auto}#shs pre{white-space:pre-wrap;font:inherit;margin:8px 0 0;line-height:1.7}</style>
<script>(function(){function copy(t,b){var done=function(){var o=b.textContent;b.textContent='คัดลอกแล้ว';setTimeout(function(){b.textContent=o},1500)};
if(navigator.clipboard&&window.isSecureContext){navigator.clipboard.writeText(t).then(done,function(){fb()})}else fb();
function fb(){var a=document.createElement('textarea');a.value=t;a.style.cssText='position:fixed;opacity:0';document.body.appendChild(a);a.select();try{document.execCommand('copy');done()}catch(e){}a.remove()}}
function cbtn(fn){var b=document.createElement('button');b.className='btn sm cpb';b.type='button';b.textContent='คัดลอก';b.onclick=function(e){e.stopPropagation();copy(fn(),b)};return b}
function cardText(c){var h=c.querySelector('header');var L=[Array.prototype.map.call(h.querySelectorAll('span:not(.cpw)'),function(s){return s.textContent.trim()}).filter(Boolean).join(' · ')];
var m=c.querySelector(':scope > .meta');if(m&&m.textContent.trim())L.push(m.textContent.trim());
c.querySelectorAll('ol li').forEach(function(li){var b=li.querySelector('b'),s=li.querySelector('span');if(!b||!s)return;var x=s.cloneNode(true);var sm=x.querySelector('small');var sub=sm?sm.textContent.trim():'';if(sm)sm.remove();L.push(b.textContent.trim()+' '+x.textContent.replace(/\s+/g,' ').trim()+(sub?' ('+sub+')':''))});return L.join('\n')}
function deco(id){var g=$(id);if(!g)return;g.querySelectorAll('.sc').forEach(function(c){var h=c.querySelector('header');if(!h||h.querySelector('.cpb'))return;var w=document.createElement('span');w.className='cpw';w.appendChild(cbtn(function(){return cardText(c)}));h.appendChild(w)})}
var oS=drawShoot;drawShoot=function(){oS();deco('sg')};var oE=drawEdit;drawEdit=function(){oE();deco('ep')};
function be(d){var p=d.split('-');return p[2]+'/'+p[1]+'/'+two((+p[0]+543)%100)}
var oC=drawCal;drawCal=function(){oC();var x=$('shs');if(x)x.remove();if(calMode!=='shoot')return;var cm=document.querySelector('#cal .cm');if(!cm)return;var mt=cm.textContent.trim().split(' '),mi=MNAME.indexOf(mt[0]),yy=+mt[1];if(mi<0)return;var key=yy+'-'+two(mi+1);
var ss=S.S.filter(function(s){return (s.d||'').slice(0,7)===key}).sort(function(a,b){return a.d<b.d?-1:1});
var txt=ss.map(function(s){var pre=(s.c==='SS'||/งาน SS/.test(s.who||''))?'SS':'DP';return be(s.d)+' - '+pre+' ('+(s.bc||'-')+')'+(s.who?' '+String(s.who).replace(/\s+/g,' ').trim():'')}).join('\n');
var box=document.createElement('div');box.id='shs';box.className='item';box.style.cssText='margin-top:14px';box.innerHTML='<div style="display:flex;align-items:center;justify-content:space-between;gap:8px"><b>สรุปวันถ่าย '+esc(cm.textContent)+' ('+ss.length+' วัน)</b></div><pre>'+(ss.length?esc(txt):'<span class="dt-h">เดือนนี้ยังไม่มีวันถ่าย</span>')+'</pre>';
if(ss.length)box.firstChild.appendChild(cbtn(function(){return txt}));$('cal').parentNode.insertBefore(box,$('cal').nextSibling)};
drawShoot();drawEdit();drawCal()})();</script>
<script>(function(){function ld(u){return new Promise(function(ok,no){var s=document.createElement('script');s.src=u;s.onload=ok;s.onerror=no;document.head.appendChild(s)})}
var LIB=['https://cdn.jsdelivr.net/npm/html2canvas@1.4.1/dist/html2canvas.min.js','https://cdn.jsdelivr.net/npm/jspdf@2.5.2/dist/jspdf.umd.min.js'];
var LV='--bg:#f3f8fc;--card:#ffffff;--ink:#1a3b54;--mute:#5a6d7d;--line:#d6e6f2;--accent:#2f7fcb;--onacc:#ffffff;--soft:#e8f3fb;--warn:#fff3c4;--off:#e9edf0;--bad:#b3402a;color-scheme:light;';
function blk(html,css,pb){var d=document.createElement('div');if(pb)d.dataset.pb='1';d.style.cssText=LV+'width:1000px;padding:14px 28px;background:#fff;color:#1a3b54;font-family:var(--font);'+(css||'');if(typeof html==='string')d.innerHTML=html;else d.appendChild(html);return d}
function mkPdf(b){var cm=document.querySelector('#cal .cm'),cg=document.querySelector('#cal .cg'),pre=document.querySelector('#shs pre');if(!cm||!cg)return;var o=b.textContent;b.disabled=true;b.textContent='กำลังทำ PDF...';
var mt=cm.textContent.trim(),pa=mt.split(' '),key=pa[1]+'-'+two(MNAME.indexOf(pa[0])+1);
var host=document.createElement('div');host.style.cssText='position:fixed;left:-10000px;top:0';document.body.appendChild(host);var B=[];
var a=blk('<div style="font-size:26px;font-weight:600">รายงานแพลนถ่าย '+esc(mt)+'</div><div style="font-size:13px;color:#5a6d7d;margin:2px 0 14px">แพลนคอนเทนต์ MKT DP · Dental Planet</div><div style="font-size:19px;font-weight:600;margin-bottom:8px">1. ตารางถ่าย</div><div style="font-size:12px;color:#5a6d7d;margin-bottom:8px">เหลือง = วันถ่าย (รหัสสาขา · จำนวนคลิป) · เทา = ไข่มุกหยุด</div>','padding-top:28px');
var g=cg.cloneNode(true);g.querySelectorAll('.cd').forEach(function(c){c.style.outline='none';c.style.boxShadow='none';c.style.borderColor='#d6e6f2'});a.appendChild(g);B.push(a);
if(pre)B.push(blk('<div style="font-size:16px;font-weight:600;margin-bottom:4px">สรุปวันถ่าย</div><div style="white-space:pre-wrap;font-size:14px;line-height:1.8">'+esc(pre.textContent)+'</div>'));
var ss=S.S.filter(function(s){return (s.d||'').slice(0,7)===key}).sort(function(x,y){return x.d<y.d?-1:1});
B.push(blk('<div style="font-size:19px;font-weight:600;margin-top:10px">2. แพลนถ่ายรายเดือน ('+ss.length+' วันถ่าย · '+S.P.filter(function(r){return ss.some(function(s){return s.c===r.sh})}).length+' คลิป)</div>','',1));
ss.forEach(function(s){var cl=S.P.filter(function(r){return r.sh===s.c}).sort(function(x,y){return (+x.code||0)-(+y.code||0)});var eds={};cl.forEach(function(r){if(r.ed)eds[r.ed]=1});
B.push(blk('<div style="border:1px solid #d6e6f2;border-radius:12px;padding:12px 16px"><div style="display:flex;justify-content:space-between;gap:12px"><b style="font-size:16px">ถ่าย '+fw(s.d)+'</b><span style="color:#5a6d7d">'+esc(s.br||'')+' ('+esc(s.bc||'-')+')</span></div>'+(s.who?'<div style="color:#5a6d7d;font-size:13px;margin:2px 0 6px">'+esc(s.who)+'</div>':'')+
'<table style="width:100%;border-collapse:collapse;font-size:14px">'+(cl.map(function(r){return '<tr><td style="width:44px;color:#2f7fcb;font-weight:600;padding:3px 0;vertical-align:top">'+esc(r.code)+'</td><td style="padding:3px 0">VDO DP ('+esc(s.bc||'')+') x '+esc(r.t)+'</td><td style="width:170px;color:#5a6d7d;font-size:12px;text-align:right;padding:3px 0;vertical-align:top">'+(r.ed?'ตัด '+fd(r.ed)+' · ':'')+(r.d?'ลง '+fd(r.d):'ยังไม่จัดวัน')+'</td></tr>'}).join('')||'<tr><td style="color:#5a6d7d">ยังไม่มีคลิป</td></tr>')+'</table>'+
'<div style="font-size:12px;color:#5a6d7d;margin-top:6px;border-top:1px dashed #d6e6f2;padding-top:6px">'+cl.length+' คลิป · ตัด '+(Object.keys(eds).sort().map(fd).join(', ')||'ยังไม่กำหนด')+(s.n?' · '+esc(s.n):'')+'</div></div>','padding-top:6px;padding-bottom:6px'))});
B.forEach(function(x){host.appendChild(x)});
(window.jspdf?Promise.resolve():ld(LIB[0]).then(function(){return ld(LIB[1])})).then(function(){return B.reduce(function(p,x){return p.then(function(a){return html2canvas(x,{scale:2,backgroundColor:'#ffffff'}).then(function(c){a.push([c,x.dataset.pb==='1']);return a})})},Promise.resolve([]))}).then(function(cs){
var J=window.jspdf.jsPDF,doc=new J({orientation:'p',unit:'mm',format:'a4'});var pw=210,ph=297,m=8,iw=pw-2*m,y=m,first=true;
cs.forEach(function(it){var cv=it[0],ih=cv.height*iw/cv.width;if(!first&&(it[1]||y+ih>ph-m)){doc.addPage();y=m}
if(ih>ph-2*m){var sl=Math.floor(cv.width*(ph-2*m)/iw);for(var yy=0;yy<cv.height;yy+=sl){var c2=document.createElement('canvas');c2.width=cv.width;c2.height=Math.min(sl,cv.height-yy);c2.getContext('2d').drawImage(cv,0,-yy);if(yy){doc.addPage();y=m}var h2=c2.height*iw/cv.width;doc.addImage(c2.toDataURL('image/jpeg',.92),'JPEG',m,y,iw,h2);y+=h2}}else{doc.addImage(cv.toDataURL('image/jpeg',.92),'JPEG',m,y,iw,ih);y+=ih}first=false});
doc.save('รายงานแพลนถ่าย '+mt+'.pdf')}).catch(function(){alert('ทำ PDF ไม่สำเร็จ ลองใหม่อีกครั้ง')}).then(function(){host.remove();b.disabled=false;b.textContent=o})}
var oC=drawCal;drawCal=function(){oC();var s=$('shs');if(!s)return;var b=document.createElement('button');b.className='btn sm cpb';b.type='button';b.textContent='PDF รายงาน';b.onclick=function(){mkPdf(b)};var hd=s.firstChild;var cp=hd.querySelector('.cpb');var wr=document.createElement('span');wr.style.cssText='display:flex;gap:6px';if(cp)wr.appendChild(cp);wr.appendChild(b);hd.appendChild(wr)};
drawCal()})();</script>
<script>(function(){var AUTO=false,skip=false;fetch('/api/line-status',{cache:'no-store'}).then(function(r){return r.ok?r.json():{}}).then(function(j){AUTO=!!(j&&j.auto)}).catch(function(){});
var oA=window.lineAsk;window.lineAsk=function(t,l){if(skip){tkSay('บันทึกแล้ว และส่งเข้า LINE กลุ่มอัตโนมัติ');return}return oA(t,l)};
var oP=tkPatch;tkPatch=function(r,f){skip=AUTO;try{oP(r,f)}finally{skip=false}};
var oS=tkSend;tkSend=function(b,ok){var pv=skip;if(b&&b.op==='add')skip=AUTO;try{return oS(b,ok)}finally{skip=pv}}})();</script>
<script>(function(){/* แพลนตัด: ติ๊ก ✓ ท้ายคลิปที่อัปลิงก์งานในหน้า Task Status แล้ว (จับคู่จากเลขคลิป = No. ในชีต) */
var st=document.createElement('style');st.textContent='.sc li .edk{margin-left:auto;flex:none;align-self:flex-start;width:22px;height:22px;border-radius:50%;background:#2f6b4f;color:#fff;display:inline-flex;align-items:center;justify-content:center;font-size:13px;font-weight:700;text-decoration:none}.sc li.eddone>span{opacity:.6}';document.head.appendChild(st);
function mark(){var gs=[document.getElementById('ep'),document.getElementById('sg')].filter(Boolean);if(!gs.length)return;var by={};(TK||[]).forEach(function(t){if(/^https?:/i.test(String(t.l||'').trim()))by[String(t.n)]=t});
var pc={};(S.P||[]).forEach(function(p){if(p.code)pc[String(p.code)]=String(p.tk||p.code)});
gs.forEach(function(g){g.querySelectorAll('.sc ol li').forEach(function(li){var b=li.querySelector('b');if(!b)return;var o=li.querySelector('.edk');if(o)o.remove();li.classList.remove('eddone');var c=b.textContent.trim(),t=c&&by[pc[c]||c];if(!t)return;
var k=document.createElement('a');k.className='edk';k.textContent='✓';k.href=String(t.l).trim().split(/[\s,]+/)[0];k.target='_blank';k.rel='noopener noreferrer';k.title='ตัดแล้ว · '+(TK_TH[t.s]||t.s||'');li.classList.add('eddone');li.appendChild(k)})})}
var last=0;function pull(){if(Date.now()-last<20000){mark();return}last=Date.now();fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(j&&j.rows){TK=j.rows;mark()}}).catch(function(){})}
var oE=drawEdit;drawEdit=function(){oE();mark();pull()};var oS=drawShoot;drawShoot=function(){var r=oS.apply(this,arguments);mark();pull();return r};
var oT=drawTask;drawTask=function(){var r=oT.apply(this,arguments);mark();return r};
window.addEventListener('hashchange',function(){if(/^#(edit|shoot)$/.test(location.hash)){last=0;pull()}});
document.addEventListener('visibilitychange',function(){if(!document.hidden&&/^#(edit|shoot)$/.test(location.hash)){last=0;pull()}});
pull()})();</script>
<script>(function(){/* แพลนตัด: ตัวเลือกปี/เดือน */
var F={y:0,m:0};
function bar(){var ep=document.getElementById('ep');if(!ep)return null;var b=document.getElementById('ed-f');if(!b){b=document.createElement('div');b.id='ed-f';b.style.cssText='display:flex;gap:10px;flex-wrap:wrap;align-items:flex-end;margin:0 0 12px';ep.parentNode.insertBefore(b,ep)}return b}
function apply(){var ep=document.getElementById('ep');if(!ep)return;var ks=Object.keys(edMap()).sort(),cy=new Date().getFullYear(),ys=[];ks.forEach(function(k){var y=+k.slice(0,4);if(ys.indexOf(y)<0)ys.push(y)});[2026,2027,cy,cy+1].forEach(function(y){if(ys.indexOf(y)<0)ys.push(y)});ys.sort();
var b=bar();if(!b)return;
b.innerHTML='<label style="display:flex;flex-direction:column;gap:4px;font-size:13px;color:var(--mute)">ปี<select id="ed-y">'+'<option value="0">ทุกปี</option>'+ys.map(function(y){return '<option value="'+y+'"'+(y===F.y?' selected':'')+'>'+y+'</option>'}).join('')+'</select></label>'+
'<label style="display:flex;flex-direction:column;gap:4px;font-size:13px;color:var(--mute)">เดือน<select id="ed-m"><option value="0">ทุกเดือน</option>'+MNAME.map(function(n,i){return '<option value="'+(i+1)+'"'+(i+1===F.m?' selected':'')+'>'+n+'</option>'}).join('')+'</select></label>';
document.getElementById('ed-y').onchange=function(){F.y=+this.value;apply()};document.getElementById('ed-m').onchange=function(){F.m=+this.value;apply()};
var cards=ep.querySelectorAll(':scope > .sc'),shown=0;cards.forEach(function(c,i){var k=ks[i]||'';var ok=(!F.y||+k.slice(0,4)===F.y)&&(!F.m||+k.slice(5,7)===F.m);c.style.display=ok?'':'none';if(ok)shown++});
var e=document.getElementById('ed-none');if(!shown&&ks.length){if(!e){e=document.createElement('div');e.id='ed-none';e.className='note';ep.appendChild(e)}e.textContent='ไม่มีคลิปที่ต้องตัดในช่วงที่เลือก';e.style.display=''}else if(e)e.style.display='none'}
var oE=drawEdit;drawEdit=function(){oE();apply()};apply()})();</script>
<script>(function(){/* แพลนถ่าย: พิมพ์ชื่อคลิปที่ถ่ายได้ บรรทัดละคลิป แล้วระบบสร้างคลิป รันเลขต่อจาก No. ล่าสุดในชีต และจัดวันตัด (ไข่มุกวันละไม่เกิน 3 คลิป) */
var MAXD=3;
function ymd(d){return d.getFullYear()+'-'+('0'+(d.getMonth()+1)).slice(-2)+'-'+('0'+d.getDate()).slice(-2)}
function addD(s,n){var d=pd(s);d.setDate(d.getDate()+n);return ymd(d)}
function today(){return ymd(new Date())}
function clean(l){return String(l||'').replace(/^\s*(?:[-•*]|\d+[.)])\s*/,'').replace(/^\s*(?:#?\d+\s+)?VDO\s+(?:DP|SS)\s*(?:\([^)]*\))?\s*x\s*/i,'').replace(/\s+/g,' ').trim()}
function norm(t){return clean(t).toLowerCase()}
function lines(v){return String(v||'').split(/\n/).map(clean).filter(Boolean)}
function blocked(k,ex){if(pd(k).getDay()===0)return 'อาทิตย์';var o=S.O.filter(function(x){return x.d===k&&!/ชิชา/.test(x.l||'')})[0];if(o)return o.l||'หยุด';var sh=S.S.filter(function(x){return x.d===k&&x!==ex})[0];if(sh)return 'วันถ่าย';return ''}
/* จัดวันตัดให้ n คลิป เริ่มจากวัน start: ข้ามวันอาทิตย์ วันหยุดไข่มุก วันถ่าย และวันที่คิวเต็ม 3 คลิป */
function plan(n,start,shootD){var load={};S.P.forEach(function(r){if(r.ed)load[r.ed]=(load[r.ed]||0)+1});var out=[],k=start,g=0;
while(out.length<n&&g++<400){if(k!==shootD&&!blocked(k)&&(load[k]||0)<MAXD){load[k]=(load[k]||0)+1;out.push(k)}else k=addD(k,1)}return out}
function maxCode(rows){var m=0;(rows||[]).forEach(function(t){var v=+String(t.n||'').trim();if(v>m)m=v});S.P.forEach(function(r){if(/^\d+$/.test(String(r.code||''))&&+r.code>m)m=+r.code});return m}
var oEdit=editShoot;
editShoot=function(c,day){oEdit(c,day);var ok=$('s-ok'),sd=$('s-d');if(!ok||!sd)return;
var cl=$('s-cl'),box=document.createElement('div');box.className='w';
box.innerHTML='<label for="s-got" style="font-weight:600;color:var(--ink)">คลิปที่ถ่ายได้จริง (บรรทัดละคลิป · กดบันทึกแล้วระบบสร้างคลิป ให้เลข และลงแพลนตัดให้เอง)</label><textarea id="s-got" rows="5" placeholder="เช่น&#10;รากฟันเทียมเจ็บไหม&#10;ทำรากฟันเทียมกี่วันเสร็จ&#10;รีวิวคนไข้รากฟันเทียม"></textarea>'+
'<div style="display:flex;gap:10px;flex-wrap:wrap;align-items:flex-end;margin-top:6px"><label style="display:flex;flex-direction:column;gap:4px;font-size:13px;color:var(--mute)">เริ่มตัดวันที่<input type="date" id="s-es"></label><span id="s-gp" class="dt-h" style="flex:1;min-width:200px;white-space:pre-line"></span></div>';
var anchor=cl?cl.closest('.w'):null;if(anchor)anchor.parentNode.insertBefore(box,anchor);else $('s-n').closest('.w').parentNode.appendChild(box);
/* รายการติ๊กเลือกไอเดียเดิมไม่ใช้แล้ว: ซ่อนทั้งส่วน (คลิปที่ผูกกับรอบถ่ายอยู่แล้วไม่ถูกแตะ) */
if(anchor&&cl)anchor.remove();
var s=c?S.S.filter(function(x){return x.c===c})[0]:null;
var es=$('s-es'),got=$('s-got'),gp=$('s-gp'),touched=false,rows=null,err='';
function defStart(){var d=sd.value;var t=today();var a=d?addD(d,1):t;return a<t?t:a}
es.value=defStart();es.onchange=function(){touched=true;prev()};sd.addEventListener('change',function(){if(!touched)es.value=defStart();prev()});
function prev(){var L=lines(got.value);if(!L.length){gp.textContent='';return}var bc=$('s-bc').value.trim().toUpperCase()||'-';
var ds=plan(L.length,es.value||defStart(),sd.value);var m=rows?maxCode(rows):null;
gp.textContent=(err?err+'\n':'')+L.map(function(t,i){return (m!=null?'#'+(m+1+i)+' ':'')+'VDO DP ('+bc+') x  '+t+' → ตัด '+(ds[i]?fw(ds[i]):'?')}).join('\n')}
got.oninput=prev;$('s-bc').addEventListener('input',prev);
fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(j&&j.rows){rows=j.rows;TK=j.rows}else err='ดึงเลขล่าสุดจากชีตไม่ได้';prev()}).catch(function(){err='ดึงเลขล่าสุดจากชีตไม่ได้';prev()});
var oOk=ok.onclick,busy=false;
ok.onclick=function(){var L=lines(got.value);if(!L.length)return oOk.apply(this,arguments);if(busy)return;if(!sd.value){sd.focus();return}
busy=true;ok.disabled=true;ok.textContent='กำลังสร้างคลิป…';
var self=this,args=arguments;
fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(!j||!j.rows)throw 0;TK=j.rows;
var code=c||('T'+(S.S.reduce(function(m,x){return Math.max(m,+String(x.c).replace('T','')||0)},0)+1));
/* คลิปที่อยู่ในรอบนี้แล้วและมีเลขแล้ว ไม่สร้างซ้ำ */
var mine=S.P.filter(function(r){return r.sh===code}),have={},plannedBy={};mine.forEach(function(r){if(r.code)have[norm(r.t)]=1;else plannedBy[norm(r.t)]=r});
var todo=L.filter(function(t,i){return !have[norm(t)]&&L.map(norm).indexOf(norm(t))===i});
var ds=plan(todo.length,es.value||defStart(),sd.value),n=maxCode(j.rows),made=[];
todo.forEach(function(t,i){var r=plannedBy[norm(t)];if(!r){r={id:'n'+Date.now().toString(36)+'g'+i,d:'',t:t,f:'A',tr:'',ty:'',ch:'TikTok + FB',fm:'v',src:'new',n:''};S.P.push(r)}
n++;r.t=t;r.code=String(n);r.sh=code;r.ed=ds[i]||'';r.st='ยังไม่ตัด';made.push(r)});
/* ติ๊กคลิปเดิมที่เพิ่งได้เลข ให้ยังอยู่ในรอบนี้ตอนบันทึก */
Array.prototype.forEach.call(document.querySelectorAll('.sck'),function(x){if(made.some(function(r){return r.id===x.value}))x.checked=true});
oOk.apply(self,args);
if(made.length)setTimeout(function(){setSv('สร้าง '+made.length+' คลิปแล้ว #'+made[0].code+(made.length>1?'–'+made[made.length-1].code:'')+' · ลงแพลนตัดแล้ว')},2500);
}).catch(function(){busy=false;ok.disabled=false;ok.textContent='บันทึก';gp.textContent='ดึงเลขล่าสุดจากชีตไม่ได้ ยังไม่ได้สร้างคลิป ลองกดบันทึกอีกครั้ง'})}};
})();</script>
<script>(function(){/* รีวิว 11 ธ.ค.: ยืนยันก่อนบันทึก · เตือนวันชน · ข้อมูลแก้ที่เดียว · ฟอร์มวันถ่าย · สถานะไทย */
var TODAY=(function(){var n=new Date();return n.getFullYear()+'-'+two(n.getMonth()+1)+'-'+two(n.getDate())})();
var TKA=null,tkAt=0;
var PS_TH={'Posted':'โพสต์แล้ว','In Queue':'ยังไม่โพสต์'};function psLab(v){return PS_TH[v]||v}
var ST_OF={'In Queue':'ยังไม่ตัด','Editing':'กำลังตัด','For Review':'รอตรวจ','Approved':'ผ่านแล้ว'};
['รอตรวจ','ผ่านแล้ว'].forEach(function(x){if(STS.indexOf(x)<0)STS.splice(STS.indexOf('พร้อมโพสต์'),0,x)});
var BR=[['RS','รังสิต'],['WG','เวสต์เกต'],['RM','รามอินทรา'],['PH','พหลโยธิน']];
function brOk(s){var bc=String(s.bc||'').toUpperCase(),br=String(s.br||'');if(!bc||!br)return true;var a=BR.filter(function(x){return x[0]===bc})[0],b=BR.filter(function(x){return br.indexOf(x[1])>=0})[0];return !a||!b||a===b}
function taskOf(r){if(!TKA||!r)return null;var c=String(r.tk||r.code||'').trim();if(!/^\d+$/.test(c))return null;for(var i=0;i<TKA.length;i++)if(String(TKA[i].n).trim()===c)return TKA[i];return null}
function tByN(n){if(!TKA)return null;for(var i=0;i<TKA.length;i++)if(String(TKA[i].n).trim()===String(n))return TKA[i];return null}
function stOfTask(t){return t.p==='Posted'?'โพสต์แล้ว':(ST_OF[t.s]||'')}
function maxNo(){var m=0;(TKA||[]).forEach(function(t){var v=+String(t.n||'').trim();if(v>m)m=v});S.P.forEach(function(r){if(/^\d+$/.test(String(r.code||''))&&+r.code>m)m=+r.code});return m}
function url1(l){var u=String(l||'').trim().split(/[\s,]+/)[0];return /^https?:\/\//i.test(u)?u:''}

/* ---------- ข้อ 3: สถานะและลิงก์ของคลิปที่มีงานในชีต ดึงจาก Task Status (แก้ที่ Task Status ที่เดียว) ---------- */
function syncSt(){if(!TKA)return 0;var n=0;S.P.forEach(function(r){var t=taskOf(r);if(!t)return;var v=stOfTask(t);if(v&&r.st!==v&&!(r.st==='ต้องทำ AW'&&v==='ผ่านแล้ว')){r.st=v;n++}var u=url1(t.l);if(u&&r.lk!==u){r.lk=u;n++}});return n}
var oAll=drawAll;drawAll=function(){syncSt();return oAll.apply(this,arguments)};
function loadTK(force){if(!force&&Date.now()-tkAt<20000)return;tkAt=Date.now();fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(!j||!j.rows)return;TKA=j.rows;labels();drawAll()}).catch(function(){})}
document.addEventListener('visibilitychange',function(){if(!document.hidden)loadTK()});

/* ---------- ข้อ 5: เลขคลิปล่าสุดจากชีต แทนคำว่า ต่อจาก 181 ---------- */
var LEAD=(document.querySelector('#p-shoot .lead')||{}).textContent||'';
function labels(){var m=maxNo();var l=document.querySelector('#p-shoot .lead');if(l&&LEAD)l.textContent=LEAD.replace(/เลขคลิปต่อจาก \d+/,'เลขคลิปรันต่อจากเลขล่าสุดในชีต'+(m?' (ตอนนี้ #'+m+')':''))}
labels();

/* ---------- ข้อ 1: กล่องยืนยันก่อนบันทึก ---------- */
var askCancel=null;var oCD=closeDlg;closeDlg=function(){var f=askCancel;askCancel=null;oCD();if(f)f()};
function askOk(title,body,okLab,onOk,onCancel){openDlg('<h3>'+title+'</h3><div class="note" style="white-space:pre-line">'+body+'</div><div class="acts"><button class="btn pri" id="ask-ok">'+okLab+'</button><button class="btn" id="ask-x">ยกเลิก</button></div>');askCancel=onCancel||null;
$('ask-x').onclick=closeDlg;$('ask-ok').onclick=function(){askCancel=null;closeDlg();onOk()};$('ask-ok').focus()}
var COLN={c:'คนถ่าย (Cam Op)',e:'คนตัด (Editor)',s:'สถานะงาน',p:'สถานะโพสต์'};
var oSel=tkSel;tkSel=function(r,key,list){var s=oSel(r,key,list);if(key==='p')Array.prototype.forEach.call(s.options,function(o){o.textContent=psLab(o.value)});
var prev=s.value,orig=s.onchange,lab=key==='s'?tkLab:key==='p'?psLab:String;
s.onchange=function(){var nv=s.value;if(nv===prev)return;askOk('ยืนยันแก้ '+COLN[key],'No. '+esc(r.n)+' '+esc(r.t)+'\n\n'+esc(lab(prev)||'(ว่าง)')+'  →  <b>'+esc(lab(nv))+'</b>','บันทึกลงชีต',function(){prev=nv;orig.call(s)},function(){s.value=prev;tkPill(s,prev)})};return s};
var oDT=drawTask;drawTask=function(){var x=oDT.apply(this,arguments);if(TK&&TK.length){TKA=TK;tkAt=Date.now();labels();if(syncSt())drawAll()}var f=document.querySelector('#tk-fp select');if(f)Array.prototype.forEach.call(f.options,function(o){if(PS_TH[o.value])o.textContent=psLab(o.value)});
var th=document.querySelectorAll('#p-task thead th');if(th.length>6){th[2].textContent='คนถ่าย';th[3].textContent='คนตัด';th[4].textContent='สถานะงาน';th[6].textContent='สถานะโพสต์'}return x};
var oET=editTask;editTask=function(r){oET(r);var p=$('k-p');if(p)Array.prototype.forEach.call(p.options,function(o){o.textContent=psLab(o.value)});
[['k-s','สถานะงาน'],['k-p','สถานะโพสต์'],['k-c','คนถ่าย (Cam Op)'],['k-e','คนตัด (Editor)']].forEach(function(a){var l=document.querySelector('label[for="'+a[0]+'"]');if(l)l.textContent=a[1]})};
var oDS=drawShare;drawShare=function(){var x=oDS.apply(this,arguments);var g=$('sh-g'),d=SH.data;if(!g||!d)return x;
Array.prototype.forEach.call(g.querySelectorAll('.sht'),function(el){var o=el.onclick;el.onclick=function(e){var w=d.weeks[+el.getAttribute('data-w')],dy=w.days[+el.getAttribute('data-d')],it=dy.items[+el.getAttribute('data-i')],p=+el.getAttribute('data-p'),nv=!it.ticks[p];
askOk(nv?'ติ๊กว่าโพสต์แล้ว':'เอาติ๊กออก','วันที่ '+esc(dy.day)+' · '+esc(it.text)+'\n\n'+(nv?'ติ๊กว่าโพสต์ลง <b>'+esc(SH_PL[p])+'</b> แล้ว':'เอาติ๊ก <b>'+esc(SH_PL[p])+'</b> ออก (ยังไม่ได้โพสต์)'),'บันทึกลงชีต',function(){o.call(el,e)})}});return x};

/* ---------- ข้อ 2: เตือนเมื่อถ่ายกับตัดวันเดียวกัน หรือมีตัดในวันหยุดไข่มุก ---------- */
function shK(k){return S.S.filter(function(s){return s.d===k&&!s.cp})}
function offK(k){return S.O.filter(function(o){return o.d===k&&!/ชิชา/.test(o.l||'')})}
function clash(k,E){E=E||edMap();var es=E[k]||[];if(!es.length)return null;var w=[],sh=shK(k),of=offK(k),cs='#'+es.map(function(r){return r.code||r.t}).join(', #');
if(sh.length&&es.length>1)w.push('วันถ่าย ('+sh.map(function(s){return s.bc||'-'}).join(', ')+') แต่มีตัด '+es.length+' คลิป: '+cs);
if(of.length)w.push((of[0].l||'ไข่มุกหยุด')+' แต่มีตัด '+es.length+' คลิป: '+cs);return w.length?w:null}
function warnBox(w){return '<div class="rv-w" role="alert" style="margin:8px 0;padding:8px 12px;border-radius:8px;background:#fde7e3;color:#8a2412;border:1px solid #e8a294;font-size:13px">⚠ '+w.map(esc).join('<br>⚠ ')+'</div>'}
function calDays(cb){var cal=$('cal');if(!cal)return;var y=0,m=0;Array.prototype.forEach.call(cal.children,function(el){if(el.classList.contains('cm')){var p=el.textContent.trim().split(' ');m=MNAME.indexOf(p[0])+1;y=+p[1];return}
if(!el.classList.contains('cg')||!m)return;var d=0;Array.prototype.forEach.call(el.querySelectorAll('button.cd'),function(b){d++;cb(b,y+'-'+two(m)+'-'+two(d),y,m,d)})})}

function shotCnt(s){var cl=S.P.filter(function(r){return r.sh===s.c}),cd=cl.filter(function(r){return r.code});return (s.d<=TODAY||cd.length)?cd.length:cl.length}
var oCal=drawCal;drawCal=function(){var x=oCal.apply(this,arguments);var E=edMap(),first=null;
calDays(function(b,k,y,m){if(!first)first=[y,m];var w=clash(k,E);
if(w){b.style.borderColor='var(--bad)';b.style.borderWidth='2px';b.title=w.join('\n');var t=document.createElement('span');t.className='tg';t.style.color='var(--bad)';t.style.fontWeight='500';t.textContent='⚠ ชน';b.appendChild(t)}
if(calMode==='shoot'&&b.classList.contains('sh')){var s=S.S.filter(function(q){return q.d===k})[0],tg=b.querySelectorAll('.tg');if(s&&tg[1])tg[1].textContent=shotCnt(s)+' คลิป'}
});return x};

var oSD=showDay;showDay=function(k){var x=oSD.apply(this,arguments);var det=$('det');if(!det)return x;var w=clash(k);
if(w){var h=det.querySelector('.dd');var d=document.createElement('div');d.innerHTML=warnBox(w.concat(['กฎ: วันถ่ายตัดได้ไม่เกิน 1 คลิป และไม่ตัดในวันหยุด ย้ายวันตัดของคลิปที่เกิน']));if(h)h.parentNode.insertBefore(d.firstChild,h.nextSibling)}
S.S.forEach(function(s){if(s.d!==k)return;var re=new RegExp('(ถ่ายครั้งที่ '+String(s.c).replace('T','').replace(/[.*+?^${}()|[\]\\]/g,'\\$&')+' [^\\n]*?)\\d+ คลิป');Array.prototype.forEach.call(det.querySelectorAll('li,div.item>div'),function(el){var tn=el.firstChild;if(tn&&tn.nodeType===3&&re.test(tn.nodeValue))tn.nodeValue=tn.nodeValue.replace(re,'$1'+shotCnt(s)+' คลิป')})});
/* วันหยุดไข่มุก: ลงที่ปฏิทินงานที่เดียว ใส่เหตุผลได้ */
Array.prototype.forEach.call(det.querySelectorAll('button'),function(b){if(b.textContent==='+ ไข่มุกหยุดวันนี้')b.onclick=function(){offDlg(k)}});return x};
function offDlg(k){var es=edMap()[k]||[],sh=shK(k),w=[];if(es.length)w.push('วันนี้มีตัด '+es.length+' คลิป (#'+es.map(function(r){return r.code||r.t}).join(', #')+') ต้องย้ายวันตัด');if(sh.length)w.push('วันนี้มีวันถ่าย ('+sh.map(function(s){return s.bc||'-'}).join(', ')+')');
openDlg('<h3>ไข่มุกหยุด/ไม่ว่าง '+fw(k)+'</h3><div class="fg"><div class="w"><label for="of-l">รายละเอียด</label><input id="of-l" value="ไข่มุกหยุด"></div></div>'+(w.length?warnBox(w):'')+'<div class="acts"><button class="btn pri" id="of-ok">บันทึก</button><button class="btn" id="of-x">ยกเลิก</button></div>');
$('of-x').onclick=closeDlg;$('of-ok').onclick=function(){var l=$('of-l').value.trim()||'ไข่มุกหยุด';if(/ชิชา/.test(l))l=l.replace(/ชิชา/g,'');S.O.push({d:k,l:l});closeDlg();changed()}}

/* แพลนตัด: ป้ายแดงบนการ์ดวันที่ชน + สรุปด้านบน · ข้อจำกัดของวันดูอย่างเดียว */
var oDE=drawEdit;drawEdit=function(){var x=oDE.apply(this,arguments);var ep=$('ep');if(!ep)return x;var E=edMap(),ks=Object.keys(E).sort(),all=[];
Array.prototype.forEach.call(ep.querySelectorAll(':scope > .sc'),function(c,i){var k=ks[i],w=k&&clash(k,E);if(!w)return;c.style.borderColor='var(--bad)';c.style.borderWidth='2px';var h=c.querySelector('header');var d=document.createElement('div');d.innerHTML=warnBox(w);if(h)h.parentNode.insertBefore(d.firstChild,h.nextSibling)});
ks.forEach(function(k){if(k<TODAY)return;var w=clash(k,E);if(w)all.push(fw(k)+': '+w.join(' / '))});
var b=$('rv-ew');if(!b){b=document.createElement('div');b.id='rv-ew';var f=$('ed-f')||ep;f.parentNode.insertBefore(b,f)}b.innerHTML=all.length?warnBox(['วันตัดที่ชนกับวันถ่ายหรือวันหยุด '+all.length+' วัน ต้องย้ายวันตัด'].concat(all)):'';return x};

/* แพลนถ่าย: นับเฉพาะคลิปที่ถ่ายแล้ว (มีเลข) · หัวข้อที่วางไว้ไม่มีเลข · วันตัดแสดงเฉพาะที่อยู่ในแพลนตัด */
var oSh=drawShoot;drawShoot=function(){var x=oSh.apply(this,arguments);var sg=$('sg');if(!sg)return x;var E=edMap(),onP={};Object.keys(E).forEach(function(k){E[k].forEach(function(r){onP[r.id]=k})});
var rs=S.S.slice().filter(function(s){return mm(s,hX)}).sort(function(a,b){return a.d<b.d?-1:1});
Array.prototype.forEach.call(sg.querySelectorAll(':scope > .sc'),function(c,i){var s=rs[i];if(!s)return;var cl=S.P.filter(function(r){return r.sh===s.c}),cd=cl.filter(function(r){return r.code}),pl=cl.length-cd.length,shot=s.d<=TODAY||cd.length>0;
Array.prototype.forEach.call(c.querySelectorAll('ol li'),function(li){var b=li.querySelector('b');if(!b||b.textContent.trim())return;li.style.opacity='.6';b.textContent='–';var sm=li.querySelector('small');if(sm)sm.textContent=shot?'หัวข้อที่วางไว้ ไม่ได้อยู่ในคลิปที่ถ่ายได้จริง (ไม่มีเลข ไม่นับ)':'หัวข้อที่วางไว้ (ได้เลขหลังถ่าย)'});
var eds={};cl.forEach(function(r){if(onP[r.id])eds[onP[r.id]]=1});var sp=c.querySelector('.ed span');
if(sp){var note=sp.innerHTML.split('<br>').slice(1).join('<br>');sp.innerHTML=(shot?cd.length+' คลิปที่ถ่ายได้'+(pl?' · หัวข้อที่วางไว้ '+pl:''):(cl.length?cl.length+' หัวข้อที่วางไว้':'ยังไม่มีคลิป'))+' · ตัด '+(Object.keys(eds).sort().map(fd).join(', ')||(shot?'ยังไม่กำหนด':'ลงแพลนตัดหลังวันถ่าย'))+'<br>'+note}
if(!brOk(s)){var m=c.querySelector('header .meta');if(m){m.style.color='var(--bad)';m.title='ชื่อสาขากับรหัสสาขาไม่ตรงกัน กดแก้ไขแล้วเลือกสาขาใหม่';m.textContent='⚠ '+m.textContent}}});
/* ข้อจำกัดของวัน: ดูอย่างเดียว แก้ที่ปฏิทินงาน */
var ob=$('ob');if(ob){Array.prototype.forEach.call(ob.querySelectorAll('button'),function(b){b.remove()});var ad=$('ob-d');if(ad&&ad.closest('.add'))ad.closest('.add').style.display='none';var sec=ob.closest('.note').previousElementSibling,sp2=sec&&sec.querySelector('span');
if(sp2&&!sp2.dataset.rv){sp2.dataset.rv='1';sp2.innerHTML='วันที่ไข่มุกหยุดหรือติดงานอื่น · ดูอย่างเดียว เพิ่มหรือลบได้ที่ <a href="#calendar">ปฏิทินงาน</a> (กดที่วัน)'}}
/* ต้องเช็กกับไข่มุก: บอกสถานะจากชีต */
var cq=$('cq');if(cq&&TKA)Array.prototype.forEach.call(cq.querySelectorAll('li'),function(li){var m=/#(\d+)/.exec(li.textContent),t=m&&tByN(m[1]);if(!t)return;var v=stOfTask(t);var tg=document.createElement('span');tg.className='tag';tg.style.marginLeft='6px';tg.textContent='ชีต: '+(tkLab(t.s)||'-')+(t.p==='Posted'?' · โพสต์แล้ว':'');
if(t.s==='Approved'||t.p==='Posted'){tg.style.cssText+=';background:#2f6b4f;color:#fff;border-color:#2f6b4f';li.firstChild.style.textDecoration='line-through';li.firstChild.style.opacity='.6';tg.textContent='✓ '+tg.textContent+' (ตอบแล้ว ลบข้อนี้ได้)'}li.firstChild.appendChild(tg)});return x};

/* ---------- ฟอร์มคลิป: สถานะ/ลิงก์ของคลิปที่มีงานในชีต แก้ที่ Task Status ที่เดียว · เตือนวันตัดชน ---------- */
var oEP=editPost;editPost=function(id,day){oEP(id,day);var r=id?S.P.filter(function(x){return x.id===id})[0]:null,t=taskOf(r),m=maxNo();
var lc=document.querySelector('label[for="e-code"]');if(lc)lc.textContent='เลขคลิป'+(m?' (ล่าสุดในชีต #'+m+')':'');
if(t){var st=$('e-st'),v=stOfTask(t);if(st){if(v&&!(r.st==='ต้องทำ AW'&&v==='ผ่านแล้ว')){if(!Array.prototype.some.call(st.options,function(o){return o.value===v}))st.insertAdjacentHTML('beforeend','<option>'+esc(v)+'</option>');st.value=v;st.disabled=true}var ls=document.querySelector('label[for="e-st"]');if(ls)ls.innerHTML='สถานะ (จาก Task Status No. '+esc(t.n)+' · แก้ที่หน้า Task Status)'}
var u=url1(t.l),lk=$('e-lk');if(u&&lk){lk.value=u;lk.disabled=true;var ll=document.querySelector('label[for="e-lk"]');if(ll)ll.textContent='ลิงก์งานที่เสร็จแล้ว (จาก Task Status · แก้ที่หน้า Task Status)'}}
var ok=$('e-ok'),o=ok&&ok.onclick,sure=false;if(!ok)return;var ed=$('e-ed');if(ed)ed.addEventListener('change',function(){sure=false;var b=$('rv-pw');if(b)b.remove();ok.textContent='บันทึก'});
ok.onclick=function(){var k=ed&&ed.value;if(sure||!k)return o.apply(this,arguments);var w=[],sh=shK(k),of=offK(k);if(sh.length&&(edMap()[k]||[]).filter(function(x){return x.id!==(r&&r.id)}).length>=1)w.push(fw(k)+' เป็นวันถ่าย ('+sh.map(function(s){return s.bc||'-'}).join(', ')+') ไข่มุกตัดในวันถ่ายได้ไม่เกิน 1 คลิป (วันนั้นมีตัดอยู่แล้ว '+(edMap()[k]||[]).filter(function(x){return x.id!==(r&&r.id)}).length+' คลิป)');if(of.length)w.push(fw(k)+' '+(of[0].l||'ไข่มุกหยุด'));
if(!w.length)return o.apply(this,arguments);sure=true;var d=document.createElement('div');d.id='rv-pw';d.innerHTML=warnBox(w.concat(['เลือกวันตัดใหม่ หรือกด "บันทึกทั้งที่ชน"']));ok.parentNode.parentNode.insertBefore(d,ok.parentNode);ok.textContent='บันทึกทั้งที่ชน'}};

/* ---------- ข้อ 4: ฟอร์มวันถ่าย เลือกสาขาจาก dropdown · วันเริ่มตัด = วันถัดจากวันถ่าย · เตือนวันถ่ายที่มีตัด ---------- */
var oES=editShoot;editShoot=function(c,day){oES(c,day);var bc=$('s-bc'),br=$('s-br'),sd=$('s-d'),ok=$('s-ok');if(!bc||!br||!sd||!ok)return;
var s=c?S.S.filter(function(x){return x.c===c})[0]:null,b1=bc.closest('div'),b2=br.closest('div');
var cur=BR.filter(function(x){return x[0]===bc.value.trim().toUpperCase()})[0],byName=BR.filter(function(x){return br.value.indexOf(x[1])>=0})[0],bad=cur&&byName&&cur!==byName,val=bad?'':cur?cur[0]:byName?byName[0]:(bc.value||br.value?'other':'');
var w=document.createElement('div');w.innerHTML='<label for="s-brs">สาขา</label><select id="s-brs"><option value="">— เลือกสาขา —</option>'+BR.map(function(x){return '<option value="'+x[0]+'">'+x[1]+' ('+x[0]+')</option>'}).join('')+'<option value="other">อื่น ๆ (พิมพ์เอง)</option></select>'+(bad?'<div class="dt-h" style="color:var(--bad)">⚠ เดิมชื่อสาขา "'+esc(br.value)+'" แต่รหัส '+esc(bc.value)+' ไม่ตรงกัน เลือกสาขาที่ถูกต้อง</div>':'');
b1.parentNode.insertBefore(w,b1);var sel=$('s-brs');sel.value=val;
function vis(){var o=sel.value==='other';b1.style.display=o?'':'none';b2.style.display=o?'':'none'}
sel.onchange=function(){var x=BR.filter(function(q){return q[0]===sel.value})[0];if(x){bc.value=x[0];br.value=x[1];bc.dispatchEvent(new Event('input'))}vis()};vis();
var es=$('s-es'),mine=false;function def(){var d=sd.value;if(!d)return '';var a=pd(d);a.setDate(a.getDate()+1);var k=a.getFullYear()+'-'+two(a.getMonth()+1)+'-'+two(a.getDate());return k<TODAY?TODAY:k}
if(es){es.addEventListener('change',function(){mine=true});var upd=function(){if(!mine)es.value=def()};sd.addEventListener('input',upd);sd.addEventListener('change',upd);upd();var el=es.closest('label');if(el&&el.firstChild&&el.firstChild.nodeType===3)el.firstChild.nodeValue='เริ่มตัดวันที่ (ค่าเริ่มต้น = วันถัดจากวันถ่าย)'}
var cpw=document.createElement('div');cpw.className='w';cpw.innerHTML='<label style="display:flex;gap:8px;align-items:center;font-size:13px;color:var(--ink)"><input type="checkbox" id="s-cp" style="width:auto"'+(s&&s.cp?' checked':'')+'>เป็นแค่แพลนของชิชา (ไข่มุกไม่ได้ถ่าย ไม่นับเป็นวันชนกับวันตัด)</label>';w.parentNode.insertBefore(cpw,w);
var o=ok.onclick,sure=false;sd.addEventListener('change',function(){sure=false;var x=$('rv-sw');if(x)x.remove()});
ok.onclick=function(){if(!sel.value&&(bad||!bc.value.trim())){sel.focus();return}var cpv=$('s-cp').checked,self=this,args=arguments,go=function(){var r=o.apply(self,args);var t=S.S.filter(function(x){return x.c===(s?s.c:'')||(!s&&x.d===sd.value&&x.bc===bc.value.trim().toUpperCase())})[0];if(t&&!!t.cp!==cpv){if(cpv)t.cp=true;else delete t.cp;changed()}return r};var k=sd.value;if(sure||!k||cpv)return go();var es2=edMap()[k]||[],of=offK(k),w2=[];
if(es2.length>1)w2.push(fw(k)+' มีตัดอยู่แล้ว '+es2.length+' คลิป (#'+es2.map(function(r){return r.code||r.t}).join(', #')+') วันถ่ายตัดได้ไม่เกิน 1 คลิป ต้องย้ายวันตัด');if(of.length)w2.push(fw(k)+' '+(of[0].l||'ไข่มุกหยุด'));
if(!w2.length)return go();sure=true;var d=document.createElement('div');d.id='rv-sw';d.innerHTML=warnBox(w2.concat(['เปลี่ยนวันถ่าย หรือกด "บันทึกทั้งที่ชน"']));ok.parentNode.parentNode.insertBefore(d,ok.parentNode);ok.textContent='บันทึกทั้งที่ชน'}};

/* ---------- ข้อ 5: การ์ดคอนเทนต์ไม่ขึ้น undefined ---------- */
fmt=function(f){return FMT[f]?'<span class="fmt">'+ic(f)+FMT[f]+'</span>':''};
pill=function(f){return FN[f]?'<span class="pill p-'+f+'">'+FN[f]+'</span>':'<span class="tag un">ยังไม่ใส่ Funnel</span>'};

drawAll();loadTK(true);
})();</script>
<script>(function(){/* สรุปวันถ่าย: วันที่ · คลินิก/สาขา · เวลา (เพิ่มช่องเวลาในฟอร์มวันถ่าย) */
function tmOf(s){if(s.tm)return s.tm;var w=String(s.who||'')+' '+String(s.n||''),m=/(\d{1,2})[:.](\d{2})\s*(?:น\.?)?/.exec(w);if(m)return two(+m[1])+':'+m[2];m=/(\d{1,2})\s*โมง/.exec(w);if(m){var h=+m[1];if(/บ่าย/.test(w.slice(Math.max(0,m.index-5),m.index)))h+=12;return two(h)+':00'}return ''}
function be(d){var p=d.split('-');return p[2]+'/'+p[1]+'/'+two((+p[0]+543)%100)}
function line(s){var ss=s.c==='SS'||/งาน SS/.test(s.who||''),br=String(s.br||'').replace(/^SS\s*·\s*/,'').trim(),bc=s.bc||'';var place=(ss?'SS':'DP')+(br&&br!==bc?' '+br:'')+(bc?' ('+bc+')':'');var t=tmOf(s);return be(s.d)+' - '+place+(t?' · '+t+' น.':'')}
function copy(t,b){var done=function(){var o=b.textContent;b.textContent='คัดลอกแล้ว';setTimeout(function(){b.textContent=o},1500)};if(navigator.clipboard&&window.isSecureContext)navigator.clipboard.writeText(t).then(done,function(){});else{var a=document.createElement('textarea');a.value=t;document.body.appendChild(a);a.select();try{document.execCommand('copy');done()}catch(e){}a.remove()}}
var oC=drawCal;drawCal=function(){var x=oC.apply(this,arguments);var box=$('shs');if(!box||calMode!=='shoot')return x;var cm=document.querySelector('#cal .cm');if(!cm)return x;var mt=cm.textContent.trim().split(' '),mi=MNAME.indexOf(mt[0]),key=mt[1]+'-'+two(mi+1);
var ss=S.S.filter(function(s){return (s.d||'').slice(0,7)===key}).sort(function(a,b){return a.d<b.d?-1:1});if(!ss.length)return x;var txt=ss.map(line).join('\n');var pre=box.querySelector('pre');if(pre)pre.textContent=txt;
var cp=Array.prototype.filter.call(box.querySelectorAll('.cpb'),function(b){return b.textContent==='คัดลอก'})[0];if(cp){var nb=cp.cloneNode(true);nb.onclick=function(e){e.stopPropagation();copy(txt,nb)};cp.parentNode.replaceChild(nb,cp)}return x};
var oE=editShoot;editShoot=function(c,day){oE(c,day);var sd=$('s-d'),ok=$('s-ok');if(!sd||!ok)return;var s=c?S.S.filter(function(x){return x.c===c})[0]:null;
var w=document.createElement('div');w.innerHTML='<label for="s-tm">เวลาถ่าย</label><input type="time" id="s-tm" value="'+esc(s?tmOf(s):'')+'">';var b=sd.closest('div');b.parentNode.insertBefore(w,b.nextSibling);
var o=ok.onclick;ok.onclick=function(){var tm=$('s-tm').value,d=sd.value,bc=($('s-bc')||{}).value||'';var r=o.apply(this,arguments);
function put(){var t=s||S.S.filter(function(x){return x.d===d&&(x.bc||'')===bc.trim().toUpperCase()})[0];if(!t)return false;if((t.tm||'')!==tm){if(tm)t.tm=tm;else delete t.tm;changed()}return true}
if(!put())setTimeout(put,3500);return r}};
drawCal()})();</script>
<script>(function(){/* ทุกหน้าเปิดมาที่เดือนนี้ (เปลี่ยนเป็นทุกเดือนได้จากตัวเลือก) */
var n=new Date(),Y=n.getFullYear(),M=n.getMonth()+1,K=Y+'-'+two(M);
function pick(s,v){if(s&&Array.prototype.some.call(s.options,function(o){return o.value===v})){s.value=v;s.dispatchEvent(new Event('change'))}}
iM=K;sX=K;hX=K;drawFm();drawAll();
pick($('ed-y'),String(Y));pick($('ed-m'),String(M));
pick(document.querySelector('#aw-m select'),K)})();</script>
<script>(function(){/* ไม่แสดงเลขรอบถ่ายภายใน (ครั้งที่ 13) ให้เห็นแค่ ถ่าย สาขา */
function clean(root){if(!root)return;var w=document.createTreeWalker(root,NodeFilter.SHOW_TEXT),n;while(n=w.nextNode()){if(/ครั้งที่ \S+ · /.test(n.nodeValue))n.nodeValue=n.nodeValue.replace(/ครั้งที่ \S+ · /g,' ')}}
var oS=showDay;showDay=function(){var x=oS.apply(this,arguments);clean($('det'));return x};clean($('det'))})();</script>
<!-- ===== มือถือ (11 ธ.ค.): แถบเมนูล่าง 6 ปุ่ม · หน้าวันนี้ · หน้าเพิ่มเติม · ตารางเป็นการ์ด · ยังไม่ระบุ · PWA ===== -->
<style>
#mtab{display:none}
.td-top{display:flex;justify-content:space-between;align-items:flex-end;gap:10px;flex-wrap:wrap;margin:0 0 12px}
.td-date{font-size:13px;color:var(--mute)}
.td-cnt{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;margin:0 0 16px}
.td-cnt div{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:10px 12px}
.td-cnt b{display:block;font-size:24px;font-weight:500;line-height:1.2;font-variant-numeric:tabular-nums}
.td-cnt span{font-size:12px;color:var(--mute)}
.td-sec{margin:0 0 16px}
.td-sec h3{font-size:15px;margin:0 0 8px}
.td-it{display:flex;gap:10px;align-items:flex-start;background:var(--card);border:1px solid var(--line);border-radius:12px;padding:10px 12px;margin:0 0 8px;width:100%;text-align:left}
button.td-it{cursor:pointer}
.td-ic{flex:0 0 34px;height:34px;border-radius:10px;display:flex;align-items:center;justify-content:center;background:var(--soft);color:var(--accent)}
.td-ic svg{width:18px;height:18px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}
.td-ic.sh{background:var(--warn);color:var(--ink)}.td-ic.off{background:var(--off);color:var(--mute)}
.td-b{flex:1;min-width:0}
.td-t{font-weight:500;line-height:1.45;overflow-wrap:anywhere}
.td-m{display:flex;flex-wrap:wrap;gap:4px;margin-top:4px;font-size:12px;color:var(--mute)}
.td-em{color:var(--mute);font-size:13px;padding:2px 0 6px}
.td-nx{display:flex;gap:10px;align-items:center;padding:8px 0;border-bottom:1px solid var(--line)}
.td-nx:last-child{border-bottom:0}
.td-nx .dd{flex:0 0 44px;text-align:center;font-size:12px;color:var(--mute);line-height:1.3}
.td-nx .dd b{display:block;font-size:18px;color:var(--ink);font-weight:500}
.mo-list{background:var(--card);border:1px solid var(--line);border-radius:12px;overflow:hidden;margin:0 0 16px}
.mo-list a{display:flex;gap:12px;align-items:center;padding:12px 14px;color:var(--ink);text-decoration:none;border-bottom:1px solid var(--line)}
.mo-list a:last-child{border-bottom:0}
.mo-list a span.t{flex:1;display:flex;flex-direction:column}
.mo-list a small{color:var(--mute);font-size:12px}
.mo-ins{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:14px;margin:0 0 16px}
.mo-ins ol{margin:8px 0 0;padding-left:20px}
.mo-ins li{margin:4px 0}
.cal-who{margin-bottom:8px}
@media (max-width:760px){
body{padding-bottom:calc(76px + env(safe-area-inset-bottom))}
.top .nav{display:none}
.brand{padding:10px 0 8px}
#mtab{display:grid;grid-template-columns:repeat(6,1fr);position:fixed;left:0;right:0;bottom:0;z-index:15;background:var(--card);border-top:1px solid var(--line);padding:6px 2px calc(6px + env(safe-area-inset-bottom))}
#mtab button{border:0;background:none;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:2px;font-size:11px;line-height:1.3;color:var(--mute);padding:0;min-height:52px;min-width:0}
#mtab button span{display:flex;align-items:center;justify-content:center;width:48px;height:30px;border-radius:15px}
#mtab svg{width:22px;height:22px;fill:none;stroke:currentColor;stroke-width:1.9;stroke-linecap:round;stroke-linejoin:round}
#mtab button[aria-current="page"]{color:var(--ink);font-weight:500}
#mtab button[aria-current="page"] span{background:var(--soft);color:var(--accent)}
/* ตารางเป็นการ์ด: Task Status · Artwork · Testimonial · สรุปคอนเทนต์ */
#p-task .tw,#p-art .tw,#p-summary .tw,.mc-tb{overflow:visible;border:0;background:none;border-radius:0}
.mc table,.mc tbody,.mc tr,.mc td{display:block;min-width:0!important;width:auto!important}
.mc table{border:0!important}
.mc thead,.mc tr:has(> th){display:none}
.mc tr{position:relative;background:var(--card);border:1px solid var(--line);border-radius:12px;padding:10px 12px 10px 14px;margin:0 0 10px;overflow:hidden}
.mc td{padding:2px 0!important;border:0!important;max-width:none!important;white-space:normal!important;overflow:visible!important;text-overflow:clip!important;background:none!important}
.mc td:empty{display:none}
.mc td[colspan]{background:none}
.mc tr:has(> td[colspan]){background:none;border:0;padding:8px 2px 2px;font-weight:500}
.mc td[data-l]::before{content:attr(data-l);display:inline-block;min-width:74px;font-size:12px;color:var(--mute);margin-right:6px}
/* Task Status */
#tk-b tr{display:flex;flex-wrap:wrap;gap:6px 8px;align-items:center}
#tk-b td{flex:0 0 auto}
#tk-b td.d{order:0;font-weight:500;color:var(--accent)}
#tk-b td.d::before{content:'#';}
#tk-b td.d[data-l]::before{content:'#';min-width:0;margin:0;font-size:inherit;color:inherit}
#tk-b td:nth-child(2){order:1;flex:1 1 calc(100% - 60px);font-weight:500;line-height:1.45}
#tk-b td:nth-child(2)::before{display:none}
#tk-b td.c-s,#tk-b td.c-p,#tk-b td.c-c,#tk-b td.c-e{order:2;font-size:13px}
#tk-b td.c-s::before,#tk-b td.c-p::before{display:none}
#tk-b td.c-c::before,#tk-b td.c-e::before{min-width:0}
#tk-b td.c-l{order:3;flex:1 1 100%;font-size:14px}
#tk-b td.c-l::before{min-width:0}
#tk-b td:last-child{order:4;flex:1 1 100%;display:flex;gap:6px;flex-wrap:wrap}
#tk-b td:last-child::before,#aw-b td:last-child::before,#tb td:last-child::before,.mc-tb td:last-child::before{display:none}
#tk-b td:last-child .btn,#aw-b td:last-child .btn,#tb td:last-child .btn,.mc-tb td:last-child .btn{padding:6px 14px;font-size:13px}
/* Artwork */
#aw-b td.d,#tb td.d{font-size:13px;color:var(--mute)}
#aw-b td.d::before,#tb td.d::before{display:none}
#aw-b td:nth-child(2),#tb td:nth-child(2){font-weight:500;line-height:1.45}
#aw-b td:nth-child(2)::before,#tb td:nth-child(2)::before{display:none}
#aw-b tr:has(td.st.warn){border-left:4px solid var(--bad);padding-left:11px}
#aw-b td.st.warn{font-weight:500}
#aw-b td:last-child,#tb td:last-child,.mc-tb td:last-child{margin-top:6px}
.aw-chips{margin:0 0 12px}
/* Testimonial */
.mc-tb tr td:first-child{font-size:13px;color:var(--mute)}
.mc-tb td{overflow-wrap:anywhere}
/* SHARE Calendar: รายการทีละวัน */
#sh-g{overflow:visible!important}
#sh-g table,#sh-g tbody,#sh-g tr,#sh-g td{display:block;min-width:0!important;width:auto!important;border:0!important}
#sh-g thead{display:none}
#sh-g td{background:var(--card)!important;border:1px solid var(--line)!important;border-radius:12px;padding:8px 12px!important;margin:0 0 8px}
#sh-g td:empty{display:none}
#sh-g td > div:first-child{display:inline;font-size:16px!important;margin-left:6px}
#sh-g td[data-l]::before{content:attr(data-l);color:var(--mute);font-size:14px}
#sh-g .shi{font-size:14px}
#sh-g .sht{font-size:12px!important;padding:2px 9px!important;margin:3px 2px!important}
#sh-g .sht[aria-pressed="true"]::before{content:'✓ '}
/* ปฏิทิน */
#p-calendar .lead,#p-task .lead,#p-art .lead,#p-share .lead{font-size:13px}
}
@media (max-width:760px) and (display-mode:standalone){.top{padding-top:env(safe-area-inset-top)}}
</style>
<section class="page" id="p-today" aria-labelledby="h-today">
<div class="td-top"><div><div class="td-date" id="td-date"></div><h2 id="h-today">งานวันนี้</h2></div><div class="chips" id="td-who" role="group" aria-label="ดูงานของ" style="margin:0"></div></div>
<div class="td-cnt" id="td-cnt"></div>
<div id="td-list"></div>
<div class="td-sec"><h3>ถัดไป</h3><div class="mo-list" id="td-next" style="padding:2px 14px"></div></div>
</section>
<section class="page" id="p-more" aria-labelledby="h-more">
<h2 id="h-more" style="margin-bottom:12px">เพิ่มเติม</h2>
<nav class="mo-list" aria-label="หน้าอื่น">
<a href="#ideas"><span class="t">คอนเทนต์<small>คิดคอนเทนต์ · สรุปคอนเทนต์ · ห้ามซ้ำ</small></span><span aria-hidden="true">›</span></a>
<a href="#sst"><span class="t">คอนเทนต์ Testimonial<small>SS / DP Testimonial · DP Photo lists</small></span><span aria-hidden="true">›</span></a>
<a href="#drive"><span class="t">Google Drive<small>โฟลเดอร์งานของทีม</small></span><span aria-hidden="true">›</span></a>
</nav>
<section class="mo-ins" aria-labelledby="h-ins">
<h3 id="h-ins">ติดตั้งเป็นแอปบนมือถือ</h3>
<div class="dt-h">เปิดจากไอคอนบนหน้าจอโฮม เต็มจอ ไม่มีแถบเบราว์เซอร์</div>
<div style="font-weight:500;margin-top:10px">iPhone (Safari)</div>
<ol><li>เปิด plan-mkt.pages.dev ใน Safari</li><li>กดปุ่มแชร์ (สี่เหลี่ยมมีลูกศรชี้ขึ้น)</li><li>เลือก "เพิ่มไปยังหน้าจอโฮม" แล้วกด "เพิ่ม"</li></ol>
<div style="margin-top:10px"><b style="font-weight:500">Android (Chrome):</b> กดเมนู ⋮ แล้วเลือก "ติดตั้งแอป" หรือ "เพิ่มลงในหน้าจอหลัก"</div>
</section>
</section>
<nav id="mtab" aria-label="เมนูหลัก"></nav>
<script>(function(){/* มือถือ: แถบเมนูล่าง · หน้าวันนี้ · เพิ่มเติม */
var main=document.querySelector('main.wrap');['p-today','p-more'].forEach(function(id){main.appendChild($(id))});
pages.push('today','more');
var MQ=window.matchMedia('(max-width:760px)');
var IC={today:'M3 11l9-7 9 7v9a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z',calendar:'M4 6h16v14H4zM4 10h16M8 3v4M16 3v4',art:'M4 5h16v14H4zM4 15l5-5 4 4 3-3 4 4',video:'M3 7h12v10H3zM15 10l6-3v10l-6-3z',post:'M22 2L11 13M22 2l-7 20-4-9-9-4z',more:'M4 6h16M4 12h16M4 18h16'};
var TABS=[['today','วันนี้','today',['today']],['calendar','ปฏิทิน','calendar',['calendar']],['art','Artwork','art',['art']],['video','วิดีโอ','task',['task','edit','shoot']],['post','โพสต์','share',['share']],['more','เพิ่มเติม','more',['more','ideas','summary','sst','dpt','dpp','drive']]];
var bar=$('mtab');
TABS.forEach(function(t){var b=document.createElement('button');b.type='button';b.dataset.t=t[0];b.innerHTML='<span><svg viewBox="0 0 24 24" aria-hidden="true"><path d="'+IC[t[0]]+'"/></svg></span>'+t[1];b.onclick=function(){location.hash=t[2];window.scrollTo(0,0)};bar.appendChild(b)});
function mark(){var h=(location.hash||'').replace('#','');if(pages.indexOf(h)<0)h='calendar';Array.prototype.forEach.call(bar.children,function(b){var t=TABS.filter(function(x){return x[0]===b.dataset.t})[0];if(t[3].indexOf(h)>=0)b.setAttribute('aria-current','page');else b.removeAttribute('aria-current')})}
var oShow=show;show=function(){oShow();mark();if(location.hash==='#today')drawToday()};
window.addEventListener('hashchange',mark);
if(!location.hash&&MQ.matches)history.replaceState(null,'','#today');

/* ---- หน้าวันนี้ ---- */
var who='all';
var SV={post:'M22 2L11 13M22 2l-7 20-4-9-9-4z',shoot:'M3 8h4l2-3h6l2 3h4v11H3zM12 16.5a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7z',edit:'M6 9a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM6 21a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM20 4L8.1 15.9M14.5 14.5L20 20M8.1 8.1L12 12',off:'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18zM5.6 5.6l12.8 12.8',task:'M9 11l3 3 8-8M20 12v7a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h9'};
function key(d){return d.getFullYear()+'-'+two(d.getMonth()+1)+'-'+two(d.getDate())}
function itemsFor(k){var o={c:[],k:[]};
sched().filter(function(r){return r.d===k}).forEach(function(r){o.c.push({ty:'post',t:r.t,m:['ลงโพสต์',r.ch,r.st].concat(r.n?[r.n]:[]),fn:function(){editPost(r.id)}})});
S.S.filter(function(x){return x.d===k}).forEach(function(x){var lab='ถ่าย '+(x.br||'')+(x.bc?' ('+x.bc+')':'');var n=S.P.filter(function(r){return r.sh===x.c&&/^\d+$/.test(String(r.code||''))}).length;
if(x.cp){o.c.push({ty:'shoot',t:lab,m:['แพลนของชิชา'].concat(x.tm?[x.tm+' น.']:[]),fn:function(){editShoot(x.c)}});return}
o.k.push({ty:'shoot',t:lab,m:[n?n+' คลิป':'วันถ่าย'].concat(x.tm?[x.tm+' น.']:[]).concat(x.who?[x.who]:[]),fn:function(){editShoot(x.c)}});
if(/ชิชา/.test(x.who||''))o.c.push({ty:'shoot',t:'เข้ากองถ่าย '+(x.br||''),m:[],fn:function(){editShoot(x.c)}})});
(edMap()[k]||[]).slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)}).forEach(function(r){o.k.push({ty:'edit',t:(r.code?'#'+r.code+' ':'')+r.t,m:['ตัด',r.st].concat(r.d?['ลง '+fw(r.d)]:[]),fn:function(){editPost(r.id)}})});
S.O.filter(function(x){return x.d===k}).forEach(function(x){(/ชิชา/.test(x.l||'')?o.c:o.k).push({ty:'off',t:x.l||'หยุด',m:['วันหยุด / ติดงาน']})});
(Array.isArray(S.W)?S.W:[]).filter(function(w){return w.d===k}).forEach(function(w){(w.w==='c'?o.c:o.k).push({ty:'task',t:w.t,m:[w.x?'เสร็จแล้ว':'งานที่เพิ่มเอง'],w:w})});
return o}
function card(it){var el=document.createElement(it.fn?'button':'div');if(it.fn){el.type='button';el.onclick=it.fn}el.className='td-it';
el.innerHTML='<span class="td-ic'+(it.ty==='shoot'?' sh':it.ty==='off'?' off':'')+'"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="'+SV[it.ty]+'"/></svg></span><span class="td-b"><span class="td-t" style="display:block'+(it.w&&it.w.x?';text-decoration:line-through;color:var(--mute)':'')+'">'+esc(it.t)+'</span><span class="td-m">'+it.m.filter(Boolean).map(function(x){return '<span class="tag">'+esc(x)+'</span>'}).join('')+'</span></span>';
if(it.w){var c=document.createElement('input');c.type='checkbox';c.checked=!!it.w.x;c.setAttribute('aria-label','ทำเสร็จแล้ว');c.style.cssText='width:22px;height:22px;flex:0 0 auto;margin-top:6px';c.onchange=function(){it.w.x=c.checked;changed()};el.appendChild(c)}
return el}
window.drawToday=function(){var p=$('p-today');if(!p)return;var now=new Date(),k=key(now);
$('td-date').textContent=WD[now.getDay()]+' '+fd(k)+' '+now.getFullYear();
chips($('td-who'),[['all','ทั้งทีม'],['c','ชิชา'],['k','ไข่มุก']],function(){return who},function(v){who=v;drawToday()});
var o=itemsFor(k);
var n=function(l,t){return l.filter(function(x){return x.ty===t}).length};
var boxes=who==='c'?[[n(o.c,'post'),'โพสต์ที่ต้องลง'],[n(o.c,'shoot'),'เข้ากอง'],[n(o.c,'task'),'งานอื่น']]:who==='k'?[[n(o.k,'shoot'),'วันถ่าย'],[n(o.k,'edit'),'คลิปต้องตัด'],[n(o.k,'task'),'งานอื่น']]:[[n(o.c,'post'),'โพสต์ของชิชา'],[n(o.k,'shoot'),'วันถ่าย'],[n(o.k,'edit'),'คลิปต้องตัด']];
$('td-cnt').innerHTML=boxes.map(function(b){return '<div><b>'+b[0]+'</b><span>'+b[1]+'</span></div>'}).join('');
var L=$('td-list');L.innerHTML='';
[['c','ชิชา'],['k','ไข่มุก']].forEach(function(g){if(who!=='all'&&who!==g[0])return;var s=document.createElement('section');s.className='td-sec';s.innerHTML='<h3>'+g[1]+'</h3>';
if(!o[g[0]].length)s.insertAdjacentHTML('beforeend','<div class="td-em">ไม่มีงานในแพลนวันนี้</div>');o[g[0]].forEach(function(it){s.appendChild(card(it))});L.appendChild(s)});
var nx=$('td-next');nx.innerHTML='';var cnt=0;
for(var i=1;i<=21&&cnt<5;i++){var d=new Date(now.getFullYear(),now.getMonth(),now.getDate()+i),dk=key(d),x=itemsFor(dk),parts=[];
var C=who==='k'?[]:x.c,K=who==='c'?[]:x.k;
var sh=K.filter(function(z){return z.ty==='shoot'}),ed=K.filter(function(z){return z.ty==='edit'}),po=C.filter(function(z){return z.ty==='post'}),of=C.concat(K).filter(function(z){return z.ty==='off'}),tk=C.concat(K).filter(function(z){return z.ty==='task'}),cs=C.filter(function(z){return z.ty==='shoot'});
sh.forEach(function(z){parts.push(z.t)});cs.forEach(function(z){parts.push('ชิชา: '+z.t)});
if(ed.length)parts.push('ตัด '+ed.length+' คลิป ('+ed.map(function(z){return z.t.split(' ')[0]}).join(', ')+')');
if(po.length)parts.push('โพสต์ '+po.length);of.forEach(function(z){parts.push(z.t)});if(tk.length)parts.push('งานอื่น '+tk.length);
if(!parts.length)continue;cnt++;var r=document.createElement('div');r.className='td-nx';r.innerHTML='<div class="dd">'+WD[d.getDay()]+'<b>'+d.getDate()+'</b></div><div style="flex:1;font-size:14px">'+esc(parts.join(' · '))+'</div>';nx.appendChild(r)}
if(!cnt)nx.innerHTML='<div class="td-em" style="padding:10px 0">ยังไม่มีงานใน 3 สัปดาห์ข้างหน้า</div>'};
var oDA=drawAll;drawAll=function(){oDA.apply(this,arguments);if(location.hash==='#today')drawToday()};
show()})();</script>
<script>(function(){/* ปฏิทิน: เลือกคน ทั้งทีม → ชิชา → ไข่มุก และเรียงรายละเอียดวัน ชิชาก่อนไข่มุก */
var who='all',cal=$('cal'),det=$('det');if(!cal||!det)return;
var w=document.createElement('div');w.className='chips cal-who';w.setAttribute('role','group');w.setAttribute('aria-label','ดูงานของ');
var cm=$('cmode');cm.parentNode.insertBefore(w,cm);
function draw(){chips(w,[['all','ทั้งทีม'],['c','ชิชา'],['k','ไข่มุก']],function(){return who},function(v){who=v;fixCal();fixDet()})}
function head(it){var f=it.firstElementChild;return f?f.textContent.trim():''}
var busy=false;
function fixDet(){if(busy)return;busy=true;try{var items=Array.prototype.filter.call(det.children,function(e){return e.classList.contains('item')});
var c=items.filter(function(e){return head(e)==='ชิชา'})[0],k=items.filter(function(e){return head(e)==='ไข่มุก'})[0];
if(c&&k&&(k.compareDocumentPosition(c)&Node.DOCUMENT_POSITION_FOLLOWING))det.insertBefore(c,k);
if(c)c.style.display=who==='k'?'none':'';if(k)k.style.display=who==='c'?'none':'';
items.forEach(function(e){if(head(e)!=='งานที่เพิ่มเอง')return;Array.prototype.forEach.call(e.children,function(r){var s=r.querySelector&&r.querySelector('select');if(!s||r.classList.contains('add'))return;r.style.display=(who==='all'||s.value===who)?'flex':'none'})})}finally{busy=false}}
function fixCal(){Array.prototype.forEach.call(cal.querySelectorAll('.tg'),function(t){var s=t.textContent;var hide=(who==='c'&&/^มุก:/.test(s))||(who==='k'&&/^ชิชา:/.test(s));t.style.display=hide?'none':''})}
new MutationObserver(fixDet).observe(det,{childList:true});
var oC=drawCal;drawCal=function(){var x=oC.apply(this,arguments);fixCal();return x};
draw();fixDet();fixCal()})();</script>
<script>(function(){/* ตารางเป็นการ์ดบนมือถือ + Artwork ชิปสถานะ + "Not know" แสดงเป็น "ยังไม่ระบุ" */
var NK='Not know',NT='ยังไม่ระบุ';
function label(root){Array.prototype.forEach.call(root.querySelectorAll('table'),function(t){var hs=[];var hr=t.querySelector('thead tr')||t.querySelector('tr');if(!hr)return;Array.prototype.forEach.call(hr.children,function(h){hs.push(h.tagName==='TH'?h.textContent.trim():'')});
Array.prototype.forEach.call(t.querySelectorAll('tbody tr'),function(tr){var i=0;Array.prototype.forEach.call(tr.children,function(td){if(td.tagName!=='TD')return;if(!td.hasAttribute('colspan')&&hs[i]&&td.getAttribute('data-l')!==hs[i])td.setAttribute('data-l',hs[i]);i+=+(td.getAttribute('colspan')||1)})})})}
function nk(root){Array.prototype.forEach.call(root.querySelectorAll('option'),function(o){if(o.value===NK&&o.textContent!==NT)o.textContent=NT});
var tw=document.createTreeWalker(root,NodeFilter.SHOW_TEXT,null),n,l=[];while((n=tw.nextNode()))if(n.nodeValue.indexOf(NK)>=0&&!(n.parentNode&&/^(SCRIPT|STYLE|TEXTAREA)$/.test(n.parentNode.tagName)))l.push(n);l.forEach(function(x){x.nodeValue=x.nodeValue.split(NK).join(NT)})}
['p-task','p-art','p-summary','p-sst','p-dpt','p-dpp'].forEach(function(id){var e=$(id);if(e)e.classList.add('mc')});
Array.prototype.forEach.call(document.querySelectorAll('[id^="tb-g-"]'),function(g){g.classList.add('mc-tb')});
var main=document.querySelector('main.wrap'),dlg=$('dlg'),pend=false;
function run(){pend=false;label(main);var sg=$('sh-g');if(sg){var hs=['อาทิตย์','จันทร์','อังคาร','พุธ','พฤหัสบดี','ศุกร์','เสาร์'];Array.prototype.forEach.call(sg.querySelectorAll('tbody tr'),function(tr){Array.prototype.forEach.call(tr.children,function(td,i){if(td.getAttribute('data-l')!==hs[i])td.setAttribute('data-l',hs[i])})})}nk(main);nk(dlg);awChips()}
function later(){if(!pend){pend=true;requestAnimationFrame(run)}}
new MutationObserver(later).observe(main,{childList:true,subtree:true});
new MutationObserver(later).observe(dlg,{childList:true,subtree:true});
/* ช่องกรอกในฟอร์ม: แสดง ยังไม่ระบุ แต่บันทึกลงชีตเป็นค่าเดิม */
new MutationObserver(function(){Array.prototype.forEach.call(dlg.querySelectorAll('input'),function(i){if(i.value===NK){i.value=NT;i.dataset.nk='1'}})}).observe(dlg,{childList:true});
dlg.addEventListener('click',function(e){var b=e.target.closest&&e.target.closest('button');if(!b)return;Array.prototype.forEach.call(dlg.querySelectorAll('input'),function(i){if(i.value.trim()===NT)i.value=NK})},true);
/* Artwork: ชิปสถานะ (มือถือ) ทำงานผ่าน dropdown เดิม */
var aw=$('aw-s'),box=document.createElement('div');box.className='chips aw-chips';box.setAttribute('role','group');box.setAttribute('aria-label','กรองสถานะ Artwork');
if(aw)aw.parentNode.insertBefore(box,aw.nextSibling);
var MQ=window.matchMedia('(max-width:760px)');
function awChips(){if(!aw)return;var s=aw.querySelector('select');var on=MQ.matches&&s;box.style.display=on?'':'none';aw.style.display=on?'none':'';if(!on)return;
var ms=$('aw-m')&&$('aw-m').querySelector('select'),fs=$('aw-f')&&$('aw-f').querySelector('select'),mv=ms?ms.value:'all',fv=fs?fs.value:'all';
var all=sched().filter(function(r){return (r.fm==='a'||r.fm==='p')&&(mv==='all'||mk(r)===mv)&&(fv==='all'||r.fm===fv)});
var sig=Array.prototype.map.call(s.options,function(o){return o.value}).join('|')+'#'+s.value+'#'+mv+fv+all.length+all.map(function(r){return r.st}).join();
if(box.dataset.sig===sig)return;box.dataset.sig=sig;box.innerHTML='';
Array.prototype.forEach.call(s.options,function(o){var c=o.value==='all'?all.length:all.filter(function(r){return r.st===o.value}).length;var b=document.createElement('button');b.type='button';b.className='f';b.textContent=(o.value==='all'?'ทั้งหมด':o.textContent)+' '+c;b.setAttribute('aria-pressed',String(s.value===o.value));
if(o.value==='ต้องทำ AW'&&c)b.style.cssText='border-color:var(--bad);'+(s.value===o.value?'background:var(--bad);color:#fff':'color:var(--bad)');
b.onclick=function(){s.value=o.value;s.dispatchEvent(new Event('change',{bubbles:true}))};box.appendChild(b)})}
MQ.addEventListener?MQ.addEventListener('change',run):MQ.addListener(run);
run()})();</script>
<script>
/* ---------- แพลนตัด: แตะเลขคลิป แล้วพิมพ์เลขคลิปอื่น เพื่อสลับวันตัด (เช่น #203 วันที่ 14 ⇄ #198 วันที่ 16) ---------- */
(function(){var st=document.createElement('style');st.textContent='#ep li b.swc{cursor:pointer;border:1px dashed var(--acc,#2f7fd0);border-radius:6px;padding:0 4px}#ep li.sw-on{flex-wrap:wrap}#ep li b.swc{align-self:flex-start}#ep .swp{flex-basis:100%;margin:6px 0 4px;padding:8px;border-radius:8px;background:#f3f8fd;border:1px solid #cfe0f1;font-size:.92em}#ep .swp input{width:90px;font:inherit;padding:4px 6px;margin-right:6px}#ep .swp .btn{margin:6px 6px 0 0}';document.head.appendChild(st);
function byCode(v){return S.P.filter(function(x){return String(x.code)===String(v)})[0]}
function open(li,r){var old=li.querySelector('.swp');if(old){old.remove();li.classList.remove('sw-on');return}Array.prototype.forEach.call(document.querySelectorAll('#ep .swp'),function(x){x.parentNode.classList.remove('sw-on');x.remove()});li.classList.add('sw-on');
var p=document.createElement('div');p.className='swp';p.innerHTML='เปลี่ยนคลิปที่ตัด '+esc(fw(r.ed))+' เป็นคลิปเลข <input inputmode="numeric" placeholder="เช่น 198"><div class="swi" style="margin-top:6px"></div><button type="button" class="btn sm pri" hidden>สลับ</button><button type="button" class="btn sm">ยกเลิก</button>';
li.appendChild(p);var inp=p.querySelector('input'),inf=p.querySelector('.swi'),bs=p.querySelectorAll('button'),ok=bs[0],cx=bs[1],o=null;cx.onclick=function(){p.remove();li.classList.remove('sw-on')};
inp.addEventListener('click',function(e){e.stopPropagation()});
inp.addEventListener('input',function(){var v=inp.value.trim().replace(/^#/,'');o=null;ok.hidden=true;inf.innerHTML='';if(!v)return;if(v===String(r.code)){inf.textContent='นี่คือคลิปเดิม';return}
var f=byCode(v);if(!f){inf.innerHTML='<span style="color:var(--bad)">ไม่พบคลิป #'+esc(v)+'</span>';return}o=f;
var w=[];if(f.d&&r.ed>f.d)w.push('#'+f.code+' จะตัดหลังวันลง ('+fw(f.d)+')');if(r.d&&f.ed&&f.ed>r.d)w.push('#'+r.code+' จะตัดหลังวันลง ('+fw(r.d)+')');
inf.innerHTML='<b>#'+esc(f.code)+' · '+esc(f.t)+'</b><br>#'+esc(f.code)+' → ตัด '+esc(fw(r.ed))+'<br>#'+esc(r.code)+' → '+(f.ed?'ตัด '+esc(fw(f.ed)):'<span style="color:var(--bad)">ไม่มีวันตัด (ออกจากแพลนตัด)</span>')+(w.length?'<br><span style="color:var(--bad)">⚠ '+w.map(esc).join(' · ')+'</span>':'');
ok.textContent='สลับ #'+r.code+' ⇄ #'+f.code;ok.hidden=false});
inp.addEventListener('keydown',function(e){if(e.key==='Enter'&&o)ok.click();if(e.key==='Escape')cx.click()});
ok.onclick=function(){if(!o)return;var a=r.ed;r.ed=o.ed||'';o.ed=a;changed()};inp.focus()}
function hook(){var ep=$('ep');if(!ep)return;Array.prototype.forEach.call(ep.querySelectorAll('li'),function(li){var b=li.querySelector('b');if(!b||b.dataset.sw)return;var m=/\d+/.exec(b.textContent),r=m&&byCode(m[0]);if(!r||!r.ed)return;
b.dataset.sw='1';b.classList.add('swc');b.title='แตะเพื่อเปลี่ยนเป็นคลิปอื่น';b.onclick=function(e){e.stopPropagation();open(li,r)}})}
var oDE2=drawEdit;drawEdit=function(){var x=oDE2.apply(this,arguments);hook();return x};hook();
var hd=document.querySelector('#ep');if(hd&&!document.getElementById('sw-tip')){var t=document.createElement('div');t.id='sw-tip';t.className='note';t.style.margin='4px 0 8px';t.textContent='แตะเลขคลิปในกรอบประ เพื่อเปลี่ยนเป็นคลิปอื่น (ใส่เลข แล้วสลับวันตัดให้)';hd.parentNode.insertBefore(t,hd)}})();
</script>
<script>
/* ---------- ปฏิทินตัด: ปุ่ม "เปลี่ยนคลิป" ในรายการวัน ใส่เลขคลิปเพื่อสลับวันตัด ---------- */
(function(){var st=document.createElement('style');st.textContent='#det .swp{margin:8px 0 2px;padding:8px;border-radius:8px;background:#f3f8fd;border:1px solid #cfe0f1;font-size:.92em}#det .swp input{width:90px;font:inherit;padding:4px 6px;margin-right:6px}#det .swp .btn{margin:6px 6px 0 0}';document.head.appendChild(st);
function byCode(v){return S.P.filter(function(x){return String(x.code)===String(v)})[0]}
function panel(host,r){var old=host.querySelector('.swp');if(old){old.remove();return}
var p=document.createElement('div');p.className='swp';p.innerHTML='เปลี่ยนคลิปที่ตัด '+esc(fw(r.ed))+' เป็นคลิปเลข <input inputmode="numeric" placeholder="เช่น 198"><div class="swi" style="margin-top:6px"></div><button type="button" class="btn sm pri" hidden>สลับ</button><button type="button" class="btn sm">ยกเลิก</button>';
host.appendChild(p);var inp=p.querySelector('input'),inf=p.querySelector('.swi'),bs=p.querySelectorAll('button'),ok=bs[0],cx=bs[1],o=null;cx.onclick=function(){p.remove()};
inp.addEventListener('input',function(){var v=inp.value.trim().replace(/^#/,'');o=null;ok.hidden=true;inf.innerHTML='';if(!v)return;if(v===String(r.code)){inf.textContent='นี่คือคลิปเดิม';return}
var f=byCode(v);if(!f){inf.innerHTML='<span style="color:var(--bad)">ไม่พบคลิป #'+esc(v)+'</span>';return}o=f;
var w=[];if(f.d&&r.ed>f.d)w.push('#'+f.code+' จะตัดหลังวันลง ('+fw(f.d)+')');if(r.d&&f.ed&&f.ed>r.d)w.push('#'+r.code+' จะตัดหลังวันลง ('+fw(r.d)+')');
inf.innerHTML='<b>#'+esc(f.code)+' · '+esc(f.t)+'</b><br>#'+esc(f.code)+' → ตัด '+esc(fw(r.ed))+'<br>#'+esc(r.code)+' → '+(f.ed?'ตัด '+esc(fw(f.ed)):'<span style="color:var(--bad)">ไม่มีวันตัด (ออกจากแพลนตัด)</span>')+(w.length?'<br><span style="color:var(--bad)">⚠ '+w.map(esc).join(' · ')+'</span>':'');
ok.textContent='สลับ #'+r.code+' ⇄ #'+f.code;ok.hidden=false});
inp.addEventListener('keydown',function(e){if(e.key==='Enter'&&o)ok.click();if(e.key==='Escape')cx.click()});
ok.onclick=function(){if(!o)return;var a=r.ed;r.ed=o.ed||'';o.ed=a;changed()};inp.focus()}
var oSMD=showModeDay;showModeDay=function(k){var x=oSMD.apply(this,arguments);if(calMode!=='edit')return x;var det=$('det');if(!det)return x;
Array.prototype.forEach.call(det.querySelectorAll('.item'),function(it){var d=it.firstElementChild,eb=it.querySelector('button');if(!d||!eb||it.dataset.sw)return;var m=/^\s*(\d+)\s*·/.exec(d.textContent),r=m&&byCode(m[1]);if(!r||r.ed!==k)return;
it.dataset.sw='1';var b=document.createElement('button');b.type='button';b.className='btn sm';b.style.cssText='margin:6px 0 0 6px';b.textContent='เปลี่ยนคลิป';b.onclick=function(){panel(it,r)};eb.parentNode.insertBefore(b,eb.nextSibling)});return x}})();
</script>
<script>
/* ---------- แพลนตัด + ปฏิทินตัด: ปุ่ม "เพิ่มคลิปที่จะตัด" (บรรทัดละคลิป รันเลขต่อจาก No. ล่าสุดในชีต จัดวันตัดวันละไม่เกิน 3) · ฟอร์มแก้คลิปมีปุ่มรันเลข ---------- */
(function(){var MAXD=3;
function ymd(d){return d.getFullYear()+'-'+two(d.getMonth()+1)+'-'+two(d.getDate())}
function addD(s,n){var d=pd(s);d.setDate(d.getDate()+n);return ymd(d)}
function today(){return ymd(new Date())}
function clean(l){return String(l||'').replace(/^\s*(?:[-•*]|\d+[.)])\s*/,'').replace(/^\s*(?:#?\d+\s+)?VDO\s+(?:DP|SS)\s*(?:\([^)]*\))?\s*x\s*/i,'').replace(/\s+/g,' ').trim()}
function norm(t){return clean(t).toLowerCase()}
function lines(v){return String(v||'').split(/\n/).map(clean).filter(Boolean)}
function maxCode(rows){var m=0;(rows||[]).forEach(function(t){var v=+String(t.n||'').trim();if(v>m)m=v});S.P.forEach(function(r){if(/^\d+$/.test(String(r.code||''))&&+r.code>m)m=+r.code});return m}
function getRows(){return fetch('/api/tasks',{cache:'no-store'}).then(function(r){return r.json()}).then(function(j){if(!j||!j.rows)throw 0;TK=j.rows;return j.rows})}
/* ความจุวันตัด: อาทิตย์/ไข่มุกหยุด = 0 · วันถ่ายของไข่มุก = 1 · วันปกติ = 3 */
function cap(k){if(pd(k).getDay()===0)return 0;if(S.O.some(function(x){return x.d===k&&!/ชิชา/.test(x.l||'')}))return 0;if(S.S.some(function(x){return x.d===k&&!x.cp}))return 1;return MAXD}
function plan(n,start,skip){var load={};S.P.forEach(function(r){if(skip&&skip.indexOf(r)>=0)return;if(r.ed&&!(r.st==='ยังไม่ถ่าย'&&!r.code))load[r.ed]=(load[r.ed]||0)+1});var out=[],k=start,g=0;
while(out.length<n&&g++<400){if((load[k]||0)<cap(k)){load[k]=(load[k]||0)+1;out.push(k)}else k=addD(k,1)}return out}
function rounds(){var t=today();return S.S.filter(function(s){return !s.cp&&s.d&&s.d<=addD(t,1)}).sort(function(a,b){return a.d<b.d?1:-1})}
function openAdd(day){var rs=rounds(),start=day||today();if(start<today()&&!day)start=today();
openDlg('<h3>เพิ่มคลิปที่จะตัด</h3><div class="fg">'+
'<div class="w"><label for="ae-t">คลิปใหม่ (บรรทัดละคลิป · ระบบให้เลขต่อจากเลขล่าสุดในชีต และลงแพลนตัดให้เอง)</label><textarea id="ae-t" rows="4" placeholder="เช่น&#10;รากฟันเทียมเจ็บไหม&#10;ทำรากฟันเทียมกี่วันเสร็จ"></textarea><div id="ae-u" style="display:flex;flex-wrap:wrap;gap:6px;margin-top:6px"></div></div>'+
'<div class="w"><label for="ae-q">หรือเลือกคลิปเก่ามาตัด / ย้ายวันตัด (ค้นด้วยเลขหรือชื่อ · ติ๊กได้หลายคลิป · คลิปที่มีวันตัดแล้วจะย้ายไปวันใหม่)</label><input id="ae-q" placeholder="ค้นหาเลขหรือชื่อคลิป"><div id="ae-o" style="max-height:200px;overflow-y:auto;border:1px solid var(--line);border-radius:8px;padding:6px 10px;margin-top:6px;background:var(--card)"><div class="dt-h">กำลังโหลด…</div></div></div>'+
'<div><label for="ae-sh">คลิปใหม่มาจาก</label><select id="ae-sh"><option value="">ส่วนกลาง DP (MKT) · ไม่ได้ถ่ายสาขา</option>'+rs.map(function(s){return '<option value="'+esc(s.c)+'">ถ่าย '+esc(fd(s.d))+' '+esc(s.bc||'')+(s.br?' · '+esc(s.br):'')+'</option>'}).join('')+'</select></div>'+
'<div><label for="ae-ed">เริ่มตัดวันที่</label><input type="date" id="ae-ed" value="'+esc(start)+'"></div>'+
'<div class="w"><div id="ae-p" class="dt-h" style="white-space:pre-line"></div></div></div>'+
'<div class="acts"><button class="btn pri" id="ae-ok">เพิ่มคลิป</button><button class="btn" id="ae-x">ยกเลิก</button></div>');
var ta=$('ae-t'),sh=$('ae-sh'),ed=$('ae-ed'),pv=$('ae-p'),ok=$('ae-ok'),un=$('ae-u'),oq=$('ae-q'),ol=$('ae-o'),rows=null,err='',busy=false,pick={};
/* เลือกวันถ่ายล่าสุดที่ผ่านมาแล้วไว้ก่อน */
var past=rs.filter(function(s){return s.d<=today()})[0];if(past)sh.value=past.c;
function sOf(){return S.S.filter(function(x){return x.c===sh.value})[0]}
function uncoded(){var c=sh.value;if(!c)return [];return S.P.filter(function(r){return r.sh===c&&!r.code&&r.fm!=='a'})}
function drawU(){var L=uncoded();un.innerHTML=L.length?'<span class="dt-h" style="width:100%">คลิปในรอบถ่ายนี้ที่ยังไม่มีเลข แตะเพื่อเพิ่ม:</span>':'';L.forEach(function(r){var b=document.createElement('button');b.type='button';b.className='btn sm';b.textContent='+ '+r.t;b.onclick=function(){var v=ta.value.replace(/\s+$/,'');if(lines(v).map(norm).indexOf(norm(r.t))<0)ta.value=(v?v+'\n':'')+r.t;prev()};un.appendChild(b)})}
/* คลิปเก่า: คลิปบนเว็บที่ยังไม่มีวันตัด + คลิปในชีต (อยู่ในคิว/กำลังตัด) ที่ยังไม่อยู่บนเว็บ */
var DONE=['โพสต์แล้ว','พร้อมโพสต์','ผ่านแล้ว','รอตรวจ'];
function bcOf(t){var m=/\(([^)]*)\)/.exec(String(t||''));return m?m[1].trim():''}
function tRow(n){if(!rows)return null;for(var i=0;i<rows.length;i++)if(String(rows[i].n).trim()===String(n))return rows[i];return null}
var TKS={'In Queue':'ยังไม่ตัด','Editing':'กำลังตัด','For Review':'รอตรวจ','Approved':'ผ่านแล้ว'};
function olds(){var out=[],seen={};
S.P.forEach(function(r){if(r.fm==='a')return;var c=String(r.code||'').trim();if(c&&!/^\d+$/.test(c)){var mm=/#\s*(\d+)/.exec(c);c=mm?mm[1]:''}
/* คลิปที่ยังไม่มีเลข: แสดงเฉพาะที่ยังไม่เสร็จ */
if(!c&&DONE.indexOf(r.st)>=0)return;if(c){if(seen[c])return;seen[c]=1}
var t=c?tRow(c):null,tg=[];if(r.ed)tg.push('ตัดอยู่แล้ว '+fd(r.ed));if(t&&t.p==='Posted')tg.push('โพสต์แล้ว');else if(t&&TKS[t.s]&&t.s!=='In Queue')tg.push(TKS[t.s]);else if(r.st&&r.st!=='ยังไม่ตัด')tg.push(r.st);
var s=S.S.filter(function(x){return x.c===r.sh})[0];out.push({k:'p:'+r.id,c:c,t:r.t,bc:s?s.bc||'':'',tag:tg.join(' · '),r:r})});
(rows||[]).forEach(function(t){var c=String(t.n||'').trim();if(!/^\d+$/.test(c)||seen[c])return;seen[c]=1;
out.push({k:'t:'+c,c:c,t:clean(t.t),bc:bcOf(t.t),tag:'จากชีต'+(t.p==='Posted'?' · โพสต์แล้ว':(TKS[t.s]&&t.s!=='In Queue'?' · '+TKS[t.s]:'')),row:t})});
out.sort(function(a,b){return (+b.c||0)-(+a.c||0)});return out}
var OL=[];
function drawO(){var q=oq.value.trim().toLowerCase().replace(/^#/,'');var L=OL.filter(function(o){return !q||(o.c+' '+o.t).toLowerCase().indexOf(q)>=0});
ol.innerHTML=L.length?L.slice(0,400).map(function(o){return '<label style="display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0"><input type="checkbox" value="'+esc(o.k)+'" style="width:auto;margin-top:4px"'+(pick[o.k]?' checked':'')+'><span>'+(o.c?'<b>#'+esc(o.c)+'</b> · ':'<span class="dt-h">(ยังไม่มีเลข)</span> ')+esc(o.t)+(o.bc?' <span class="dt-h">('+esc(o.bc)+')</span>':'')+(o.tag?' <span class="dt-h">· '+esc(o.tag)+'</span>':'')+'</span></label>'}).join(''):'<div class="dt-h">'+(OL.length?'ไม่พบคลิปที่ค้นหา':'ไม่มีคลิปเก่าที่รอตัด')+'</div>';
Array.prototype.forEach.call(ol.querySelectorAll('input'),function(x){x.onchange=function(){if(x.checked)pick[x.value]=1;else delete pick[x.value];prev()}})}
oq.oninput=drawO;
function picked(){return OL.filter(function(o){return pick[o.k]})}
/* รายการที่จะลงแพลนตัด: คลิปเก่าก่อน แล้วตามด้วยคลิปใหม่ */
function items(base){var n=base,s=sOf(),bc=s?(s.bc||'MKT'):'MKT',out=[];
picked().forEach(function(o){var c=o.c;if(!c&&n!=null){n++;c=String(n)}out.push({o:o,c:c,t:o.t,bc:o.bc||'MKT'})});
lines(ta.value).filter(function(t,i,a){return a.map(norm).indexOf(norm(t))===i}).forEach(function(t){var c='';if(n!=null){n++;c=String(n)}out.push({t:t,c:c,bc:bc})});return out}
function movers(it){return it.filter(function(x){return x.o&&x.o.r}).map(function(x){return x.o.r})}
function prev(){var it=items(rows?maxCode(rows):null);if(!it.length){pv.textContent=err;return}var ds=plan(it.length,ed.value||start,movers(it));
pv.textContent=(err?err+'\n':'')+it.map(function(x,i){return (x.c?'#'+x.c+' ':'')+'VDO DP ('+x.bc+') x  '+x.t+(x.o?(x.o.r&&x.o.r.ed?' (ย้ายจาก '+fd(x.o.r.ed)+')':' (คลิปเก่า)'):'')+' → ตัด '+(ds[i]?fw(ds[i]):'?')}).join('\n')+(ds.some(function(d){return d!==(ed.value||start)})?'\n(วันละไม่เกิน 3 คลิป ข้ามวันอาทิตย์และวันหยุดไข่มุก วันถ่ายตัดได้ 1 คลิป)':'')}
ta.oninput=prev;ed.onchange=prev;sh.onchange=function(){drawU();prev()};drawU();
getRows().then(function(r){rows=r;OL=olds();drawO();prev()}).catch(function(){err='ดึงเลขล่าสุดจากชีตไม่ได้';OL=olds();drawO();prev()});
$('ae-x').onclick=closeDlg;
ok.onclick=function(){if(!lines(ta.value).length&&!picked().length){ta.focus();ta.setAttribute('placeholder','ใส่ชื่อคลิป หรือติ๊กเลือกคลิปเก่าก่อน');return}if(busy)return;busy=true;ok.disabled=true;ok.textContent='กำลังเพิ่ม…';
getRows().then(function(r){rows=r;var c=sh.value,pool={};uncoded().forEach(function(x){pool[norm(x.t)]=x});
var it=items(maxCode(r)),ds=plan(it.length,ed.value||start,movers(it)),made=[];
it.forEach(function(y,i){var x;
if(y.o&&y.o.r){x=y.o.r;if(!/^\d+$/.test(String(x.code||'').trim()))x.code=y.c;if(!x.st||x.st==='ยังไม่ถ่าย')x.st='ยังไม่ตัด'}
else if(y.o){var s=S.S.filter(function(q){return q.c===c&&String(q.bc||'').toUpperCase()===String(y.o.bc).toUpperCase()})[0]||S.S.filter(function(q){return !q.cp&&q.d<=today()&&y.o.bc&&String(q.bc||'').toUpperCase()===String(y.o.bc).toUpperCase()}).sort(function(a,b){return a.d<b.d?1:-1})[0];
x={id:'n'+Date.now().toString(36)+'o'+i,d:'',t:y.t,f:'A',tr:'',ty:'',ch:'TikTok + FB',fm:'v',src:'queue',n:'',code:y.c,tk:y.c,sh:s?s.c:'',st:y.o.row.p==='Posted'?'โพสต์แล้ว':(TKS[y.o.row.s]||'ยังไม่ตัด')};S.P.push(x)}
else{x=pool[norm(y.t)];if(!x){x={id:'n'+Date.now().toString(36)+'e'+i,d:'',t:y.t,f:'A',tr:'',ty:'',ch:'TikTok + FB',fm:'v',src:'new',n:''};S.P.push(x)}x.t=y.t;x.code=y.c;x.sh=c;x.st='ยังไม่ตัด'}
x.ed=ds[i]||'';made.push(x)});
closeDlg();changed();if(made.length)setTimeout(function(){setSv('ลงแพลนตัดแล้ว '+made.length+' คลิป #'+made.map(function(x){return x.code}).join(', #'))},1500)})
.catch(function(){busy=false;ok.disabled=false;ok.textContent='เพิ่มคลิป';err='ดึงเลขล่าสุดจากชีตไม่ได้ ยังไม่ได้เพิ่มคลิป ลองกดอีกครั้ง';prev()})}}
window.openAddEdit=openAdd;
/* คลิปส่วนกลางที่ไม่ได้ถ่ายสาขา ใช้ชื่อ VDO DP (MKT) x */
function mkt(){var ep=$('ep');if(!ep)return;Array.prototype.forEach.call(ep.querySelectorAll('li span'),function(sp){var n=sp.firstChild;if(n&&n.nodeType===3&&/^VDO DP \(\s*\) x/.test(n.nodeValue))n.nodeValue=n.nodeValue.replace(/^VDO DP \(\s*\) x/,'VDO DP (MKT) x')})}
var oDE3=drawEdit;drawEdit=function(){var x=oDE3.apply(this,arguments);mkt();return x};mkt();
/* ปุ่มบนหน้าแพลนตัด */
var ep=$('ep');if(ep&&!$('ae-btn')){var bar=document.createElement('div');bar.style.cssText='display:flex;justify-content:flex-end;margin:4px 0 8px';var b=document.createElement('button');b.id='ae-btn';b.className='btn pri';b.textContent='+ เพิ่มคลิปที่จะตัด';b.onclick=function(){openAdd()};bar.appendChild(b);var tip=$('sw-tip')||ep;tip.parentNode.insertBefore(bar,tip)}
/* ปุ่มในรายการวันของปฏิทินตัด */
var oSMD=showModeDay;showModeDay=function(k){var x=oSMD.apply(this,arguments);if(calMode!=='edit')return x;var det=$('det');if(!det||det.querySelector('.ae-day'))return x;
var b=document.createElement('button');b.className='btn sm ae-day';b.style.marginTop='10px';b.textContent='+ เพิ่มคลิปตัดวันนี้';b.onclick=function(){openAdd(k)};det.appendChild(b);return x};
/* ฟอร์มแก้คลิป: ปุ่มรันเลขถัดไป */
var oEP=editPost;editPost=function(){var x=oEP.apply(this,arguments);var f=$('e-code');if(!f)return x;var lb=document.querySelector('label[for="e-code"]');if(lb)lb.textContent='เลขคลิป';
var w=document.createElement('div');w.style.cssText='display:flex;gap:6px';f.parentNode.insertBefore(w,f);w.appendChild(f);var b=document.createElement('button');b.type='button';b.className='btn sm';b.style.whiteSpace='nowrap';b.textContent='รันเลข';b.title='ใส่เลขถัดไปจากเลขล่าสุดในชีต';w.appendChild(b);
b.onclick=function(){b.disabled=true;b.textContent='…';getRows().then(function(r){f.value=String(maxCode(r)+1);var st=$('e-st');if(st&&st.value==='ยังไม่ถ่าย'&&$('e-ed')&&$('e-ed').value)st.value='ยังไม่ตัด';b.textContent='รันเลข';b.disabled=false}).catch(function(){b.textContent='ดึงเลขไม่ได้';b.disabled=false})};return x};
/* แพลนถ่าย: คลิปในรอบนี้ที่ยังไม่ลงแพลนตัด ติ๊กแล้วส่งเข้าแพลนตัด (ใส่ชื่อลงช่อง "คลิปที่ถ่ายได้จริง" ให้ ระบบให้เลขและวันตัดตอนบันทึก) */
var oES=editShoot;editShoot=function(c,day){var x=oES.apply(this,arguments);var got=$('s-got');if(!got||!c)return x;var s=S.S.filter(function(q){return q.c===c})[0];
var DN=['โพสต์แล้ว','พร้อมโพสต์','ผ่านแล้ว','รอตรวจ'],L=S.P.filter(function(r){return r.sh===c&&r.fm!=='a'&&!r.code&&DN.indexOf(r.st)<0});if(!L.length)return x;
var on=s&&s.d&&s.d<=today()&&!s.cp,w=document.createElement('div');w.id='s-todo';w.style.cssText='margin-top:6px;padding:8px 10px;border:1px dashed var(--line);border-radius:8px;background:var(--card)';
w.innerHTML='<div class="dt-h" style="margin-bottom:4px">คลิปในรอบนี้ที่ยังไม่ลงแพลนตัด · ติ๊กคลิปที่ถ่ายแล้ว กดบันทึกแล้วระบบให้เลขและลงแพลนตัดให้</div>'+L.map(function(r,i){return '<label style="display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0"><input type="checkbox" data-i="'+i+'" style="width:auto;margin-top:4px"'+(on?' checked':'')+'><span>'+esc(r.t)+(r.ed?' <span class="dt-h">· เดิมตัด '+esc(fd(r.ed))+'</span>':'')+'</span></label>'}).join('');
got.parentNode.insertBefore(w,got.nextSibling);
function sync(){var cur=lines(got.value),keep=cur.filter(function(t){return !L.some(function(r){return norm(r.t)===norm(t)})});
Array.prototype.forEach.call(w.querySelectorAll('input'),function(b){if(b.checked)keep.push(L[+b.dataset.i].t)});got.value=keep.join('\n');got.dispatchEvent(new Event('input'))}
Array.prototype.forEach.call(w.querySelectorAll('input'),function(b){b.onchange=sync});if(on)setTimeout(sync,0);return x};
/* ปฏิทินตัด: แสดงวันถ่ายทุกวันจากแพลนถ่ายเสมอ แม้วันนั้นมีคลิปตัด (แถบเหลืองซ้าย + ป้าย "ถ่าย สาขา") · รอบที่เป็นแพลนชิชาอย่างเดียวขึ้น (ชิชา) */
var oDC=drawCal;drawCal=function(){var x=oDC.apply(this,arguments);if(calMode!=='edit')return x;var cal=$('cal');if(!cal)return x;var y=0,m=0;
Array.prototype.forEach.call(cal.children,function(el){if(el.classList.contains('cm')){var p=el.textContent.trim().split(' ');m=MNAME.indexOf(p[0])+1;y=+p[1];return}
if(!el.classList.contains('cg')||!m)return;Array.prototype.forEach.call(el.querySelectorAll('button.cd'),function(b){var sp=b.querySelector('span');if(!sp)return;var k=y+'-'+two(m)+'-'+two(+sp.textContent);
var ss=S.S.filter(function(q){return q.d===k});if(!ss.length)return;var lab='ถ่าย '+ss.map(function(q){return (q.bc||'')+(q.cp?' (ชิชา)':'')}).join(', ');
var tg=Array.prototype.filter.call(b.querySelectorAll('.tg'),function(t){return t.textContent.trim()==='ถ่าย'})[0];
if(tg){tg.textContent=lab;return}var t=document.createElement('span');t.className='tg';t.style.color='#8a6d00';t.textContent=lab;sp.insertAdjacentElement('afterend',t);b.style.boxShadow='inset 4px 0 0 var(--warn)'})});return x};
if(typeof calMode!=='undefined'&&calMode==='edit')drawCal();
})();
</script>
