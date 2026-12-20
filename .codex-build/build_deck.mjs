import fs from 'node:fs/promises';
import path from 'node:path';
import { Presentation, PresentationFile } from '@oai/artifact-tool';
import sharp from 'sharp';
import { pathToFileURL } from 'node:url';

const ROOT = 'D:/e_commerce_app';
const BUILD = path.join(ROOT, '.codex-build');
const SKILL = 'C:/Users/C.m/.codex/plugins/cache/openai-primary-runtime/presentations/26.1130.10127/skills/presentations';
const OUT = path.join(ROOT, 'output', 'PRIME_App_Overview_AllScreens_iPhone18ProMax.pptx');
const C = {
  bg: '#070B14', bg2: '#0D1422', panel: '#101B2B', panel2: '#142237',
  line: '#25364C', ink: '#F3F7FC', muted: '#9AA9BD', teal: '#42E7DB',
  blue: '#4B72FF', purple: '#A783FF', amber: '#FFBF66', green: '#6BE3AA',
};

const { resolvePresentationFont, makeSpeakerNotesParagraphs, finalizePresentation } = await import(pathToFileURL(path.join(SKILL, 'container_tools/artifact_tool_utils.mjs')).href);
const FONT = resolvePresentationFont();
const ppt = Presentation.create({ slideSize: { width: 1280, height: 720 } });

function shape(slide, name, x, y, w, h, fill='none', radius='rounded-lg', lineFill='none', lineWidth=0) {
  const geometry = radius === 'rect' ? 'rect' : radius === 'textbox' ? 'textbox' : radius === 'ellipse' ? 'ellipse' : 'roundRect';
  return slide.shapes.add({ geometry, name, position: { left:x, top:y, width:w, height:h }, fill,
    line: { style:'solid', fill:lineFill, width:lineWidth }, ...(geometry === 'roundRect' ? { borderRadius: radius } : {}) });
}
function text(slide, name, value, x, y, w, h, size, color=C.ink, weight=false, opts={}) {
  const s = shape(slide, name, x,y,w,h,'none','textbox');
  s.text = value;
  s.text.style = { fontFamily:FONT, fontSize:`${size}pt`, color, bold:weight, ...(opts.italic ? {italic:true}:{}), ...(opts.alignment ? {alignment:opts.alignment}: {}) };
  return s;
}
function bar(slide, x,y,w,color,h=3) { shape(slide,'accent-rule',x,y,w,h,color,'rect'); }
function dot(slide,x,y,r,color){ shape(slide,'marker',x-r,y-r,r*2,r*2,color,'ellipse'); }
function base(title, kicker, page) {
  const slide=ppt.slides.add(); slide.background.fill=C.bg;
  text(slide,'section-label',kicker.toUpperCase(),72,38,620,20,10,C.teal,true);
  text(slide,'Title',title,72,72,1120,54,32,C.ink,true);
  shape(slide,'footer-rule',72,666,1136,1,C.line,'rect');
  text(slide,'footer-brand','PRIME',72,678,150,18,10,C.muted,true);
  text(slide,'page-number',String(page).padStart(2,'0'),1168,678,40,18,10,C.muted,false,{alignment:'right'});
  return slide;
}
function notes(slide, sources, cues=[]) { slide.speakerNotes.text=makeSpeakerNotesParagraphs({cues,sources}); }
function iconNumber(slide, n, x, y, color=C.teal) {
  shape(slide,`step-${n}`,x,y,42,42,C.panel2,'ellipse');
  text(slide,`step-${n}-label`,String(n).padStart(2,'0'),x,y+10,42,21,12,color,true,{alignment:'center'});
}

// Prepare a clean, readable crop of the supplied full-page mobile frame.
await fs.mkdir(path.join(BUILD,'assets'),{recursive:true});
const sourcePath=path.join(BUILD,'assets','prime_home.png');
const cropMeta=await sharp(sourcePath).metadata();
const cropHeight=Math.min(1200,cropMeta.height);
await sharp(sourcePath).extract({left:0,top:0,width:cropMeta.width,height:cropHeight}).png().toFile(path.join(BUILD,'assets','prime_cover_crop.png'));
const coverBytes=await fs.readFile(path.join(BUILD,'assets','prime_cover_crop.png'));
const coverAB=coverBytes.buffer.slice(coverBytes.byteOffset,coverBytes.byteOffset+coverBytes.byteLength);

// 1. Cover
{
  const s=ppt.slides.add(); s.background.fill=C.bg;
  // Quiet color field behind the device.
  shape(s,'cover-glow',818,46,374,624,'#0D1B2A','rounded-3xl');
  shape(s,'cover-glow-accent',794,112,4,492,C.teal,'rect');
  text(s,'cover-kicker','FLUTTER APPLICATION',72,90,500,24,11,C.teal,true);
  text(s,'cover-title','PRIME',72,156,650,78,54,C.ink,true);
  text(s,'cover-subtitle','E-commerce app overview',76,251,630,42,24,C.teal,true);
  text(s,'cover-description','A product concept for curated shopping, clear offers, and easy product discovery.',76,318,610,90,19,C.muted,false);
  bar(s,76,440,82,C.teal,4);
  text(s,'cover-stack','FLUTTER  /  DIO  /  CUBIT',76,464,550,25,13,C.ink,true);
  text(s,'cover-reference','Updated PRIME home design',76,608,520,20,12,C.muted,false);
  // Device frame and the Figma screen as supplied.
  shape(s,'phone-frame',850,28,286,664,'#171A20','rounded-3xl',C.line,1.2);
  shape(s,'phone-screen',860,38,266,644,'#0A1020','rounded-2xl');
  s.images.add({blob:coverAB,contentType:'image/png',alt:'PRIME dark storefront design inside an iPhone 18 Pro Max mockup',fit:'contain',position:{left:890,top:54,width:206,height:618},geometry:'roundRect',borderRadius:'rounded-xl'});
  // Dynamic Island and side controls identify the current Pro Max silhouette.
  shape(s,'dynamic-island',966,45,54,13,'#03060B','rounded-full');
  shape(s,'volume-up',846,150,4,45,'#525760','rounded-full');
  shape(s,'volume-down',846,207,4,45,'#525760','rounded-full');
  shape(s,'action-button',846,92,4,28,'#525760','rounded-full');
  shape(s,'camera-control',1136,180,4,68,'#525760','rounded-full');
  text(s,'device-label','iPhone 18 Pro Max',882,659,224,16,8,C.muted,false,{alignment:'center'});
  notes(s,['Figma: https://www.figma.com/design/X7pAM9zgWy9YJlK48C0Xn5/Prime--Copy-?node-id=0-1']);
}

// 2. Storefront design
{
  const s=base('A storefront built for product discovery','PRODUCT EXPERIENCE',2);
  text(s,'subtitle','The updated home design brings the next useful choice into view',72,134,1000,30,17,C.muted);
  // A single editorial layout: one feature column and a structured list.
  shape(s,'feature-panel',72,196,364,405,C.panel,'rounded-2xl');
  text(s,'feature-number','01',100,228,96,58,38,C.teal,true);
  text(s,'feature-head','Start with the offer',100,305,292,34,20,C.ink,true);
  text(s,'feature-copy','A seasonal hero sets the focus with product imagery, a discount, and a clear shop action.',100,351,292,92,16,C.muted);
  bar(s,100,486,236,C.line,1);
  text(s,'feature-note','Dark interface with bright product accents',100,514,286,44,13,C.muted);
  const rows=[
    ['01','Search','Search bar stays at the top of the shopping screen',C.teal],
    ['02','Categories','Six departments make browsing easy to scan',C.blue],
    ['03','Offers','Discount cards call out the price and product',C.amber],
    ['04','Featured items','Product names, ratings, and prices create useful detail',C.purple],
  ];
  let y=203;
  for(const [n,h,d,col] of rows){
    iconNumber(s,n,484,y+5,col);
    text(s,`row-${n}-head`,h,552,y,276,30,18,C.ink,true);
    text(s,`row-${n}-copy`,d,552,y+35,566,45,15,C.muted);
    if(n!=='04') bar(s,552,y+91,610,C.line,1);
    y+=100;
  }
  notes(s,['Figma: PRIME — Home (Dark), node 4:1887, supplied by the user']);
}

// 3. Shopping journey
{
  const s=base('A clear path from search to saved items','SHOPPING JOURNEY',3);
  text(s,'subtitle','Each step connects to an element already visible in the home design',72,134,1080,30,17,C.muted);
  const steps=[
    {n:'01',title:'Search',desc:'Look up a product',color:C.teal},
    {n:'02',title:'Browse',desc:'Explore categories',color:C.blue},
    {n:'03',title:'Compare',desc:'Review offers and prices',color:C.amber},
    {n:'04',title:'Save',desc:'Keep items for later',color:C.purple},
  ];
  bar(s,174,320,912,C.line,2);
  let x=148;
  for(const p of steps){
    dot(s,x+46,321,11,p.color);
    shape(s,`journey-${p.n}`,x,258,92,92,C.panel2,'ellipse',C.line,1);
    text(s,`journey-num-${p.n}`,p.n,x,286,92,28,15,p.color,true,{alignment:'center'});
    text(s,`journey-title-${p.n}`,p.title,x-38,390,168,30,20,C.ink,true,{alignment:'center'});
    text(s,`journey-desc-${p.n}`,p.desc,x-60,435,212,50,15,C.muted,false,{alignment:'center'});
    x+=312;
  }
  shape(s,'journey-footer',72,540,1136,64,C.panel,'rounded-xl');
  text(s,'journey-footer-text','Home  /  Browse  /  Saved  /  Account',104,558,1040,30,15,C.teal,true,{alignment:'center'});
  notes(s,['Figma: PRIME — Home (Dark), node 4:1887. The screen shows search, categories, offers, favorites, and bottom navigation.']);
}

// 4. Architecture
{
  const s=base('The codebase separates UI, domain, and data','FLUTTER ARCHITECTURE',4);
  text(s,'subtitle','Feature code sits on shared layers for state, business rules, and API access',72,134,1080,30,17,C.muted);
  const layers=[
    {y:198,label:'PRESENTATION',title:'Screens & shared widgets',detail:'Login, register, commerce UI',accent:C.teal},
    {y:286,label:'STATE',title:'Cubit',detail:'Screen state and user actions',accent:C.blue},
    {y:374,label:'DOMAIN',title:'Entities, repositories, use cases',detail:'Business rules and contracts',accent:C.purple},
    {y:462,label:'DATA',title:'Models, mappers, data sources',detail:'Remote data and local preferences',accent:C.amber},
  ];
  for(const l of layers){
    shape(s,`layer-${l.label}`,102,l.y,886,70,C.panel,'rounded-xl');
    shape(s,`layer-accent-${l.label}`,102,l.y,5,70,l.accent,'rect');
    text(s,`layer-label-${l.label}`,l.label,128,l.y+12,178,18,10,l.accent,true);
    text(s,`layer-title-${l.label}`,l.title,128,l.y+34,470,26,17,C.ink,true);
    text(s,`layer-detail-${l.label}`,l.detail,614,l.y+25,340,25,13,C.muted,false);
  }
  // API and local storage endpoints beside the data layer.
  shape(s,'service-panel',1018,198,190,334,C.panel2,'rounded-2xl');
  text(s,'service-label','SERVICES',1042,224,144,18,10,C.teal,true);
  text(s,'service-dio','Dio',1042,265,144,32,21,C.ink,true);
  text(s,'service-api','REST API',1042,304,144,23,13,C.muted);
  bar(s,1042,347,138,C.line,1);
  text(s,'service-prefs','Shared\nPreferences',1042,376,145,55,16,C.ink,true);
  text(s,'service-local','Local storage',1042,443,145,20,12,C.muted);
  // The dependency link is represented with a clean, editable connector band.
  shape(s,'service-link',988,493,30,2,C.teal,'rect');
  text(s,'architecture-foot','Dio shown in the requested presentation stack',102,574,886,24,12,C.muted);
  notes(s,['Project structure: lib/features, lib/domain, and lib/data','Network setup: lib/core/network/api_client.dart and lib/core/network/api_constants.dart','Dependency list: pubspec.yaml'],['Architecture groups the current project layers for presentation.']);
}

// 5. Package stack and closing
{
  const s=base('The stack supports the full shopping experience','PACKAGES & TOOLING',5);
  text(s,'subtitle','Core dependencies grouped by the job they handle',72,134,1020,30,17,C.muted);
  const groups=[
    {x:72,y:198,w:528,h:182,title:'Interface & state',color:C.teal,items:['flutter_bloc','flutter_screenutil','google_fonts','cupertino_icons']},
    {x:632,y:198,w:576,h:182,title:'Networking',color:C.blue,items:['dio','pretty_dio_logger','connectivity_plus','logger']},
    {x:72,y:410,w:528,h:192,title:'Data & dependency injection',color:C.purple,items:['get_it','injectable','flutter_injections','json_annotation','shared_preferences']},
    {x:632,y:410,w:576,h:192,title:'Experience & developer tools',color:C.amber,items:['fluttertoast','flutter_native_splash','build_runner','json_serializable','injectable_generator','flutter_test','flutter_lints']},
  ];
  for(const g of groups){
    shape(s,`package-group-${g.title}`,g.x,g.y,g.w,g.h,C.panel,'rounded-xl');
    shape(s,`package-accent-${g.title}`,g.x,g.y,4,g.h,g.color,'rect');
    text(s,`package-title-${g.title}`,g.title,g.x+24,g.y+20,g.w-48,28,17,C.ink,true);
    bar(s,g.x+24,g.y+61,g.w-48,C.line,1);
    const columns=g.items.length>4?2:2;
      const rowH=28;
    g.items.forEach((item,i)=>{
      const col=i<Math.ceil(g.items.length/2)?0:1;
      const row=col===0?i:i-Math.ceil(g.items.length/2);
      const bx=g.x+24+col*(g.w/2-6);
      dot(s,bx+5,g.y+88+row*rowH+9,3,g.color);
      text(s,`pkg-${item}`,item,bx+17,g.y+78+row*rowH,g.w/2-32,24,13,C.muted,false);
    });
  }
  shape(s,'closing-strip',72,616,1136,32,C.bg2,'rounded-lg');
  text(s,'closing-text','PRIME  /  FLUTTER  /  DIO',94,622,1090,20,10,C.teal,true);
  notes(s,['Package names: pubspec.yaml','This deck presents Dio as requested. The current api_client.dart still uses Retrofit annotations and retrofit remains in pubspec.yaml.']);
}

// Individual mobile screens from the dark Figma flow, one screen per slide.
const screens=[
  ['Home','home','assets/prime_cover_crop.png','390:1200'],
  ['Splash','splash','assets/screen_splash.png','390:884'],
  ['Browse','browse','assets/screen_browse.png','390:982'],
  ['Browse Search','browse_search','assets/screen_browse_search.png','390:884'],
  ['Catalog','catalog','assets/screen_catalog.png','390:1027'],
  ['Product Detail','product_detail','assets/screen_product_detail.png','390:1103'],
  ['Bag','bag','assets/screen_bag.png','390:1016'],
  ['Saved','saved','assets/screen_saved.png','390:884'],
  ['Account','account','assets/screen_account.png','390:884'],
  ['Sign In','sign_in','assets/screen_sign_in.png','390:884'],
  ['Create Account','create_account','assets/screen_create_account.png','390:884'],
  ['Forgot Password','forgot_password','assets/screen_forgot_password.png','390:884'],
];
for(let i=0;i<screens.length;i++){
  const [name,slug,file]=screens[i];
  const slide=base(name,'PRIME MOBILE SCREENS',6+i);
  text(slide,'screen-note',`${String(i+1).padStart(2,'0')}  /  DARK UI`,72,162,480,25,12,C.teal,true);
  text(slide,'screen-description',`${name} screen from the updated PRIME design`,72,202,450,72,20,C.muted);
  const p=path.join(BUILD,file);
  const b=await fs.readFile(p); const ab=b.buffer.slice(b.byteOffset,b.byteOffset+b.byteLength);
  shape(slide,'device-frame',732,146,310,486,'#171A20','rounded-3xl',C.line,1.2);
  shape(slide,'device-screen',742,156,290,466,'#0A1020','rounded-2xl');
  slide.images.add({blob:ab,contentType:'image/png',alt:`PRIME ${name} screen in iPhone 18 Pro Max`,fit:'contain',position:{left:750,top:163,width:274,height:450},geometry:'roundRect',borderRadius:'rounded-xl'});
  shape(slide,'dynamic-island',858,157,54,12,'#03060B','rounded-full');
  text(slide,'device-caption','iPhone 18 Pro Max',758,636,258,18,10,C.muted,false,{alignment:'center'});
  notes(slide,[`Figma: PRIME — ${name}, dark design, supplied by the user`]);
}

// Previews and editable PPTX draft.
for (let i=0;i<ppt.slides.items.length;i++) {
  const slide=ppt.slides.items[i];
  const png=await ppt.export({slide,format:'png',scale:1});
  await fs.writeFile(path.join(BUILD,`slide-${String(i+1).padStart(2,'0')}.png`),new Uint8Array(await png.arrayBuffer()));
}
const draft=path.join(BUILD,'draft.pptx');
await (await PresentationFile.exportPptx(ppt)).save(draft);
await fs.mkdir(path.dirname(OUT),{recursive:true});
const result=await finalizePresentation({
  workspaceDir:ROOT,
  candidatePath:draft,
  finalPath:OUT,
  pythonExecutable:'C:/Users/C.m/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/python.exe',
  integrityValidatorPath:path.join(SKILL,'container_tools/inspect_presentation_package_integrity.py'),
  layoutValidatorPath:path.join(SKILL,'container_tools/inspect_presentation_layout_geometry.py'),
  layoutArgs:['--expected-slide-size-emu','12192000,6858000','--validate-bullet-geometry','--cover-role','cover'],
  requestedSlideCount:16,
  fontPolicy:{basis:'default'},
  verifyArtifactToolImport:true,
  receiptPath:path.join(ROOT,'.codex-finalizer','PRIME_App_Overview_AllScreens_iPhone18ProMax.validation.json'),
});
console.log(JSON.stringify({font:FONT,slides:ppt.slides.items.length,draft,output:OUT,finalize:result},null,2));
