const path=require('node:path');
const fs=require('node:fs');
const {execFileSync}=require('node:child_process');
const alkiln=process.env.ALKILN_PATH;
const {Then}=require(path.join(alkiln,'node_modules/@cucumber/cucumber'));
const scope=require(path.join(alkiln,'lib/scope'));
// Docassemble now uses div.da-button-set instead of fieldset for these controls.
// Restrict the compatibility change to selectors; keep ALKiln navigation/assertions.
scope.continue_button_selector='.da-field-buttons button[type="submit"].btn-primary';
scope.signature_selector='.da-field-buttons .dasigsave';
// ALKiln's default signature is a single dot. Use actual pointer strokes so
// visual checks can establish placement and readable size with fictional data.
scope.draw_signature=async(scope)=>{
 const canvas=await scope.page.waitForSelector('#dasigcanvas',{visible:true});
 const box=await canvas.boundingBox();
 if(!box||box.width<50||box.height<30)throw Error('Signature canvas is not usable');
 const points=[[.15,.65],[.21,.25],[.27,.65],[.32,.35],[.39,.6],[.47,.3],[.54,.6],[.63,.4],[.72,.55]];
 await scope.page.mouse.move(box.x+box.width*points[0][0],box.y+box.height*points[0][1]);
 await scope.page.mouse.down();
 for(const [x,y] of points.slice(1))await scope.page.mouse.move(box.x+box.width*x,box.y+box.height*y,{steps:8});
 await scope.page.mouse.up();
};
// New labels omit aria-checked. Read the associated native input instead.
scope.setCheckbox=async (_scope,{label,answer})=>{
 await label.evaluate((el,want)=>{
  const input=el.control||document.getElementById(el.htmlFor);
  if(!input)throw Error('Checkbox label has no associated input');
  if(input.checked!==want)el.click();
 },String(answer).toLowerCase()==='true');
};
const clean=s=>s.replace(/\s+/g,' ').trim();
function pdfRuntime(){
 const code="from pathlib import Path; import sys; candidates=list(Path('/usr/share/docassemble').glob('local*/bin/python')); assert len(candidates)<=1; print(str(candidates[0]) if candidates else sys.executable)";
 return execFileSync('python3',['-c',code],{encoding:'utf8'}).trim();
}
Then('the downloaded PDF {string} field {string} should equal {string}',async(file,field,expected)=>{
 const code="import sys; from pypdf import PdfReader; fields=PdfReader(sys.argv[1]).get_fields() or {}; assert sys.argv[2] in fields, 'Missing field '+sys.argv[2]; actual=str(fields[sys.argv[2]].get('/V','')); assert actual==sys.argv[3], repr(actual)+' != '+repr(sys.argv[3])";
 execFileSync(pdfRuntime(),['-c',code,path.join(scope.paths.scenario,file),field,expected]);
});
Then('the official fee PDF {word} should total {string}',async(kind,expected)=>{
 if(!['expenses','equity'].includes(kind))throw Error('Unknown financial total');
 const code="import sys; from decimal import Decimal; from pypdf import PdfReader; fields=PdfReader(sys.argv[1]).get_fields(); amounts=[str(f.get('/V','')) for n,f in fields.items() if (n.startswith('expense_') and not n.endswith('_description') if sys.argv[2]=='expenses' else n.endswith('_equity'))]; actual=sum((Decimal(v) for v in amounts if v),Decimal(0)); assert actual==Decimal(sys.argv[3]), str(actual)";
 execFileSync(pdfRuntime(),['-c',code,path.join(scope.paths.scenario,'fee_waiver_affidavit.pdf'),kind,expected]);
});
Then('the fee PDF should use the six official court pages',async()=>{
 const code="import sys; from pypdf import PdfReader; r=PdfReader(sys.argv[1]); assert len(r.pages)>=6; texts=[' '.join(p.extract_text().split()) for p in r.pages[:6]]; assert all('FEE102' in t and ('Page '+str(i+1)+' of 6') in t for i,t in enumerate(texts)); assert all('CONFIDENTIAL' in t for t in texts)";
 execFileSync(pdfRuntime(),['-c',code,path.join(scope.paths.scenario,'fee_waiver_affidavit.pdf')]);
});
Then('the fee PDF should have a drawn signature on court page 6',async()=>{
 const code="import sys; from pypdf import PdfReader; original=PdfReader(sys.argv[2]); filled=PdfReader(sys.argv[1]); assert len(filled.pages[5].images)==len(original.pages[5].images)+1, 'Missing drawn signature on page 6'; assert all(len(filled.pages[i].images)==len(original.pages[i].images) for i in range(5)), 'Signature outside signing page'";
 execFileSync(pdfRuntime(),['-c',code,path.join(scope.paths.scenario,'fee_waiver_affidavit.pdf'),path.resolve(__dirname,'../reference/court-originals/FEE102.pdf')]);
});
Then('the application PDF should have a drawn signature only on page 6',async()=>{
 const file=path.join(scope.paths.scenario,'Application_for_name_change.pdf');
 const check="import sys; from pypdf import PdfReader; r=PdfReader(sys.argv[1]); assert len(r.pages[5].images)>0, 'Missing signature on page 6'; assert all(not p.images for p in r.pages[:5]), 'Signature placed outside signing page'; bounds=r.pages[5].images[0].image.convert('RGBA').getbbox(); assert bounds and bounds[2]-bounds[0]>20 and bounds[3]-bounds[1]>5, 'Signature has no visible strokes'";
 const findRuntime="from pathlib import Path; import sys; candidates=list(Path('/usr/share/docassemble').glob('local*/bin/python')); assert len(candidates)<=1; print(str(candidates[0]) if candidates else sys.executable)";
 const python=execFileSync('python3',['-c',findRuntime],{encoding:'utf8'}).trim();
 execFileSync(python,['-c',check,file]);
});
// NAM107 retains all listed children as family facts. Check inclusion/relief
// separately instead of rejecting a correctly retained family-information row.
function pdfSection(file,start,end){
 const text=clean(execFileSync('pdftotext',[path.join(scope.paths.scenario,file),'-'],{encoding:'utf8'}));
 const from=text.indexOf(clean(start));
 if(from<0)throw Error('Missing section start: '+start);
 const to=text.indexOf(clean(end),from+clean(start).length);
 if(to<0)throw Error('Missing section end: '+end);
 return text.slice(from,to);
}
Then('the downloaded PDF {string} should contain {string} between {string} and {string}',async(file,expected,start,end)=>{
 if(!pdfSection(file,start,end).includes(clean(expected)))throw Error('Missing section text: '+expected);
});
Then('the downloaded PDF {string} should not contain {string} between {string} and {string}',async(file,unwanted,start,end)=>{
 if(pdfSection(file,start,end).includes(clean(unwanted)))throw Error('Unexpected section text: '+unwanted);
});
Then('the downloaded PDF {string} should have no empty content pages', async(file)=>{
 const pages=execFileSync('pdftotext',[path.join(scope.paths.scenario,file),'-'],{encoding:'utf8'}).split('\f');
 if(!pages.at(-1).trim()) pages.pop();
 for(const [index,page] of pages.entries()){
  if(clean(page).length<150) throw Error('Empty or footer-only content on page '+(index+1));
 }
});
Then('the downloaded PDF {string} should contain {string}',async(file,expected)=>{
 const pdf=path.join(scope.paths.scenario,file);
 const text=clean(execFileSync('pdftotext',[pdf,'-'],{encoding:'utf8'}));
 if(!text.includes(clean(expected)))throw Error('Missing PDF text: '+expected);
});
Then('the downloaded PDF {string} should not contain {string}',async(file,unwanted)=>{
 const text=clean(execFileSync('pdftotext',[path.join(scope.paths.scenario,file),'-'],{encoding:'utf8'}));
 if(text.includes(clean(unwanted)))throw Error('Unexpected PDF text: '+unwanted);
});
Then('the downloaded PDF {string} should contain {string} exactly {int} times',async(file,expected,count)=>{
 const text=clean(execFileSync('pdftotext',[path.join(scope.paths.scenario,file),'-'],{encoding:'utf8'}));
 const actual=text.split(clean(expected)).length-1;
 if(actual!==count)throw Error('Expected '+count+' occurrences of '+expected+'; found '+actual);
});

// Fail promptly on AssemblyLine's custom error screen instead of repeatedly pressing Next.
const examine=scope.examinePageID;
scope.examinePageID=async(...args)=>{
 const result=await examine(...args);
 if(result.id==='custom-error-action')throw Error('Interview runtime error: '+await scope.page.$eval('#daquestion',e=>e.innerText));
 return result;
};
const {When}=require(path.join(alkiln,'node_modules/@cucumber/cucumber'));
When('I follow the review link containing {string}',{timeout:90000},async(text)=>{
 const links=await scope.page.$$('#daquestion a');
 // Prefer the visible link label. A containing review row may also include
 // another link's label; use that row only for generic native Edit buttons.
 for(const direct of [true,false]){
  for(const link of links){
   const label=await link.evaluate((e,direct)=>direct?e.innerText:(e.closest('.da-review')?.innerText||''),direct);
   if(label.includes(text)){
    await scope.tapElementAndNavigate(scope,{elem:link});return;
   }
  }
 }
 throw Error('No review link containing: '+text);
});

// Resume can change the question without changing the URL on current Docassemble.
// Keep the normal error checks and require an observable question or URL change.
scope.waitUntilContinued=require('./navigation.cjs');

// A navigation can replace the DOM during a read-only error query. Retry that
// query on the new document; never retry an input action or ignore an error.
const checkForError=scope.checkForError;
scope.checkForError=async (...args)=>{
 for(let attempt=0;attempt<5;attempt++){
  try{
   await require('./page_expiry.cjs')(scope.page);
   return await checkForError(...args);
  }catch(error){
   if(!String(error).includes('Execution context was destroyed')||attempt===4)throw error;
   await new Promise(resolve=>setTimeout(resolve,100));
  }
 }
};

require('./reliability_steps.cjs');
// Repeated PDF assertions must read the newly downloaded version after edits.
When('I discard the previous download {string}', async (file) => {
 if (path.basename(file) !== file) throw Error('Use a download filename without folders');
 fs.unlinkSync(path.join(scope.paths.scenario, file));
});
When('I edit the table row containing {string}', {timeout:90000}, async (text) => {
 const rows=await scope.page.$$('#daquestion table tr');
 for (const row of rows) {
  if (!(await row.evaluate(el=>el.innerText)).includes(text)) continue;
  for (const link of await row.$$('a[role="button"]')) {
   if ((await link.evaluate(el=>el.innerText)).trim()==='Edit') {
    await scope.tapElementAndNavigate(scope,{elem:link});
    return;
   }
  }
 }
 throw Error('No editable table row containing: '+text);
});
When('I delete the table row containing {string}', {timeout:90000}, async (text) => {
 const rows=await scope.page.$$('#daquestion table tr');
 for (const row of rows) {
  if (!(await row.evaluate(el=>el.innerText)).includes(text)) continue;
  for (const link of await row.$$('a[role="button"]')) {
   if ((await link.evaluate(el=>el.innerText)).trim()!=='Delete') continue;
   let confirmed=false;
   const confirm=async dialog=>{
    if(dialog.type()!=='confirm') throw Error('Unexpected dialog while deleting a test row');
    confirmed=true;
    await dialog.accept();
   };
   scope.page.once('dialog',confirm);
   try { await scope.tapElementAndNavigate(scope,{elem:link}); }
   finally { scope.page.off('dialog',confirm); }
   if(!confirmed) throw Error('Expected the row-deletion confirmation');
   return;
  }
 }
 throw Error('No deletable table row containing: '+text);
});
