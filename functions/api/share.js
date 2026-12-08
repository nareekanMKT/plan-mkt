const SCRIPT_URL = 'https://script.google.com/macros/s/AKfycbxnyucOdzqDkrCCYsK56T6Tfph31XEAvb1tD6gcVvB02_VxrLMuoWn4G0Kxgx1gruKXUQ/exec'; // set after Apps Script deploy
const KEY = 'sh-4b8e2d7a91c3f650';
const H = {'content-type':'application/json','cache-control':'no-store'};
export async function onRequestGet({request}){
  if(!SCRIPT_URL) return new Response(JSON.stringify({error:'not configured'}),{status:503,headers:H});
  const q = new URL(request.url).search.replace(/^\?/,'');
  const r = await fetch(SCRIPT_URL+'?key='+KEY+(q?'&'+q:''),{redirect:'follow'});
  return new Response(await r.text(),{status:r.ok?200:502,headers:H});
}
export async function onRequestPost({request}){
  if(!SCRIPT_URL) return new Response(JSON.stringify({error:'not configured'}),{status:503,headers:H});
  let b; try{ b = await request.json(); }catch(e){ return new Response(JSON.stringify({error:'bad json'}),{status:400,headers:H}); }
  b.key = KEY;
  const r = await fetch(SCRIPT_URL,{method:'POST',headers:{'content-type':'text/plain'},body:JSON.stringify(b),redirect:'follow'});
  return new Response(await r.text(),{status:r.ok?200:502,headers:H});
}

