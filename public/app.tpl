<!DOCTYPE html>
<html lang="th"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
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
<!DOCTYPE html>
<html lang="th"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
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
</head>
<body>
<header class="top"><div class="wrap">
<div class="brand"><b>MKT DP</b><span>แพลนคอนเทนต์การตลาด</span><span id="sv" aria-live="polite"></span></div>
<nav class="nav" id="nav" aria-label="หน้าทำงาน">
<button data-p="ideas"><i>1</i>คิดคอนเทนต์</button>
<button data-p="summary"><i>2</i>สรุปคอนเทนต์</button>
<button data-p="shoot"><i>3</i>แพลนถ่าย</button>
<button data-p="edit"><i>4</i>แพลนตัด</button>
<button data-p="calendar"><i>5</i>ปฏิทิน</button>
</nav>
</div></header>
<main class="wrap">

<section class="page" id="p-ideas" aria-labelledby="h-ideas">
<h2 id="h-ideas">คิดคอนเทนต์</h2>
<p class="lead">คิดไอเดียเพิ่ม แก้ หรือลบได้เลย ไอเดียที่ใส่วันแล้วจะเข้าไปอยู่ในหน้าสรุปคอนเทนต์และปฏิทินโดยอัตโนมัติ</p>
<div class="bar-r"><button class="btn pri" id="add-idea">เพิ่มไอเดีย</button></div>
<div class="tiles" id="ft"></div>
<div class="chips" id="fs" role="group" aria-label="กรองตามที่มา"></div>
<div class="chips" id="fr" role="group" aria-label="กรองตามทรีตเมนต์"></div>
<div class="grid" id="ig"></div>
<div class="sec"><h3>ห้ามซ้ำ</h3><span>ลงไปแล้ว เช็กจากชีตบันทึกโพสต์ถึง 7 ธ.ค. และคิวไข่มุก ไม่ได้เปิดเพจจริง</span></div>
<div class="note"><ul id="dup"></ul><div class="add"><input id="dup-in" placeholder="เพิ่มหัวข้อที่เคยลงแล้ว" aria-label="เพิ่มหัวข้อที่เคยลงแล้ว"><button class="btn" id="dup-add">เพิ่ม</button></div></div>
</section>

<section class="page" id="p-summary" aria-labelledby="h-summary">
<h2 id="h-summary">สรุปคอนเทนต์</h2>
<p class="lead">ทุกโพสต์ที่ใส่วันแล้ว เรียงตามวัน กดแก้ไขที่ท้ายแถวเพื่อเปลี่ยนวัน หัวข้อ Funnel หรือสถานะ</p>
<div class="bar-r"><button class="btn pri" id="add-post">เพิ่มโพสต์</button></div>
<div class="tiles" id="st"></div>
<div class="chips" id="sf" role="group" aria-label="กรอง Funnel"></div>
<div class="chips" id="sr" role="group" aria-label="กรองทรีตเมนต์"></div>
<div class="chips" id="sm" role="group" aria-label="กรองรูปแบบ"></div>
<div class="tw"><table><thead><tr><th>วัน</th><th>หัวข้อ</th><th>Funnel</th><th>ทรีตเมนต์</th><th>รูปแบบ</th><th>ช่องทาง</th><th>สถานะ</th><th></th></tr></thead><tbody id="tb"></tbody></table></div>
</section>

<section class="page" id="p-shoot" aria-labelledby="h-shoot">
<h2 id="h-shoot">แพลนถ่าย</h2>
<p class="lead">ไข่มุกเป็นทั้งคนถ่ายและคนตัด จึงไม่ตัดในวันถ่าย และตัดวันละไม่เกิน 3 คลิป ถ่ายอาทิตย์ละ 2–3 วัน เลขคลิปต่อจาก 181 ชื่อคลิปตามรูปแบบ VDO DP (สาขา) x ชื่อคอนเทนต์ รหัสสาขา: RS รังสิต, WG เวสต์เกต, RM รามอินทรา, PH พหลโยธิน</p>
<div class="bar-r"><button class="btn pri" id="add-shoot">เพิ่มวันถ่าย</button></div>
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

<section class="page" id="p-calendar" aria-labelledby="h-calendar">
<h2 id="h-calendar">ปฏิทิน</h2>
<p class="lead">สลับดูได้ 3 แบบ: ปฏิทินโพสต์ ปฏิทินถ่าย ปฏิทินตัด กดที่วันเพื่อดูรายละเอียดและแก้ไขของวันนั้น</p>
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
var iS='all',iT='all',sF='all',sT='all',sM='all',curDay=null,calMode='post';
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
function tiles(el,rows){el.innerHTML='';['A','C','V'].forEach(function(f){var n=rows.filter(function(r){return r.f===f}).length;var d=document.createElement('div');d.className='tile';d.innerHTML='<div class="bar" style="background:'+colr(f)+'"></div><div class="n">'+n+'</div><div class="l">'+FN[f]+'</div><div class="l">'+FD[f]+'</div>';el.appendChild(d)})}

function drawIdeas(){tiles($('ft'),S.P);var g=$('ig');g.innerHTML='';
var rows=S.P.filter(function(r){return (iS==='all'||r.src===iS)&&(iT==='all'||r.tr===iT)});
rows.sort(function(a,b){return (a.d||'9')<(b.d||'9')?-1:1});
rows.forEach(function(r){var d=document.createElement('div');d.className='idea';
d.innerHTML='<div class="t">'+esc(r.t)+'</div><div class="row">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span><span class="tag">'+esc(SRC[r.src]||r.src)+'</span>'+fmt(r.fm)+'</div>'+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'')+'<div class="when"><span class="'+(r.d?'':'tag un')+'">'+(r.d?'โพสต์ '+fw(r.d)+(r.code?' · '+esc(r.code):''):'ยังไม่จัดวัน')+'</span><button class="btn sm">'+(r.d?'แก้ไข':'แก้ไข / ใส่วัน')+'</button></div>';
d.querySelector('button').onclick=function(){editPost(r.id)};g.appendChild(d)});
if(!g.children.length)g.innerHTML='<div class="note">ไม่มีไอเดียที่ตรงกับตัวกรอง</div>'}

function drawSum(){var rows=sched();tiles($('st'),rows);
var t=$('st'),x=document.createElement('div');x.className='tile';x.innerHTML='<div class="n">'+rows.length+'</div><div class="l">โพสต์ในแผน</div><div class="l">'+rows.filter(function(r){return r.fm==='p'}).length+' โพสต์เป็นคลิปคู่ Artwork</div>';t.appendChild(x);
var tb=$('tb');tb.innerHTML='';
rows.filter(function(r){return (sF==='all'||r.f===sF)&&(sT==='all'||r.tr===sT)&&(sM==='all'||r.fm===sM)}).forEach(function(r){var tr=document.createElement('tr');
tr.innerHTML='<td class="d">'+fw(r.d)+'</td><td>'+esc(r.t)+(r.n?'<span class="sub">'+esc(r.n)+'</span>':'')+'</td><td>'+pill(r.f)+'</td><td>'+esc(r.tr)+'</td><td>'+fmt(r.fm)+'</td><td>'+esc(r.ch)+'</td><td class="st'+(r.st==='รอเช็กคิว'?' warn':'')+'">'+esc(r.st)+'</td><td><button class="btn sm">แก้ไข</button></td>';
tr.querySelector('button').onclick=function(){editPost(r.id)};tb.appendChild(tr)})}

function edMap(){var m={};S.P.forEach(function(r){if(r.d&&r.ed)(m[r.ed]=m[r.ed]||[]).push(r)});return m}
function drawShoot(){var sg=$('sg');sg.innerHTML='';
S.S.slice().sort(function(a,b){return a.d<b.d?-1:1}).forEach(function(s){
var clips=S.P.filter(function(r){return r.sh===s.c}).sort(function(a,b){return (+a.code||0)-(+b.code||0)});
var eds={};clips.forEach(function(r){if(r.ed)eds[r.ed]=1});
var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ถ่ายครั้งที่ '+esc(String(s.c).replace('T',''))+' · '+fw(s.d)+'</span><span class="meta">'+esc(s.br)+' ('+esc(s.bc||'-')+')</span></header><div class="meta">'+esc(s.who)+'</div><ol>'+(clips.map(function(r){return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s.bc||'')+') x '+esc(r.t)+'<small>'+(r.d?'ลง '+fw(r.d):'ยังไม่จัดวัน')+'</small></span></li>'}).join('')||'<li class="dt-h">ยังไม่มีคลิป กดแก้ไขเพื่อเลือกคลิป</li>')+'</ol><div class="ed"><span>'+clips.length+' คลิป · ตัด '+(Object.keys(eds).sort().map(fd).join(', ')||'ยังไม่กำหนด')+'<br>'+esc(s.n)+'</span><button class="btn sm">แก้ไข</button></div>';
c.querySelector('button').onclick=function(){editShoot(s.c)};sg.appendChild(c)});
var E=edMap(),ld=$('ld');ld.innerHTML='';
Object.keys(E).sort().forEach(function(k){var n=E[k].length,b='';for(var i=0;i<n;i++)b+='<i'+(i>=3?' class="x"':'')+'></i>';ld.innerHTML+='<div class="lr"><span>'+fd(k)+'</span><span class="b">'+b+'</span><span class="c">'+n+'</span></div>'});
listUl('ob',S.O.slice().sort(function(a,b){return a.d<b.d?-1:1}),function(o){return fd(o.d)+' '+esc(o.l)},function(i,o){S.O.splice(S.O.indexOf(o),1);changed()});
listUl('cq',S.Q,function(x){return esc(x)},function(i){S.Q.splice(i,1);changed()})}
function listUl(id,arr,lab,del){var ul=$(id);ul.innerHTML='';arr.forEach(function(x,i){var li=document.createElement('li');li.innerHTML='<span>'+lab(x)+'</span><button type="button">ลบ</button>';li.querySelector('button').onclick=function(){del(i,x)};ul.appendChild(li)})}

function drawCal(){var calEl=$('cal');calEl.innerHTML='';
$('lg1').innerHTML='<span><i style="background:var(--aw)"></i>Awareness</span><span><i style="background:var(--co)"></i>Consideration</span><span><i style="background:var(--cv)"></i>Conversion</span><span>ไอคอนมุมขวา = รูปแบบ · เทา = วันที่ไข่มุกหยุดหรือติดงาน</span>';if(calMode==='shoot')$('lg1').innerHTML='<span>เหลือง = วันถ่าย ตัวอักษรคือรหัสสาขา ตามด้วยจำนวนคลิป</span><span>เทา = ไข่มุกหยุดหรือติดงานอื่น</span>';if(calMode==='edit')$('lg1').innerHTML='<span>ฟ้า = วันที่ไข่มุกตัดต่อ เลขหลัง # คือเลขคลิป</span><span>กรอบแดง = เกิน 3 คลิปต่อวัน</span><span>เหลือง = วันถ่าย (ไม่ตัด)</span>';
var byD={};sched().forEach(function(r){(byD[r.d]=byD[r.d]||[]).push(r)});
var E=edMap(),SH={};S.S.forEach(function(s){SH[s.d]=s});var OF={};S.O.forEach(function(o){OF[o.d]=o.l});
var MS=[['ธันวาคม 2026',2026,11,2],['มกราคม 2027',2027,0,5]];
MS.forEach(function(m){var t=document.createElement('div');t.className='cm';t.textContent=m[0];calEl.appendChild(t);
var g=document.createElement('div');g.className='cg';
WD.forEach(function(w){var h=document.createElement('div');h.className='ch';h.textContent=w;g.appendChild(h)});
for(var i=0;i<m[3];i++){var e=document.createElement('div');e.className='cd e';g.appendChild(e)}
var dim=new Date(m[1],m[2]+1,0).getDate();
for(var d=1;d<=dim;d++){(function(d){var k=m[1]+'-'+two(m[2]+1)+'-'+two(d),rs=byD[k],r=rs&&rs[0];
var b=document.createElement('button');b.className='cd';b.setAttribute('aria-pressed',String(curDay===k));
var inner='';if(calMode==='post'){inner=(r?'<span class="ic">'+ic(r.fm)+'</span><span class="tg">'+(rs.length>1?rs.length+' โพสต์':esc(r.ch))+'</span><span class="bar" style="background:'+colr(r.f)+'"></span>':'');if(OF[k])b.classList.add('of')}else if(calMode==='shoot'){if(SH[k]){b.classList.add('sh');var sc=S.P.filter(function(x){return x.sh===SH[k].c}).length;inner='<span class="tg">'+esc(SH[k].bc||'')+'</span><span class="tg">'+sc+' คลิป</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}else{var ec=E[k];if(ec){b.classList.add(ec.length>3?'ov':'ed');inner='<span class="tg">ตัด '+ec.length+' คลิป</span><span class="tg">#'+ec.map(function(x){return x.code}).join(',')+'</span>'}else if(SH[k]){b.classList.add('sh');inner='<span class="tg">ถ่าย</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}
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
function showDay(k){if(calMode!=='post'){showModeDay(k);return}var det=$('det'),rs=sched().filter(function(r){return r.d===k}),E=edMap(),notes=[];
S.S.forEach(function(s){if(s.d===k)notes.push('วันถ่ายครั้งที่ '+String(s.c).replace('T','')+' · '+s.br+' ('+(s.bc||'-')+')')});
if(E[k])notes.push('ไข่มุกตัด: '+E[k].map(function(x){return x.code||x.t}).join(', '));
S.O.forEach(function(o){if(o.d===k)notes.push(o.l)});
det.innerHTML='<div class="dd">'+fw(k)+'</div>';
rs.forEach(function(r){var it=document.createElement('div');it.className='item';
it.innerHTML='<div>'+esc(r.t)+'</div><div class="row" style="display:flex;gap:6px;flex-wrap:wrap;margin:6px 0;align-items:center">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span>'+fmt(r.fm)+'<span class="tag">'+esc(r.ch)+'</span><span class="tag">'+esc(r.st)+'</span><button class="btn sm">แก้ไข</button></div>'+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'');
it.querySelector('button').onclick=function(){editPost(r.id)};det.appendChild(it)});
if(!rs.length){var p=document.createElement('div');p.className='dt-h';p.textContent='ไม่มีโพสต์วันนี้';det.appendChild(p)}
if(notes.length){var n=document.createElement('div');n.className='dt-h';n.style.marginTop='8px';n.textContent=notes.join(' · ');det.appendChild(n)}
var a=document.createElement('button');a.className='btn sm';a.style.marginTop='10px';a.textContent='เพิ่มโพสต์วันนี้';a.onclick=function(){editPost(null,k)};det.appendChild(a)}

function drawEdit(){var E=edMap(),ep=$('ep');ep.innerHTML='';var ks=Object.keys(E).sort();
if(!ks.length){ep.innerHTML='<div class="note">ยังไม่มีคลิปที่กำหนดวันตัด</div>';return}
ks.forEach(function(k){var rs=E[k].slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)});var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ตัด '+fw(k)+'</span><span class="meta" style="'+(rs.length>3?'color:var(--bad)':'')+'">'+rs.length+' คลิป</span></header><ol>'+rs.map(function(r){var s=S.S.filter(function(x){return x.c===r.sh})[0];return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s?s.bc||'':'')+') x '+esc(r.t)+'<small>'+(s?'ถ่าย '+fw(s.d)+' · ':'')+'ลง '+fw(r.d)+'</small></span></li>'}).join('')+'</ol>';ep.appendChild(c)})}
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
'<div><label for="e-code">เลขคลิป (ต่อจาก 181)</label><input id="e-code" value="'+esc(r.code)+'"></div>'+'<div><label for="e-sh">วันถ่าย</label><select id="e-sh"><option value="">ไม่ต้องถ่าย</option>'+opts(S.S.map(function(x){return [x.c,'ครั้งที่ '+String(x.c).replace('T','')+' · '+fd(x.d)+' '+(x.bc||'')]}),r.sh||'',1)+'</select></div>'+
'<div><label for="e-ed">วันตัดต่อ</label><input type="date" id="e-ed" value="'+esc(r.ed)+'"></div>'+
'<div><label for="e-st">สถานะ</label><select id="e-st">'+opts(STS,r.st)+'</select></div>'+
'<div class="w"><label for="e-src">ที่มา</label><select id="e-src">'+opts(Object.keys(SRC).map(function(k){return [k,SRC[k]]}),r.src,1)+'</select></div>'+
'<div class="w"><label for="e-n">โน้ต</label><textarea id="e-n" rows="2">'+esc(r.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="e-ok">บันทึก</button><button class="btn" id="e-cx">ยกเลิก</button><span class="sp"></span>'+(id?'<button class="btn bad" id="e-del">ลบ</button>':'')+'</div>');
$('e-cx').onclick=closeDlg;
$('e-ok').onclick=function(){var t=$('e-t').value.trim();if(!t){$('e-t').focus();$('e-t').setAttribute('placeholder','ใส่หัวข้อก่อน');return}
var o=id?r:{id:'n'+Date.now().toString(36)};
o.t=t;o.d=$('e-d').value;o.f=$('e-f').value;o.tr=$('e-tr').value;o.fm=$('e-fm').value;o.ty=$('e-ty').value.trim();o.ch=$('e-ch').value;o.code=$('e-code').value.trim();o.sh=$('e-sh').value;o.ed=$('e-ed').value;o.st=$('e-st').value;o.src=$('e-src').value;o.n=$('e-n').value.trim();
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
'<div class="w"><label>คลิปที่ถ่ายในวันนี้ (ติ๊กเลือกได้หลายคลิป)</label><div id="s-cl" style="max-height:180px;overflow-y:auto;border:1px solid var(--line);border-radius:8px;padding:6px 10px;background:var(--card)">'+S.P.filter(function(r){return r.fm!=='a'&&r.d}).sort(function(a,b){return (+a.code||0)-(+b.code||0)||(a.d<b.d?-1:1)}).map(function(r){return '<label style="display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0"><input type="checkbox" class="sck" value="'+esc(r.id)+'" style="width:auto;margin-top:5px"'+(r.sh===s.c?' checked':'')+'><span>'+esc(r.code?r.code+' · ':'')+esc(r.t)+'</span></label>'}).join('')+'</div></div>'+
'<div class="w"><label for="s-n">โน้ต</label><textarea id="s-n" rows="2">'+esc(s.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="s-ok">บันทึก</button><button class="btn" id="s-cx">ยกเลิก</button><span class="sp"></span>'+(c?'<button class="btn bad" id="s-del">ลบ</button>':'')+'</div>');
$('s-cx').onclick=closeDlg;
$('s-ok').onclick=function(){var d=$('s-d').value;if(!d){$('s-d').focus();return}
var o=c?s:{};o.c=s.c;o.bc=$('s-bc').value.trim().toUpperCase();o.d=d;o.br=$('s-br').value.trim();o.who=$('s-who').value.trim();o.n=$('s-n').value.trim();
var ck={};Array.prototype.forEach.call(document.querySelectorAll('.sck'),function(x){ck[x.value]=x.checked});S.P.forEach(function(r){if(ck[r.id])r.sh=s.c;else if(r.sh===s.c&&ck.hasOwnProperty(r.id))r.sh=''});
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

chips($('fs'),[['all','ที่มาทั้งหมด']].concat(Object.keys(SRC).map(function(k){return [k,SRC[k]]})),function(){return iS},function(v){iS=v;drawIdeas()});
chips($('fr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return iT},function(v){iT=v;drawIdeas()});
chips($('sf'),[['all','Funnel ทั้งหมด'],['A','Awareness'],['C','Consideration'],['V','Conversion']],function(){return sF},function(v){sF=v;drawSum()});
chips($('sr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return sT},function(v){sT=v;drawSum()});
chips($('sm'),[['all','รูปแบบทั้งหมด'],['v','คลิป'],['a','Artwork'],['p','คลิป + Artwork']],function(){return sM},function(v){sM=v;drawSum()});
chips($('cmode'),[['post','ปฏิทินโพสต์'],['shoot','ปฏิทินถ่าย'],['edit','ปฏิทินตัด']],function(){return calMode},function(v){calMode=v;drawCal()});
drawAll();

var pages=['ideas','summary','shoot','edit','calendar'];
function show(){var h=(location.hash||'').replace('#','');if(pages.indexOf(h)<0)h='ideas';
pages.forEach(function(p){$('p-'+p).classList.toggle('on',p===h)});
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){if(b.dataset.p===h)b.setAttribute('aria-current','page');else b.removeAttribute('aria-current')})}
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){b.onclick=function(){location.hash=b.dataset.p;window.scrollTo(0,0)}});
window.addEventListener('hashchange',show);show();
</script>
</body></html>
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
</head>
<body>
<header class="top"><div class="wrap">
<div class="brand"><b>MKT DP</b><span>แพลนคอนเทนต์คริสต์มาส–ปีใหม่ · โพสต์ 8 ธ.ค. ถึง 15 ม.ค. · ถ่ายวันสุดท้าย 28 ธ.ค.</span><span id="sv" aria-live="polite"></span></div>
<nav class="nav" id="nav" aria-label="หน้าทำงาน">
<button data-p="ideas"><i>1</i>คิดคอนเทนต์</button>
<button data-p="summary"><i>2</i>สรุปคอนเทนต์</button>
<button data-p="shoot"><i>3</i>แพลนถ่าย</button>
<button data-p="edit"><i>4</i>แพลนตัด</button>
<button data-p="calendar"><i>5</i>ปฏิทิน</button>
</nav>
</div></header>
<main class="wrap">

<section class="page" id="p-ideas" aria-labelledby="h-ideas">
<h2 id="h-ideas">คิดคอนเทนต์</h2>
<p class="lead">คิดไอเดียเพิ่ม แก้ หรือลบได้เลย ไอเดียที่ใส่วันแล้วจะเข้าไปอยู่ในหน้าสรุปคอนเทนต์และปฏิทินโดยอัตโนมัติ</p>
<div class="bar-r"><button class="btn pri" id="add-idea">เพิ่มไอเดีย</button></div>
<div class="tiles" id="ft"></div>
<div class="chips" id="fs" role="group" aria-label="กรองตามที่มา"></div>
<div class="chips" id="fr" role="group" aria-label="กรองตามทรีตเมนต์"></div>
<div class="grid" id="ig"></div>
<div class="sec"><h3>ห้ามซ้ำ</h3><span>ลงไปแล้ว เช็กจากชีตบันทึกโพสต์ถึง 7 ธ.ค. และคิวไข่มุก ไม่ได้เปิดเพจจริง</span></div>
<div class="note"><ul id="dup"></ul><div class="add"><input id="dup-in" placeholder="เพิ่มหัวข้อที่เคยลงแล้ว" aria-label="เพิ่มหัวข้อที่เคยลงแล้ว"><button class="btn" id="dup-add">เพิ่ม</button></div></div>
</section>

<section class="page" id="p-summary" aria-labelledby="h-summary">
<h2 id="h-summary">สรุปคอนเทนต์</h2>
<p class="lead">ทุกโพสต์ที่ใส่วันแล้ว เรียงตามวัน กดแก้ไขที่ท้ายแถวเพื่อเปลี่ยนวัน หัวข้อ Funnel หรือสถานะ</p>
<div class="bar-r"><button class="btn pri" id="add-post">เพิ่มโพสต์</button></div>
<div class="tiles" id="st"></div>
<div class="chips" id="sf" role="group" aria-label="กรอง Funnel"></div>
<div class="chips" id="sr" role="group" aria-label="กรองทรีตเมนต์"></div>
<div class="chips" id="sm" role="group" aria-label="กรองรูปแบบ"></div>
<div class="tw"><table><thead><tr><th>วัน</th><th>หัวข้อ</th><th>Funnel</th><th>ทรีตเมนต์</th><th>รูปแบบ</th><th>ช่องทาง</th><th>สถานะ</th><th></th></tr></thead><tbody id="tb"></tbody></table></div>
</section>

<section class="page" id="p-shoot" aria-labelledby="h-shoot">
<h2 id="h-shoot">แพลนถ่าย</h2>
<p class="lead">ไข่มุกเป็นทั้งคนถ่ายและคนตัด จึงไม่ตัดในวันถ่าย และตัดวันละไม่เกิน 3 คลิป ถ่ายอาทิตย์ละ 2–3 วัน เลขคลิปต่อจาก 181 ชื่อคลิปตามรูปแบบ VDO DP (สาขา) x ชื่อคอนเทนต์ รหัสสาขา: RS รังสิต, WG เวสต์เกต, RM รามอินทรา, PH พหลโยธิน</p>
<div class="bar-r"><button class="btn pri" id="add-shoot">เพิ่มวันถ่าย</button></div>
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

<section class="page" id="p-calendar" aria-labelledby="h-calendar">
<h2 id="h-calendar">ปฏิทิน</h2>
<p class="lead">สลับดูได้ 3 แบบ: ปฏิทินโพสต์ ปฏิทินถ่าย ปฏิทินตัด กดที่วันเพื่อดูรายละเอียดและแก้ไขของวันนั้น</p>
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
var iS='all',iT='all',sF='all',sT='all',sM='all',curDay=null,calMode='post';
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
function tiles(el,rows){el.innerHTML='';['A','C','V'].forEach(function(f){var n=rows.filter(function(r){return r.f===f}).length;var d=document.createElement('div');d.className='tile';d.innerHTML='<div class="bar" style="background:'+colr(f)+'"></div><div class="n">'+n+'</div><div class="l">'+FN[f]+'</div><div class="l">'+FD[f]+'</div>';el.appendChild(d)})}

function drawIdeas(){tiles($('ft'),S.P);var g=$('ig');g.innerHTML='';
var rows=S.P.filter(function(r){return (iS==='all'||r.src===iS)&&(iT==='all'||r.tr===iT)});
rows.sort(function(a,b){return (a.d||'9')<(b.d||'9')?-1:1});
rows.forEach(function(r){var d=document.createElement('div');d.className='idea';
d.innerHTML='<div class="t">'+esc(r.t)+'</div><div class="row">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span><span class="tag">'+esc(SRC[r.src]||r.src)+'</span>'+fmt(r.fm)+'</div>'+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'')+'<div class="when"><span class="'+(r.d?'':'tag un')+'">'+(r.d?'โพสต์ '+fw(r.d)+(r.code?' · '+esc(r.code):''):'ยังไม่จัดวัน')+'</span><button class="btn sm">'+(r.d?'แก้ไข':'แก้ไข / ใส่วัน')+'</button></div>';
d.querySelector('button').onclick=function(){editPost(r.id)};g.appendChild(d)});
if(!g.children.length)g.innerHTML='<div class="note">ไม่มีไอเดียที่ตรงกับตัวกรอง</div>'}

function drawSum(){var rows=sched();tiles($('st'),rows);
var t=$('st'),x=document.createElement('div');x.className='tile';x.innerHTML='<div class="n">'+rows.length+'</div><div class="l">โพสต์ในแผน</div><div class="l">'+rows.filter(function(r){return r.fm==='p'}).length+' โพสต์เป็นคลิปคู่ Artwork</div>';t.appendChild(x);
var tb=$('tb');tb.innerHTML='';
rows.filter(function(r){return (sF==='all'||r.f===sF)&&(sT==='all'||r.tr===sT)&&(sM==='all'||r.fm===sM)}).forEach(function(r){var tr=document.createElement('tr');
tr.innerHTML='<td class="d">'+fw(r.d)+'</td><td>'+esc(r.t)+(r.n?'<span class="sub">'+esc(r.n)+'</span>':'')+'</td><td>'+pill(r.f)+'</td><td>'+esc(r.tr)+'</td><td>'+fmt(r.fm)+'</td><td>'+esc(r.ch)+'</td><td class="st'+(r.st==='รอเช็กคิว'?' warn':'')+'">'+esc(r.st)+'</td><td><button class="btn sm">แก้ไข</button></td>';
tr.querySelector('button').onclick=function(){editPost(r.id)};tb.appendChild(tr)})}

function edMap(){var m={};S.P.forEach(function(r){if(r.d&&r.ed)(m[r.ed]=m[r.ed]||[]).push(r)});return m}
function drawShoot(){var sg=$('sg');sg.innerHTML='';
S.S.slice().sort(function(a,b){return a.d<b.d?-1:1}).forEach(function(s){
var clips=S.P.filter(function(r){return r.sh===s.c}).sort(function(a,b){return (+a.code||0)-(+b.code||0)});
var eds={};clips.forEach(function(r){if(r.ed)eds[r.ed]=1});
var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ถ่ายครั้งที่ '+esc(String(s.c).replace('T',''))+' · '+fw(s.d)+'</span><span class="meta">'+esc(s.br)+' ('+esc(s.bc||'-')+')</span></header><div class="meta">'+esc(s.who)+'</div><ol>'+(clips.map(function(r){return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s.bc||'')+') x '+esc(r.t)+'<small>'+(r.d?'ลง '+fw(r.d):'ยังไม่จัดวัน')+'</small></span></li>'}).join('')||'<li class="dt-h">ยังไม่มีคลิป กดแก้ไขเพื่อเลือกคลิป</li>')+'</ol><div class="ed"><span>'+clips.length+' คลิป · ตัด '+(Object.keys(eds).sort().map(fd).join(', ')||'ยังไม่กำหนด')+'<br>'+esc(s.n)+'</span><button class="btn sm">แก้ไข</button></div>';
c.querySelector('button').onclick=function(){editShoot(s.c)};sg.appendChild(c)});
var E=edMap(),ld=$('ld');ld.innerHTML='';
Object.keys(E).sort().forEach(function(k){var n=E[k].length,b='';for(var i=0;i<n;i++)b+='<i'+(i>=3?' class="x"':'')+'></i>';ld.innerHTML+='<div class="lr"><span>'+fd(k)+'</span><span class="b">'+b+'</span><span class="c">'+n+'</span></div>'});
listUl('ob',S.O.slice().sort(function(a,b){return a.d<b.d?-1:1}),function(o){return fd(o.d)+' '+esc(o.l)},function(i,o){S.O.splice(S.O.indexOf(o),1);changed()});
listUl('cq',S.Q,function(x){return esc(x)},function(i){S.Q.splice(i,1);changed()})}
function listUl(id,arr,lab,del){var ul=$(id);ul.innerHTML='';arr.forEach(function(x,i){var li=document.createElement('li');li.innerHTML='<span>'+lab(x)+'</span><button type="button">ลบ</button>';li.querySelector('button').onclick=function(){del(i,x)};ul.appendChild(li)})}

function drawCal(){var calEl=$('cal');calEl.innerHTML='';
$('lg1').innerHTML='<span><i style="background:var(--aw)"></i>Awareness</span><span><i style="background:var(--co)"></i>Consideration</span><span><i style="background:var(--cv)"></i>Conversion</span><span>ไอคอนมุมขวา = รูปแบบ · เทา = วันที่ไข่มุกหยุดหรือติดงาน</span>';if(calMode==='shoot')$('lg1').innerHTML='<span>เหลือง = วันถ่าย ตัวอักษรคือรหัสสาขา ตามด้วยจำนวนคลิป</span><span>เทา = ไข่มุกหยุดหรือติดงานอื่น</span>';if(calMode==='edit')$('lg1').innerHTML='<span>ฟ้า = วันที่ไข่มุกตัดต่อ เลขหลัง # คือเลขคลิป</span><span>กรอบแดง = เกิน 3 คลิปต่อวัน</span><span>เหลือง = วันถ่าย (ไม่ตัด)</span>';
var byD={};sched().forEach(function(r){(byD[r.d]=byD[r.d]||[]).push(r)});
var E=edMap(),SH={};S.S.forEach(function(s){SH[s.d]=s});var OF={};S.O.forEach(function(o){OF[o.d]=o.l});
var MS=[['ธันวาคม 2026',2026,11,2],['มกราคม 2027',2027,0,5]];
MS.forEach(function(m){var t=document.createElement('div');t.className='cm';t.textContent=m[0];calEl.appendChild(t);
var g=document.createElement('div');g.className='cg';
WD.forEach(function(w){var h=document.createElement('div');h.className='ch';h.textContent=w;g.appendChild(h)});
for(var i=0;i<m[3];i++){var e=document.createElement('div');e.className='cd e';g.appendChild(e)}
var dim=new Date(m[1],m[2]+1,0).getDate();
for(var d=1;d<=dim;d++){(function(d){var k=m[1]+'-'+two(m[2]+1)+'-'+two(d),rs=byD[k],r=rs&&rs[0];
var b=document.createElement('button');b.className='cd';b.setAttribute('aria-pressed',String(curDay===k));
var inner='';if(calMode==='post'){inner=(r?'<span class="ic">'+ic(r.fm)+'</span><span class="tg">'+(rs.length>1?rs.length+' โพสต์':esc(r.ch))+'</span><span class="bar" style="background:'+colr(r.f)+'"></span>':'');if(OF[k])b.classList.add('of')}else if(calMode==='shoot'){if(SH[k]){b.classList.add('sh');var sc=S.P.filter(function(x){return x.sh===SH[k].c}).length;inner='<span class="tg">'+esc(SH[k].bc||'')+'</span><span class="tg">'+sc+' คลิป</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}else{var ec=E[k];if(ec){b.classList.add(ec.length>3?'ov':'ed');inner='<span class="tg">ตัด '+ec.length+' คลิป</span><span class="tg">#'+ec.map(function(x){return x.code}).join(',')+'</span>'}else if(SH[k]){b.classList.add('sh');inner='<span class="tg">ถ่าย</span>'}else if(OF[k]){b.classList.add('of');inner='<span class="tg">หยุด</span>'}}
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
function showDay(k){if(calMode!=='post'){showModeDay(k);return}var det=$('det'),rs=sched().filter(function(r){return r.d===k}),E=edMap(),notes=[];
S.S.forEach(function(s){if(s.d===k)notes.push('วันถ่ายครั้งที่ '+String(s.c).replace('T','')+' · '+s.br+' ('+(s.bc||'-')+')')});
if(E[k])notes.push('ไข่มุกตัด: '+E[k].map(function(x){return x.code||x.t}).join(', '));
S.O.forEach(function(o){if(o.d===k)notes.push(o.l)});
det.innerHTML='<div class="dd">'+fw(k)+'</div>';
rs.forEach(function(r){var it=document.createElement('div');it.className='item';
it.innerHTML='<div>'+esc(r.t)+'</div><div class="row" style="display:flex;gap:6px;flex-wrap:wrap;margin:6px 0;align-items:center">'+pill(r.f)+'<span class="tag">'+esc(r.tr)+'</span>'+fmt(r.fm)+'<span class="tag">'+esc(r.ch)+'</span><span class="tag">'+esc(r.st)+'</span><button class="btn sm">แก้ไข</button></div>'+(r.n?'<div class="dt-h">'+esc(r.n)+'</div>':'');
it.querySelector('button').onclick=function(){editPost(r.id)};det.appendChild(it)});
if(!rs.length){var p=document.createElement('div');p.className='dt-h';p.textContent='ไม่มีโพสต์วันนี้';det.appendChild(p)}
if(notes.length){var n=document.createElement('div');n.className='dt-h';n.style.marginTop='8px';n.textContent=notes.join(' · ');det.appendChild(n)}
var a=document.createElement('button');a.className='btn sm';a.style.marginTop='10px';a.textContent='เพิ่มโพสต์วันนี้';a.onclick=function(){editPost(null,k)};det.appendChild(a)}

function drawEdit(){var E=edMap(),ep=$('ep');ep.innerHTML='';var ks=Object.keys(E).sort();
if(!ks.length){ep.innerHTML='<div class="note">ยังไม่มีคลิปที่กำหนดวันตัด</div>';return}
ks.forEach(function(k){var rs=E[k].slice().sort(function(a,b){return (+a.code||0)-(+b.code||0)});var c=document.createElement('div');c.className='sc';
c.innerHTML='<header><span class="code">ตัด '+fw(k)+'</span><span class="meta" style="'+(rs.length>3?'color:var(--bad)':'')+'">'+rs.length+' คลิป</span></header><ol>'+rs.map(function(r){var s=S.S.filter(function(x){return x.c===r.sh})[0];return '<li><b>'+esc(r.code)+'</b><span>VDO DP ('+esc(s?s.bc||'':'')+') x '+esc(r.t)+'<small>'+(s?'ถ่าย '+fw(s.d)+' · ':'')+'ลง '+fw(r.d)+'</small></span></li>'}).join('')+'</ol>';ep.appendChild(c)})}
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
'<div><label for="e-code">เลขคลิป (ต่อจาก 181)</label><input id="e-code" value="'+esc(r.code)+'"></div>'+'<div><label for="e-sh">วันถ่าย</label><select id="e-sh"><option value="">ไม่ต้องถ่าย</option>'+opts(S.S.map(function(x){return [x.c,'ครั้งที่ '+String(x.c).replace('T','')+' · '+fd(x.d)+' '+(x.bc||'')]}),r.sh||'',1)+'</select></div>'+
'<div><label for="e-ed">วันตัดต่อ</label><input type="date" id="e-ed" value="'+esc(r.ed)+'"></div>'+
'<div><label for="e-st">สถานะ</label><select id="e-st">'+opts(STS,r.st)+'</select></div>'+
'<div class="w"><label for="e-src">ที่มา</label><select id="e-src">'+opts(Object.keys(SRC).map(function(k){return [k,SRC[k]]}),r.src,1)+'</select></div>'+
'<div class="w"><label for="e-n">โน้ต</label><textarea id="e-n" rows="2">'+esc(r.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="e-ok">บันทึก</button><button class="btn" id="e-cx">ยกเลิก</button><span class="sp"></span>'+(id?'<button class="btn bad" id="e-del">ลบ</button>':'')+'</div>');
$('e-cx').onclick=closeDlg;
$('e-ok').onclick=function(){var t=$('e-t').value.trim();if(!t){$('e-t').focus();$('e-t').setAttribute('placeholder','ใส่หัวข้อก่อน');return}
var o=id?r:{id:'n'+Date.now().toString(36)};
o.t=t;o.d=$('e-d').value;o.f=$('e-f').value;o.tr=$('e-tr').value;o.fm=$('e-fm').value;o.ty=$('e-ty').value.trim();o.ch=$('e-ch').value;o.code=$('e-code').value.trim();o.sh=$('e-sh').value;o.ed=$('e-ed').value;o.st=$('e-st').value;o.src=$('e-src').value;o.n=$('e-n').value.trim();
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
'<div class="w"><label>คลิปที่ถ่ายในวันนี้ (ติ๊กเลือกได้หลายคลิป)</label><div id="s-cl" style="max-height:180px;overflow-y:auto;border:1px solid var(--line);border-radius:8px;padding:6px 10px;background:var(--card)">'+S.P.filter(function(r){return r.fm!=='a'&&r.d}).sort(function(a,b){return (+a.code||0)-(+b.code||0)||(a.d<b.d?-1:1)}).map(function(r){return '<label style="display:flex;gap:8px;align-items:flex-start;font-size:13px;color:var(--ink);padding:2px 0"><input type="checkbox" class="sck" value="'+esc(r.id)+'" style="width:auto;margin-top:5px"'+(r.sh===s.c?' checked':'')+'><span>'+esc(r.code?r.code+' · ':'')+esc(r.t)+'</span></label>'}).join('')+'</div></div>'+
'<div class="w"><label for="s-n">โน้ต</label><textarea id="s-n" rows="2">'+esc(s.n)+'</textarea></div></div>'+
'<div class="acts"><button class="btn pri" id="s-ok">บันทึก</button><button class="btn" id="s-cx">ยกเลิก</button><span class="sp"></span>'+(c?'<button class="btn bad" id="s-del">ลบ</button>':'')+'</div>');
$('s-cx').onclick=closeDlg;
$('s-ok').onclick=function(){var d=$('s-d').value;if(!d){$('s-d').focus();return}
var o=c?s:{};o.c=s.c;o.bc=$('s-bc').value.trim().toUpperCase();o.d=d;o.br=$('s-br').value.trim();o.who=$('s-who').value.trim();o.n=$('s-n').value.trim();
var ck={};Array.prototype.forEach.call(document.querySelectorAll('.sck'),function(x){ck[x.value]=x.checked});S.P.forEach(function(r){if(ck[r.id])r.sh=s.c;else if(r.sh===s.c&&ck.hasOwnProperty(r.id))r.sh=''});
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

chips($('fs'),[['all','ที่มาทั้งหมด']].concat(Object.keys(SRC).map(function(k){return [k,SRC[k]]})),function(){return iS},function(v){iS=v;drawIdeas()});
chips($('fr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return iT},function(v){iT=v;drawIdeas()});
chips($('sf'),[['all','Funnel ทั้งหมด'],['A','Awareness'],['C','Consideration'],['V','Conversion']],function(){return sF},function(v){sF=v;drawSum()});
chips($('sr'),[['all','ทรีตเมนต์ทั้งหมด']].concat(TR.map(function(t){return [t,t]})),function(){return sT},function(v){sT=v;drawSum()});
chips($('sm'),[['all','รูปแบบทั้งหมด'],['v','คลิป'],['a','Artwork'],['p','คลิป + Artwork']],function(){return sM},function(v){sM=v;drawSum()});
chips($('cmode'),[['post','ปฏิทินโพสต์'],['shoot','ปฏิทินถ่าย'],['edit','ปฏิทินตัด']],function(){return calMode},function(v){calMode=v;drawCal()});
drawAll();

var pages=['ideas','summary','shoot','edit','calendar'];
function show(){var h=(location.hash||'').replace('#','');if(pages.indexOf(h)<0)h='ideas';
pages.forEach(function(p){$('p-'+p).classList.toggle('on',p===h)});
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){if(b.dataset.p===h)b.setAttribute('aria-current','page');else b.removeAttribute('aria-current')})}
Array.prototype.forEach.call(document.querySelectorAll('#nav button'),function(b){b.onclick=function(){location.hash=b.dataset.p;window.scrollTo(0,0)}});
window.addEventListener('hashchange',show);show();
</script>
</body></html>
