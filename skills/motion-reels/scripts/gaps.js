// Lists frames where no scene element is clearly visible (max opacity < 0.6).
// Usage: node gaps.js reel.html [".card,#big"]
const { chromium } = require('playwright');const path=require('path');
(async()=>{const sel=process.argv[3]||'.card';const b=await chromium.launch();const pg=await b.newPage({viewport:{width:1080,height:1920}});
await pg.goto('file://'+path.resolve(process.argv[2])+'?capture');
const r=await pg.evaluate(sel=>{const out=[];for(let f=0;f<DURATION*30;f++){const t=f/30;render(t);
 const m=Math.max(0,...[...document.querySelectorAll(sel)].map(e=>+e.style.opacity||0));
 if(m<.6)out.push(t.toFixed(2)+':'+m.toFixed(2));}return out;},sel);
console.log(r.join(' ')||'no gaps');await b.close();})();
