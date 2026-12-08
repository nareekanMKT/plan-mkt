const SCRIPT_URL = ''; // set after Apps Script deploy
const KEY = 'dp-7c1f9a4e2b6d8305';
const H = {'content-type':'application/json','cache-control':'no-store'};
export async function onRequestGet(){
  if(!SCRIPT_URL) return new Response(JSON.stringify({error:'not configured'}),{status:503,headers:H});
  const r = await fetch(SCRIPT_URL+'?key='+KEY,{redirect:'follow'});
  return new Response(await r.text(),{status:r.ok?200:502,headers:H});
}
export async function onRequestPost({request}){
  if(!SCRIPT_URL) return new Response(JSON.stringify({error:'not configured'}),{status:503,headers:H});
  let b; try{ b = await request.json(); }catch(e){ return new Response(JSON.stringify({error:'bad json'}),{status:400,headers:H}); }
  b.key = KEY;
  const r = await fetch(SCRIPT_URL,{method:'POST',headers:{'content-type':'text/plain'},body:JSON.stringify(b),redirect:'follow'});
  return new Response(await r.text(),{status:r.ok?200:502,headers:H});
}
