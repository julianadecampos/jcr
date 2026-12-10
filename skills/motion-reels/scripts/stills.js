const { chromium } = require('playwright');const path=require('path');
(async()=>{const [input,out,...ts]=process.argv.slice(2);
const b=await chromium.launch();const pg=await b.newPage({viewport:{width:1080,height:1920}});
pg.on('pageerror',e=>console.log('ERR',e.message));
await pg.goto('file://'+path.resolve(input)+'?capture');await pg.evaluate(()=>document.fonts.ready);
for(const t of ts){await pg.evaluate(t=>render(+t),t);await pg.screenshot({path:`${out}/s_${t}.png`});}
await b.close();})();
