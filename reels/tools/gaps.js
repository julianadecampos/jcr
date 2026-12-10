const { chromium } = require('playwright');const path=require('path');
(async()=>{const b=await chromium.launch();const pg=await b.newPage({viewport:{width:1080,height:1920}});
await pg.goto('file://'+path.resolve(process.argv[2])+'?capture');
const r=await pg.evaluate(()=>{let worst=[1,0];for(let f=0;f<900;f++){const t=f/30;render(t);
 const m=Math.max(...[...document.querySelectorAll('.scene')].map(e=>+e.style.opacity));
 if(m<worst[0])worst=[m,t];}return worst;});
console.log('lowest max scene opacity',r[0].toFixed(3),'at t=',r[1].toFixed(2));await b.close();})();
