const {chromium}=require('playwright');const fs=require('fs');
const D='/home/user/dukkani-design/',F=__dirname+'/npm/node_modules/@fontsource/ibm-plex-sans-arabic/files/ibm-plex-sans-arabic-';
(async()=>{const b=await chromium.launch();
let css='';for(const w of [300,400,500,700])for(const s of ['arabic','latin'])css+=`@font-face{font-family:App;font-weight:${w==700?'700 900':w};src:url(data:font/woff2;base64,${fs.readFileSync(F+s+'-'+w+'-normal.woff2').toString('base64')});unicode-range:${s=='arabic'?'U+0600-06FF,U+200C-200E,U+FB50-FEFF':'U+0000-00FF,U+2000-200B,U+2010-22FF'}}`;
for(const [id,w,h] of JSON.parse(fs.readFileSync(__dirname+'/jobs.json'))){
const p=await b.newPage({viewport:{width:Math.ceil(w),height:Math.ceil(h)}});
await p.goto('file://'+D+'html/'+id+'.html');await p.addStyleTag({content:css});await p.evaluate(()=>document.fonts.ready);await p.waitForTimeout(200);
await p.screenshot({path:D+'screenshots/from-data/'+id+'.png'});await p.close()}
await b.close()})()
