'use strict'
const $ = id => document.getElementById(id)
const fmt = n => n.toLocaleString('ko-KR')
const escapeHTML = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))
const paths = {
  book:'M12 6Q7 3 2 5V19Q7 17 12 20Q17 17 22 19V5Q17 3 12 6V20',
  inspect:'M13 21H4V3H17V8M8 7H13M8 11H10M19.5 18.5L22 21M20 15.5A4.5 4.5 0 1 1 11 15.5A4.5 4.5 0 0 1 20 15.5Z',
  menu:'M3 6H21M3 12H21M3 18H21',search:'M17 17L22 22M18 10.5A7.5 7.5 0 1 1 3 10.5A7.5 7.5 0 1 1 18 10.5Z',
  arrow:'M9 6L15 12L9 18',back:'M15 6L9 12L15 18', down:'M6 9L12 15L18 9', x:'M6 6L18 18M18 6L6 18',
  external:'M14 4H20V10M20 4L10 14M10 5H4V20H19V14',
  copy:'M8 8H20V21H8ZM15 5V3H4V16H5',
  file:'M5 3H14L20 9V21H5ZM14 3V9H20M9 13H16M9 17H15',
  code:'M7 7L2 12L7 17M17 7L22 12L17 17M14 4L10 20',
  tree:'M3 3H9V9H3ZM15 9H21V14H15ZM15 17H21V22H15ZM6 9V19.5H15M6 11.5H15',
  git:'M8 21V18Q8 16 9 16C4 15 2 11 4 7L4 3L8 4Q12 3 16 4L20 3L20 7C22 11 20 15 15 16Q16 17 16 18V21M8 19C4 20 4 17 2 17',
  info:'M21 12A9 9 0 1 1 3 12A9 9 0 1 1 21 12ZM12 11V16M12 8V8.25',
  list:'M8 6H21M8 12H21M8 18H21M3 6H4M3 12H4M3 18H4',
  calendar:'M3 5H21V21H3ZM3 10H21M8 3V7M16 3V7',
  arrowRight:'M4 12H20M14 6L20 12L14 18'
}
const icon = n => '<svg aria-hidden="true" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="'+paths[n]+'"/></svg>'
document.querySelectorAll('[data-icon]').forEach(el=>el.insertAdjacentHTML('afterbegin',icon(el.dataset.icon)))
// Decode one batch at a time, also when opened directly from disk.
function decodeBatch(batch) {
  if (Uint8Array.fromBase64) return Uint8Array.fromBase64(batch)
  const binary = atob(batch)
  const bytes = new Uint8Array(binary.length)
  for (let i=0; i<binary.length; i++) bytes[i] = binary.charCodeAt(i)
  return bytes
}
async function readLaws() {
  const batches = $('source').textContent.split('\n')
  $('source').remove()
  const result = []
  for (const batch of batches) {
    const bytes = decodeBatch(batch)
    const stream = new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))
    const laws = await new Response(stream).json()
    result.push(...laws)
  }
  return result
}
const laws = await readLaws().catch(error => {
  $('main').textContent = typeof DecompressionStream === 'undefined'
    ? '압축된 법령을 읽으려면 브라우저를 최신 버전으로 업데이트해 주세요.'
    : '법령 자료를 읽지 못했습니다. 페이지를 새로 고치거나 파일을 다시 받아 주세요.'
  throw error
})
const report = JSON.parse($('report').textContent)
const groups = Array.from(new Set(laws.map(l=>l.group)),name=>[name,laws.filter(l=>l.group===name)])
const criteria = {
  connective: {label:'조건·단서 미분리', why:'자동 분석 결과에서 조건이나 단서가 효과에 남아 있습니다.'},
  sentence: {label:'여러 문장 미분리', why:'자동 분석에서 여러 문장이 함께 남았고, 문장별 Lean 명제의 대응은 아직 확인되지 않았습니다.'}
}
const reasons = Object.keys(criteria)
const clean=s=>s.replace(/<[^>]+>/g,'').trim()
const plain=s=>s.toLowerCase().replace(/\s/g,'').replace(/[·ㆍ]/g,'.')
const searchIndex=[], review=[], missing=[]
function numberLabel(c){return c.n?'제'+c.n+'항':'본문'}
for (const l of laws) {
  for (const [j,a] of l.articles.entries()) {
    const href='#read/'+l.seq+'/'+j
    const info={l,a,j,href}
    searchIndex.push({...info,term:plain(l.name+a.title+' '+a.lines.join(' ')+' '+(a.code||''))})
    if(a.clauses.length && !a.code) missing.push(info)
    for(const c of a.clauses) {
      c.effect ??= a.lines[c.i]
      c.reasons=reasons.filter(key=>c.unsplit[key])
      const original=clean(a.lines[c.i]).replace(/^([①-⑳㉑-㉟㊱-㊿])\s*/,'$1 ')
      if(c.reasons.length) review.push({...info,c,original,href:href+'/'+c.i})
    }
  }
}
let current={l:laws[0],j:0}, guideMode=false, reviewMode=false, checksMode=false, jump=false, toastTimer
const filters={law:'',reason:'',page:0,onlyMissing:false,q:''}
const checks={law:'',scope:'all',page:0}
function locate(r){
  const l=laws.find(l=>l.seq===r.seq)
  const j=l.articles.findIndex(a=>a.num===r.num)
  const a=l.articles[j]
  const c=a.clauses.find(c=>c.n===r.paragraph)
  const label=l.name+' '+r.num+(r.paragraph?'제'+r.paragraph+'항':'')
  const href='#read/'+l.seq+'/'+j+(c?'/'+c.i:'')
  return {l,label,href,text:c?a.lines[c.i]:a.title}
}
const issues=report.findings.map(f=>({...f,refs:[f.first,f.second].filter(Boolean).map(locate)}))
// 특례의 방향과 개별 조항에서 검토한 약정의 효력은 Lean에서 받는다.
const articleKey=r=>r.seq+'/'+r.num
const priorityIndex=new Map()
for(const p of report.priorities){
  for(const r of [p.source,p.target].filter(Boolean)){
    const key=articleKey(r)
    if(!priorityIndex.has(key))priorityIndex.set(key,[])
    priorityIndex.get(key).push(p)
  }
}
function refLink(ref,role='',excerpt=false){
  const r=locate(ref)
  return '<a class="issueSource" href="'+r.href+'"><strong>'+escapeHTML(role+r.label)+icon('arrowRight')+'</strong>'+
    (excerpt?'<span>'+escapeHTML(clean(r.text))+'</span>':'')+'</a>'
}
function relations(l,a,inGuide=false){
  const key=l.seq+'/'+a.num
  const links=priorityIndex.get(key)||[]
  const effects=report.effects.filter(e=>articleKey(e.basis)===key)
  const effect=effects.map(e=>'<div class="effect"><strong>'+escapeHTML(e.force)+'</strong> '+escapeHTML(locate(e.basis).label)+' · '+escapeHTML(e.scope)+'</div>').join('')
  const items=links.map(p=>{
    const own=articleKey(p.source)===key
    const other=own?p.target:p.source
    const caption=own||p.kind==='위계가 다른 규정 인용'?p.kind:'이 조문에 대한 특례'
    const source=locate(p.source)
    return '<li><strong>'+escapeHTML(caption)+'</strong> · '+link(source.href,false)+escapeHTML(source.label)+'</a>'+
      (own&&other?' → '+link(locate(other).href,false)+escapeHTML(locate(other).label)+'</a>':'')+
      '<p>'+escapeHTML(clean(source.text))+'</p>'+(p.kind==='사안별 특칙'?'<p>'+escapeHTML(p.basis)+'</p>':'')+'</li>'
  }).join('')
  const note=inGuide&&draft.topic>=3&&!effects.length?'<p>약정의 효력은 미분류입니다. 합의로 변경할 수 있는지는 별도로 확인하세요.</p>':''
  return effect+note+(links.length?'<details class="relations" '+(inGuide&&links.length<4?'open':'')+'><summary>특례와 적용 순서 · '+fmt(links.length)+'건</summary>'+
    '<p>링크는 적용 근거를 찾기 위한 단서입니다. 해당 사안의 대상·조건·예외가 일치하는지 확인하세요.</p><ul>'+items+'</ul></details>':'')
}
const draft={topic:0,answers:[],text:'',held:false,source:null}
function suggestedTopic(l,a){
  if(l.module==='HousingLease'&&a.num==='제4조')return 4
  if(['CommercialLease','HousingLease','LaborStandards','Civil'].includes(l.module))return 3
  if(l.module==='Administrative'||(l.module==='Constitution'&&['제75조','제95조'].includes(a.num)))return 2
  if(l.module==='LocalAutonomy')return a.num==='제29조'?1:0
  return draft.topic
}
function renderGuide(){
  const guide=report.guides[draft.topic]
  document.title='초안 검토 · 한국법 Lean'
  crumbs(['초안 검토',guide.label])
  const history=[]
  let node=guide.start
  for(const answer of draft.answers){
    history.push({node,answer})
    node=node[answer]
  }
  const sel=draft.source
  const questions=history.map(({node,answer},i)=>'<button class="answered" data-back="'+i+'"><span>'+escapeHTML(node.title)+'</span><b>'+(answer==='yes'?'예':'아니요')+' · 수정</b></button>').join('')
  const question=!!node.yes
  const extra=draft.held?'판단을 보류했습니다. 아래 근거와 개별 법률의 적용 요건을 먼저 확인하세요.':node.detail
  const choices=question?'<div class="choices">'+[['yes','예'],['no','아니요'],['hold','확인 필요']].map(([k,t])=>'<button data-answer="'+k+'">'+t+'</button>').join('')+'</div>':''
  const summary=()=>{
    const sources=[...history.map(h=>h.node),node].flatMap(step=>step.refs)
    const citations=new Set(sources.map(ref=>{
      const r=locate(ref)
      return r.label+' · 시행 '+r.l.date+' · '+r.l.url
    }))
    return [guide.label+' 검토 메모',draft.text,sel?sel.l.name+' '+sel.a.title+' · '+sel.l.url:'',
      ...history.map(h=>h.node.title+'  '+(h.answer==='yes'?'예':'아니요')),node.title,extra||'검토 중',
      '검토 근거',...citations,'위임 범위·개별법·시행일을 별도로 확인하세요.'].filter(Boolean).join('\n')
  }
  $('main').innerHTML='<div class="reviewHead"><h1>초안 검토</h1><button class="help" id="resetGuide">답변 초기화</button></div>'+
    '<p class="sub">검토할 문안과 관련 조문을 놓고 질문에 답하세요. 답변에 따라 확인할 법적 쟁점과 근거가 달라집니다.</p>'+
    '<div class="modes topics">'+report.guides.map((g,i)=>'<button data-topic="'+i+'" class="'+(draft.topic===i?'active':'')+'" aria-pressed="'+(draft.topic===i)+'">'+escapeHTML(g.label)+'</button>').join('')+'</div>'+
    '<div class="guideGrid"><div><section class="guideCard"><label for="draftText">검토할 문안</label>'+
    '<textarea id="draftText" autocomplete="off" spellcheck="false" rows="5" placeholder="검토할 조항을 메모하세요."></textarea>'+
    '<div class="memoInfo"><span>문안은 현재 탭에서만 보관하고 자동 분석하거나 전송하지 않습니다. 새로고침하면 사라집니다.</span><button id="eraseMemo">지우기</button></div></section>'+
    '<section class="guideCard"><div class="reviewHead"><h2>관련 조문</h2><button id="pickLaw">'+icon('search')+'조문 찾기</button></div>'+
    (sel?'<div class="picked">'+link(sel.href,false)+escapeHTML(sel.l.name+' '+sel.a.title)+icon('arrowRight')+'</a>'+
      '<div class="excerpt">'+sel.a.lines.map(t=>'<p>'+escapeHTML(t)+'</p>').join('')+'</div>'+relations(sel.l,sel.a,true)+
      '<button id="clearPicked">선택 해제</button></div>':'<p>법령명·조 번호나 핵심 문구로 찾으세요. 선택한 조문에 연결된 특례와 약정의 효력을 함께 볼 수 있습니다.</p>')+'</section></div>'+
    '<section class="guideCard decision"><div class="memoInfo"><b>'+escapeHTML(guide.label)+'</b><button id="copyMemo">'+icon('copy')+'검토 메모 복사</button></div>'+
    questions+'<div aria-live="polite" id="decisionBody" tabindex="-1"><p class="stepLabel">'+(question?'질문 '+(history.length+1):'검토할 쟁점')+'</p>'+
    '<h2>'+escapeHTML(node.title)+'</h2>'+choices+(extra?'<p class="explanation">'+escapeHTML(extra)+'</p>':'')+'</div>'+
    '<h3>근거 조문</h3>'+node.refs.map(r=>refLink(r,'',true)).join('')+'</section></div>'+
    '<footer>입력한 답변에 따른 1차 검토입니다. 수록되지 않은 하위법령·자치법규와 판례, 사건 당시 시행본도 확인하세요.</footer>'
  const memo=$('draftText')
  memo.value=draft.text
  memo.oninput=()=>draft.text=memo.value
  $('eraseMemo').onclick=()=>{draft.text=memo.value='';memo.focus()}
  $('copyMemo').onclick=async()=>{
    try{await navigator.clipboard.writeText(summary());toast('검토 메모를 복사했습니다.')}
    catch{$('moreTitle').textContent='검토 메모';$('moreBody').innerHTML='<pre>'+escapeHTML(summary())+'</pre>';$('more').showModal()}
  }
  $('pickLaw').onclick=()=>openSearch(false)
  if(sel)$('clearPicked').onclick=()=>{draft.source=null;location.hash='apply'}
  $('resetGuide').onclick=()=>{draft.answers=[];draft.held=false;renderGuide()}
  $('main').onclick=e=>{
    if(!guideMode)return
    const ds=e.target.closest('button')?.dataset
    if(!ds)return
    if(ds.answer){
      draft.held=ds.answer==='hold'
      if(!draft.held)draft.answers.push(ds.answer)
    }else if(ds.back!==undefined){
      draft.answers.length=Number(ds.back);draft.held=false
    }else if(ds.topic!==undefined){
      draft.topic=Number(ds.topic);draft.answers=[];draft.held=false
    }else return
    renderGuide()
    if(ds.topic===undefined)$('decisionBody').focus()
  }
}

const link=(s,external=true)=>'<a href="'+escapeHTML(s)+'"'+(external?' target="_blank" rel="noopener"':'')+'>'
function lawList(){
  const q=plain($('filter').value)
  $('laws').innerHTML=groups.map(([name,ls])=>{
    const found=ls.filter(l=>plain(l.name).includes(q))
    if(!found.length)return ''
    return '<h3>'+name+'</h3>'+found.map(l=>{
      const active = guideMode ? l===draft.source?.l : checksMode ? checks.law===String(l.seq) : reviewMode ? filters.law===String(l.seq) : l===current.l
      const href=guideMode?'#apply/'+l.seq+'/0':checksMode?'#checks/'+l.seq:reviewMode?'#review/'+l.seq:'#read/'+l.seq+'/0'
      return '<a href="'+href+'" '+(active?'aria-current="page"':'')+'><span>'+escapeHTML(l.name)+'</span><small>'+fmt(l.articles.length)+'</small></a>'
    }).join('')
  }).join('')||'<p class="noLaw">일치하는 법령이 없습니다.</p>'
}
$('filter').oninput=lawList
$('reviewCount').textContent=fmt(review.length)
$('checksCount').textContent=fmt(issues.length)
$('totalLaws').textContent=laws.length+'개'
function crumbs(items){
  $('crumbs').innerHTML=items.map(item=>'<span>'+escapeHTML(item)+'</span>').join(icon('arrow'))
}
function leanHTML(code) {
  const lines=code.split('\n')
  let inComment=false
  return lines.map((line,i)=>{
    if(line.startsWith('/--'))inComment=true
    const comment=inComment||line.startsWith('--')
    if(line.includes('-/'))inComment=false
    const body=comment?'<em>'+escapeHTML(line)+'</em>':escapeHTML(line)
      .replace(/\b(def|abbrev|structure|inductive|where|deriving|if|then|else|match|with|variable|namespace|end|fun|let|some|none|do|return)\b|\b(Prop|Type|Nat|Bool|Int|Rat|List|String|Option|Array|Vote|Number|Repr|DecidableEq|LegalTerm|Institution)\b|\b\d+\b|[∀∃→∨∧↔≤≥¬]/g,
      (s,k,t)=>'<b class="'+(k?'key':t?'type':'val')+'">'+s+'</b>')
    return '<span class="line" data-no="'+(i+1)+'">'+(body||' ')+'</span>'
  }).join('')
}
function sourceText(a,focus) {
  return a.lines.map((s,i)=>{
    const note=/^\[/.test(s)
    return '<p id="line'+i+'" class="'+(focus===i?'focus ':'')+(note?'note':/^\d+(의\d+)?\. |^[가-힣]\. /.test(s)?'item':'')+'">'+escapeHTML(s).replace(/^([①-⑳㉑-㉟㊱-㊿])\s*/,'<span class="para">$1</span> ')+'</p>'
  }).join('')
}
function chip(k){return '<span class="warn">'+criteria[k].label+'</span>'}
function references(c,l) {
  if(!c.refs)return ''
  return ['소속','정의','약칭'].map(kind=>{
    const refs=c.refs.filter(r=>r.kind===kind)
    if(!refs.length)return ''
    const links=refs.map(r=>{
      const j=l.articles.findIndex(a=>a.num===r.num)
      const text=l.articles[j].lines[r.i]
      return '<a href="#read/'+l.seq+'/'+j+'/'+r.i+'" title="'+escapeHTML(text)+'">'+escapeHTML(r.word)+' <small>'+escapeHTML(r.label)+'</small></a>'
    })
    return '<div><dt>'+kind+'</dt><dd class="refLinks">'+links.join('')+'</dd></div>'
  }).join('')
}
function mappedSentences(m,l) {
  const count=m.sentences.reduce((n,s)=>n+s.propositions.length,0)
  const source=link(sourcePath(l)+'#L'+m.line)+escapeHTML(m.definition)+' '+icon('external')+'</a>'
  return '<div class="mapping"><dt>Lean</dt><dd>'+source+'<span>'+m.sentences.length+'문장 · '+count+'명제</span></dd></div>'+
    m.sentences.map((s,i)=>'<div class="sentence"><dt>문장 '+(i+1)+'</dt><dd>'+escapeHTML(s.text)+
      s.propositions.map(p=>'<code>'+escapeHTML(p)+'</code>').join('')+'</dd></div>').join('')
}
function structure(c,l,focus) {
  const row=(k,t)=>'<div><dt>'+k+'</dt><dd>'+escapeHTML(t)+'</dd></div>'
  const extracted=c.when||c.except||c.form
  const declarations=(c.declarations||[]).map(d=>d.kind==='용어 정의'?d.name:d.name+' ('+d.kind+')')
  return '<section class="struct '+(focus===c.i?'focused':'')+'"><div class="structTitle"><strong>'+numberLabel(c)+'</strong>'+
    (c.form?'<span class="form">'+c.form+'</span>':'')+c.reasons.map(chip).join('')+'</div>'+
    '<dl>'+(c.when?row('조건',c.when):'')+(c.except?row('예외',c.except):'')+
    (c.mapping?mappedSentences(c.mapping,l):row(extracted?'효과':'원문',c.effect))+
    (declarations.length?row('선언',declarations.join(' · ')):'')+references(c,l)+'</dl>'+
    (c.reasons.length?'<p class="why">'+criteria[c.reasons[0]].why+'</p>':'')+'</section>'
}
const sourcePath=l=>'https://github.com/KDS5601/Korean_Law_Lean/blob/main/KoreanLaw/'+l.module+'.lean'
function leanSource(l,a){
  if (!a.clauses.length) return ''
  if (a.code) return a.code
  const code=l.module[0].toLowerCase()+l.module.slice(1)
  const num=(a.num.match(/\d+/g)||['0']).join(' ')
  return 'import KoreanLaw\nopen KoreanLaw\n\n-- '+l.name+' '+a.num+'\n-- 문장 구조와 용어의 근거를 조회합니다.\n#eval (edition .'+code+').translate? '+num+'\n#check Clause.toContextProp'
}
function renderRead(l,j,focus){
  const a=l.articles[j]
  const path=clean(a.path).split(' / ').filter(Boolean)
  crumbs([l.group,l.name,...path])
  const nav=(k,dir,title)=>'<button class="step" data-step="'+k+'" aria-label="'+title+'" title="'+title+'" '+(l.articles[j+k]?'':'disabled')+'>'+icon(dir)+'</button>'
  const code=leanSource(l,a)
  const noCode=a.relocated?'조문 이동 기록만 남아 있습니다.':
    a.allParagraphsDeleted?'조 제목은 남아 있고 모든 항이 삭제되었습니다.':'삭제 표시가 있는 조문입니다.'
  const declared=a.clauses.flatMap(c=>c.declarations||[])
  const badge=declared.length?(declared.every(d=>d.kind==='용어 정의')?'용어 선언 ':declared.every(d=>d.kind!=='용어 정의')?'설치 선언 ':'선언 ')+declared.length+'개':a.code?'개별 정의':'구조 조회'
  const count=a.clauses.filter(c=>c.reasons.length).length
  document.title=l.name+' '+a.title+' · 한국법 Lean'
  $('main').innerHTML='<div class="headline"><div><h1>'+escapeHTML(l.name)+'</h1><div class="meta">'+icon('calendar')+escapeHTML(l.description.replaceAll('] [','   ·   ').replace(/[\[\]]/g,''))+'</div></div>'+
    '<div class="jump">'+nav(-1,'back','이전 조문')+'<button id="jump" title="조문 이동">'+escapeHTML(a.num)+icon('down')+'</button>'+nav(1,'arrow','다음 조문')+'</div></div>'+
    '<div class="topTools">'+(l.preamble?'<button data-more="preamble">전문</button>':'')+'<button data-more="addenda">부칙 <small>'+l.addenda.length+'</small></button>'+
    '<a class="applyLink" href="#apply/'+l.seq+'/'+j+'">초안 검토'+icon('arrowRight')+'</a>'+
    link(l.url)+'국가법령정보센터 '+icon('external')+'</a></div>'+
    relations(l,a)+
    '<div class="pair"><section class="original box"><div class="boxHead">'+icon('book')+'법령 원문<button class="utility" data-copy="law" aria-label="원문 복사" title="원문 복사">'+icon('copy')+'</button></div>'+
    '<div class="paper"><h2>'+escapeHTML(a.title.replace('조(','조 ('))+'</h2>'+sourceText(a,focus)+'</div></section>'+
    '<section class="lean box"><div class="boxHead">'+icon('code')+'Lean 4'+(code?'<span class="badge">'+badge+'</span>':'')+
    (a.logicLine?'<button id="logicJump" type="button">추가 정의 ↓</button>':'')+
    (code?'<button class="utility" data-copy="code" aria-label="Lean 코드 복사" title="Lean 코드 복사">'+icon('copy')+'</button>':'')+'</div>'+
    (code?'<pre><code>'+leanHTML(code)+'</code></pre><div class="codeLink">'+link(a.code?sourcePath(l)+'#L'+a.line:sourcePath({module:'Translation'}))+escapeHTML(a.code?l.module:'Translation')+'.lean '+icon('external')+'</a></div>':
    '<div class="noCode">'+icon('code')+'<strong>'+noCode+'</strong>'+'</div>')+'</section></div>'+
    (!a.clauses.length?'':'<div class="secHead"><h2>'+icon('tree')+'문장별 구조</h2>'+(count?'<a class="flag" href="#review/'+l.seq+'">이 법령의 미분리 문장 '+icon('arrow')+'</a>':'')+
      '<button class="help" data-more="method">'+icon('info')+' 표시 기준</button></div><div class="structs">'+a.clauses.map(c=>structure(c,l,focus)).join('')+'</div>')+
    '<footer>개별 정의는 조문의 일부만 다룰 수 있습니다. 미분리 표시는 자동 분석에서 더 확인할 문구를 뜻합니다. 법문 수정을 권고하지 않습니다.</footer>'
  $('jump').onclick=()=>openSearch(true)
  if(a.logicLine){
    const pre=$('main').querySelector('.lean pre')
    const target=pre.querySelector('[data-no="'+a.logicLine+'"]')
    const jump=$('logicJump')
    const atDefinition=()=>target.getBoundingClientRect().top-pre.getBoundingClientRect().top<pre.clientHeight-12 && pre.scrollTop>0
    pre.onscroll=()=>{jump.textContent=atDefinition()?'선언 ↑':'추가 정의 ↓'}
    jump.onclick=()=>{
      const delta=target.getBoundingClientRect().top-pre.getBoundingClientRect().top
      pre.scrollTop=atDefinition()?0:pre.scrollTop+delta-12
    }
    requestAnimationFrame(()=>{jump.hidden=pre.scrollHeight<=pre.clientHeight})
  }
  if(Number.isInteger(focus)){
    const line=$('line'+focus)
    if(line)requestAnimationFrame(()=>line.scrollIntoView({block:'center'}))
  }
}
function lawSelect(){
  return '<select id="selLaw" aria-label="법령 선택"><option value="">전체 법령</option>'+
    groups.map(([group,ls])=>'<optgroup label="'+group+'">'+ls.map(l=>'<option value="'+l.seq+'">'+escapeHTML(l.name)+'</option>').join('')+'</optgroup>').join('')+'</select>'
}
function pageControls(page,pages){
  return '<div class="pagination"><button data-page="-1" aria-label="이전 목록" '+(page?'':'disabled')+'>'+icon('back')+'</button><span>'+(page+1)+' / '+pages+'</span><button data-page="1" aria-label="다음 목록" '+(page+1===pages?'disabled':'')+'>'+icon('arrow')+'</button></div>'
}
function renderChecks(){
  document.title='Lean 모순 검사 · 한국법 Lean'
  crumbs(['Lean 모순 검사',laws.find(l=>l.seq==checks.law)?.name||'전체 법령'])
  const matching=issues.filter(f=>!checks.law||(f.vertical?f.first.seq==checks.law:f.refs.some(r=>r.l.seq==checks.law)))
  const related=report.priorities.filter(p=>!checks.law||p.source.seq==checks.law||p.target?.seq==checks.law)
  const priorityMode=checks.scope==='priority'
  const scopes=[['all','전체',matching],['between','조문 간',matching.filter(f=>!f.internal)],['within','조문 내부',matching.filter(f=>f.internal)],['vertical','상위법 위반 후보',matching.filter(f=>f.vertical)],['priority','적용 근거',related]]
  const results=scopes.find(([k])=>k===checks.scope)[2]
  const pages=Math.max(1,Math.ceil(results.length/15))
  const page=checks.page=Math.min(checks.page,pages-1)
  const priority=p=>'<article class="result issue"><div class="resultRef"><strong>'+escapeHTML(p.kind)+'</strong></div>'+
    (p.kind==='사안별 특칙'?'<p>'+escapeHTML(p.basis)+'</p>':'')+refLink(p.source,p.target?(p.kind==='위계가 다른 규정 인용'?'인용 조문 · ':'특칙 · '):'',true)+
    (p.target?refLink(p.target,p.kind==='위계가 다른 규정 인용'?'인용 대상 · ':'일반규정 · ',true):'')+'</article>'
  const issue=f=>'<article class="result issue"><div class="resultRef"><strong>'+escapeHTML(f.kind)+'</strong><span>'+(f.vertical?'상위법 위반 후보':f.internal?'조문 내부':'조문 간')+'</span></div>'+
    '<p class="resultText">'+escapeHTML(f.reason)+'</p>'+
    f.refs.map((r,i)=>'<a class="issueSource" href="'+r.href+'"><strong>'+(f.vertical?(i?'상위 기준 · ':'검토 대상 · '):'')+escapeHTML(r.label)+icon('arrowRight')+'</strong><span>'+escapeHTML(r.text)+'</span></a>').join('')+'</article>'
  const noResults=issues.length?'선택한 범위의 모순 후보가 없습니다.':'이번 검사에서 모순 후보가 발견되지 않았습니다.'
  $('main').innerHTML='<div class="reviewHead"><h1>Lean 모순 검사</h1><button class="help" data-more="checks">'+icon('info')+' 검사 기준</button></div>'+
    '<p class="sub">같은 사안에 적용되는 특칙을 먼저 확인하세요. 상위법과 충돌하면 하위 조문만 위반 검토 대상으로 표시합니다.</p>'+
    '<section class="coverage" aria-label="전체 검사 범위"><h2>전체 검사 범위</h2><dl>'+
    [['삭제 제외 조문',report.articles],['비교 대상 규칙',report.rules],['비교한 규칙 쌍',report.pairs],['개별 Lean 명제',report.definitions]].map(([label,n])=>'<div><dt>'+label+'</dt><dd>'+fmt(n)+'</dd></div>').join('')+'</dl>'+
    '<p>조건·예외, 용어의 정의·약칭 근거와 비교 대상이 일치하는 규칙만 대조합니다. 위원과 임원의 임기를 비교할 때는 소속 위원회나 법인도 구분합니다. 검사 범위 밖의 모순은 남아 있을 수 있습니다.</p></section>'+
    '<div class="modes topics">'+scopes.map(([k,label,rows])=>'<button data-scope="'+k+'" class="'+(k===checks.scope?'active':'')+'" aria-pressed="'+(k===checks.scope)+'">'+label+' <small>'+fmt(rows.length)+'</small></button>').join('')+'</div>'+
    '<div class="filters checkFilters">'+lawSelect()+'<button id="clear">초기화</button></div>'+
    (priorityMode?'<p class="sub">사안별 적용 근거입니다. 인용한 범위와 단서를 확인하세요. 일반규정은 그 밖의 사안에 계속 적용됩니다.</p>':'')+
    '<div class="resultTitle"><strong>'+(priorityMode?'적용 근거 ':'모순 후보 ')+fmt(results.length)+'건</strong>'+(pages>1?pageControls(page,pages):'')+'</div>'+
    (results.length?'<div class="results">'+results.slice(page*15,page*15+15).map(priorityMode?priority:issue).join('')+'</div>':'<div class="empty results">'+(priorityMode?'선택한 범위에 연결된 적용 근거가 없습니다.':noResults)+'</div>')
  $('selLaw').value=checks.law
  $('selLaw').onchange=e=>{checks.page=0;location.hash='checks'+(e.target.value?'/'+e.target.value:'')}
  $('clear').onclick=()=>{
    Object.assign(checks,{law:'',scope:'all',page:0})
    if(location.hash==='#checks')renderChecks()
    else location.hash='checks'
  }
}
function renderReview() {
  document.title='번역 상태 · 한국법 Lean'
  crumbs(['번역 상태',laws.find(l=>l.seq==filters.law)?.name||'전체 법령'])
  const mode=filters.onlyMissing
  $('main').innerHTML='<div class="reviewHead"><h1>번역 상태</h1><button class="help" data-more="method">'+icon('info')+' 표시 기준</button></div>'+
    '<p class="sub">'+(mode?'삭제된 조문을 제외하고 개별 Lean 정의가 없는 조문을 모았습니다.':
      '자동 분석에서 조건·단서나 여러 문장이 한 효과에 남은 곳입니다. 원문 각 문장을 개별 Lean 명제와 연결한 경우에는 여러 문장 미분리에서 제외합니다.')+' 법문 수정을 권고하지 않습니다.</p>'+
    '<div class="modes"><button data-mode="review" class="'+(mode?'':'active')+'">번역 중 미분리 문장 <small>'+fmt(review.length)+'</small></button>'+
    '<button data-mode="missing" class="'+(mode?'active':'')+'">개별 정의 없는 조문 <small>'+fmt(missing.length)+'</small></button></div>'+
    '<div class="filters">'+lawSelect()+
    (mode?'':'<select id="reason" aria-label="미분리 유형"><option value="">모든 유형</option>'+reasons.map(k=>'<option value="'+k+'">'+criteria[k].label+'</option>').join('')+'</select>')+
    '<label class="find">'+icon('search')+'<input type="search" id="within" aria-label="결과 내 검색" placeholder="결과 내 검색"></label><button id="clear">초기화</button></div>'+
    '<div id="resultList"></div>'
  $('selLaw').value=filters.law
  $('selLaw').onchange=e=>{filters.page=0;location.hash='review'+(e.target.value?'/'+e.target.value:'')}
  if(!mode){
    $('reason').value=filters.reason
    $('reason').onchange=e=>{filters.reason=e.target.value;filters.page=0;renderResults()}
  }
  $('within').value=filters.q
  $('within').oninput=e=>{filters.q=e.target.value;filters.page=0;renderResults()}
  $('clear').onclick=()=>{
    Object.assign(filters,{q:'',reason:'',page:0,law:''})
    if(location.hash==='#review')renderReview()
    else location.hash='review'
  }
  renderResults()
}
function markText(text,phrase){
  const start=text.indexOf(phrase)
  if(start<0)return escapeHTML(text)
  return escapeHTML(text.slice(0,start))+'<mark>'+escapeHTML(phrase)+'</mark>'+escapeHTML(text.slice(start+phrase.length))
}
function renderResults() {
  const q=plain(filters.q)
  const mode=filters.onlyMissing
  const results=(mode?missing:review).filter(({l,a,c,original})=>
    (!filters.law||l.seq==filters.law)&&
    (mode||filters.reason===''||c.reasons.includes(filters.reason))&&
    (!q || plain(l.name+a.title+(original||a.lines.join(''))).includes(q)))
  const pages=Math.max(1,Math.ceil(results.length/15))
  const page=filters.page=Math.min(filters.page,pages-1)
  const pagination=pageControls(page,pages)
  $('resultList').innerHTML='<div class="resultTitle"><strong>'+fmt(results.length)+(mode?'개 조문':'건')+'</strong>'+pagination+'</div>'+
    (results.length?'<div class="results">'+results.slice(page*15,page*15+15).map(({l,a,href,c,original})=>{
      const reason=mode?null:(filters.reason||c.reasons[0])
      return '<a class="result" href="'+href+'"><div class="resultRef"><strong>'+escapeHTML(l.name)+'</strong><span>'+escapeHTML(a.title)+' '+(c?.n?numberLabel(c):'')+'</span></div>'+
        '<div class="resultText">'+(mode?escapeHTML(a.lines[0]):markText(original,c.unsplit[reason]))+'</div>'+
        (!mode?'<div class="tags">'+c.reasons.map(chip).join('')+'<span>'+criteria[reason].why+'</span></div>':'')+icon('arrowRight')+'</a>'
    }).join('')+'</div>'+pagination:'<div class="empty">선택한 조건에 맞는 결과가 없습니다.</div>')
}
function openSearch(isJump){
  jump=isJump
  $('query').value=''
  $('query').placeholder=jump?current.l.name+' 조 번호 또는 제목':'법령명, 조 번호, 본문, Lean 정의 검색'
  $('searchBox').showModal()
  $('query').focus()
  find()
}
function find(){
  const q=plain($('query').value)
  const parts=q.match(/^(.*?)(?:제)?(\d+)(?:조)?(?:(?:의|-)(\d+))?$/)
  const exact=parts?'제'+parts[2]+'조'+(parts[3]?'의'+parts[3]:''):''
  const results=searchIndex.filter(({l,a,term})=>{
    if(jump&&l!==current.l)return false
    if(!q) return jump||a.num==='제1조'||a.num==='본문'
    return (parts&&plain(l.name).includes(parts[1])&&a.num===exact)||(jump?plain(a.title):term).includes(q)
  })
  if(parts)results.sort((x,y)=>Number(y.a.num===exact)-Number(x.a.num===exact))
  const visible=results.slice(0,jump?results.length:80)
  $('found').innerHTML='<p>'+(jump?'조문 이동':!q?'법령 바로가기':fmt(results.length)+'건'+(visible.length<results.length?' · 상위 80건 표시':''))+'</p>'+
    (visible.map(({l,a,href})=>{
      if(guideMode)href=href.replace('#read/','#apply/')
      const line=q&&a.lines.find(s=>plain(s).includes(q))
      return '<a href="'+href+'"><strong>'+(!jump?escapeHTML(l.name)+' ':'')+escapeHTML(a.title)+'</strong><small>'+escapeHTML((line||a.lines[0]).slice(0,110))+'</small></a>'
    }).join('')||'<div class="empty">검색 결과가 없습니다.</div>')
  $('found').scrollTop=0
}
function showMore(type){
  const l=current.l
  $('moreTitle').textContent=type==='checks'?'Lean 모순 검사 기준':type==='method'?'번역 상태 표시 기준':l.name+' '+(type==='preamble'?'전문':'부칙')
  $('moreBody').innerHTML=type==='checks'?
    '<p><strong>적용 순서</strong>는 같은 사안과 조문에 한정합니다. 헌법, 법률, 대통령령, 총리령·부령 순으로 상위 기준을 확인합니다. 같은 단계에서는 명시적 특례가 가리키는 조·항과 적용 조건이 맞아야 우선합니다. 양쪽이 서로를 지목하면 판단을 보류합니다.</p>'+
    '<p><strong>적용 근거</strong>에는 본문·항에서 찾은 인용과 다른 법률과의 관계 문구가 포함됩니다. 복잡한 인용과 단서는 원문을 대조해야 합니다. 위임 여부와 범위, 사적 약정의 효력은 별도로 검토하세요.</p>'+
    '<p><strong>조문 간</strong>에는 서로 다른 조의 규칙을 비교합니다. 적용 조건과 예외가 같고 행위 문구가 대응할 때 의무·허용과 금지의 충돌을 찾습니다. 수치는 대상 문구와 단위가 같고 두 범위에 공통된 자연수가 없을 때 표시합니다.</p>'+
    '<p><strong>정의와 약칭</strong>은 각 시행본에서 찾습니다. 같은 ‘청소년’도 청소년 기본법 제3조제1호와 청소년 보호법 제2조제1호처럼 정의 근거가 다르면 따로 비교합니다. 연결하지 못한 용어는 문구가 같아도 의미가 다를 수 있습니다.</p>'+
    '<p><strong>위원의 소속</strong>은 장·조 제목과 앞선 항의 위원회 명칭, 법령 안의 약칭을 통해 구분합니다. 예를 들어 중앙선거관리위원의 임기 6년과 학교도서관진흥위원의 임기 3년은 소속이 달라 충돌로 보지 않습니다. 소속을 찾지 못하면 같은 조 안에서만 비교합니다.</p>'+
    '<p><strong>임원의 임기</strong>는 법인명과 직위를 함께 비교합니다. 소속이 생략되면 해당 법률명이나 장 제목을 설립·법인격 조항의 약칭과 대조합니다. 예를 들어 총포ㆍ화약안전기술협회와 교정공제회의 이사장은 소속이 다릅니다.</p>'+
    '<p><strong>조문 내부</strong>에는 한 조의 여러 항 사이의 충돌, 한 문장의 서로 어긋나는 수치 범위, 같은 적용 조건과 배제 조건을 표시합니다.</p>'+
    '<p><strong>개별 Lean 명제</strong>는 정의마다 독립적으로 검사합니다. 명제 자체, 전제 또는 전제와 결론을 함께 가정해 모순을 증명하고 Lean 커널이 확인한 경우에만 그 이유를 표시합니다.</p>'+
    '<p><strong>검사 범위</strong>에는 삭제되지 않은 본문이 들어갑니다. 문구 대조에서는 열거 항목이나 미분리 문장이 딸린 경우를 건너뜁니다. 문맥에 따라 같은 단어의 뜻이 달라지거나 표현이 다르면 오탐과 누락이 생길 수 있습니다. 전문·부칙과 명시되지 않은 우선관계는 별도로 확인하세요.</p>':
    type==='method'?
    '<p><strong>용어 선언</strong>은 법령별 용어와 근거 조항, 정의 문언을 담습니다. <strong>설치 선언</strong>은 기관의 명칭과 설치 근거를 기록합니다. 설치 의무·재량 표시는 해당 문구를 읽은 결과로, 실제 설치 여부나 적용 조건은 별도로 확인해야 합니다.</p>'+
    '<p><strong>개별 정의</strong>는 조문에 명시된 내용 중 일부를 직접 옮긴 Lean 코드입니다. 파일의 공통 자료형과 보조 정의는 GitHub에서 볼 수 있습니다.</p>'+
    '<p><strong>문장별 구조</strong>는 번호 없는 본문이나 한 항을 단위로 표시합니다. 조건·단서 및 문장 끝 표현을 자동으로 분리합니다. 호와 목은 원문에서 함께 확인하세요.</p>'+
    '<p><strong>문장별 명제</strong>는 번역자가 각 문장에 대응시킨 Lean 정의의 명제를 보여 줍니다. 헌법 제12조제1항은 첫 문장에 1개, 둘째 문장에 2개가 대응합니다. 정의 이름을 누르면 해당 코드가 열립니다.</p>'+
    '<p><strong>소속·정의·약칭</strong> 아래의 링크를 누르면 번역에 사용한 근거 조문이 열립니다. 해당 시행본의 본문과 호·목에서 용어를 찾습니다. 단서와 다른 법령의 인용은 원문을 확인하세요.</p>'+
    '<p><strong>미분리 문장</strong>은 자동 분석에서 확인할 문구입니다. 원문과 명제를 문장별로 연결하면 여러 문장 미분리에서 제외하고, 조건·단서는 각 문장 안에서 다시 검사합니다. 여러 유형이 겹쳐도 한 항은 한 번만 셉니다.</p>'+
    reasons.map(k=>'<p>'+chip(k)+' '+criteria[k].why+'</p>').join('')+
    '<p>‘정당한 사유’ 같은 표현이나 준용·위임 문구만으로 표시하지 않습니다. 같은 조의 다른 항이나 일부 요건에 개별 정의가 있어도 미분리 표시가 남을 수 있습니다.</p>'+
    '<p>개별 정의 없는 조문은 삭제 표시와 이동 기록만 남은 조문을 제외한 별도 목록에서 볼 수 있습니다. 전문과 부칙은 미분리 문장 집계에서 제외합니다.</p>':
    (type==='preamble'?[l.preamble]:l.addenda).map(t=>'<p class="extra">'+escapeHTML(t)+'</p>').join('')
  $('more').showModal()
  $('moreBody').scrollTop=0
}
async function copyText(source) {
  const a=current.l.articles[current.j]
  const value=source==='code'?leanSource(current.l,a):a.title+'\n'+a.lines.join('\n')
  let ok=false
  try{await navigator.clipboard.writeText(value);ok=true}
  catch{
    const field=document.createElement('textarea')
    field.value=value
    document.body.append(field)
    field.select()
    ok=document.execCommand('copy')
    field.remove()
  }
  toast(ok?'복사했습니다.':'복사 권한을 확인해 주세요.')
}
function toast(message){
  $('toast').textContent=message
  $('toast').classList.add('visible')
  clearTimeout(toastTimer)
  toastTimer=setTimeout(()=>$('toast').classList.remove('visible'),1800)
}
function step(n){
  if(current.l.articles[current.j+n])location.hash='read/'+current.l.seq+'/'+(current.j+n)
}
function render(){
  const [route,seq,index,focus]=location.hash.slice(1).split('/')
  guideMode=route==='apply'
  $('main').onclick=null
  reviewMode=route==='review'
  checksMode=route==='checks'
  document.body.classList.remove('menuOpen')
  document.querySelectorAll('dialog[open]').forEach(d=>d.close())
  if(guideMode){
    const l=laws.find(l=>l.seq==seq)
    const a=l?.articles[+index]
    if(a&&!draft.source&&!draft.answers.length&&!draft.held&&!draft.text&&!$('guideTab').classList.contains('selected'))draft.topic=suggestedTopic(l,a)
    draft.source=a?{l,a,href:'#read/'+l.seq+'/'+index}:null
    $('guideTab').href=a?location.hash:'#apply'
    renderGuide()
  }else if(checksMode){
    const law=laws.find(l=>l.seq==seq)?seq:''
    if(checks.law!==law)checks.page=0
    checks.law=law
    renderChecks()
  }else if(reviewMode){
    const law=laws.find(l=>l.seq==seq)?seq:''
    if(filters.law!==law)filters.page=0
    filters.law=law
    renderReview()
  }else{
    const l=laws.find(l=>l.seq==seq)||current.l
    const j=seq?(l.articles[+index]?+index:0):current.j
    current={l,j}
    renderRead(l,j,Number(focus))
    $('readTab').href='#read/'+l.seq+'/'+j
  }
  $('guideTab').classList.toggle('selected',guideMode)
  $('readTab').classList.toggle('selected',!guideMode&&!reviewMode&&!checksMode)
  $('checksTab').classList.toggle('selected',checksMode)
  $('reviewTab').classList.toggle('selected',reviewMode)
  lawList()
  $('laws').querySelector('[aria-current]')?.scrollIntoView({block:'nearest'})
  window.scrollTo(0,0)
}
document.addEventListener('click',e=>{
  const el=e.target.closest('button,a,dialog')
  if(!el)return
  const ds=el.dataset
  if(el.tagName==='A'){
    $('searchBox').close()
    document.body.classList.remove('menuOpen')
    if(el.classList.contains('flag'))Object.assign(filters,{onlyMissing:false,page:0,q:'',reason:''})
    if(el.hash===location.hash&&el.hash)render()
  }
  if(ds.close!==undefined)el.closest('dialog').close()
  if(ds.page){
    if(checksMode){checks.page+=+ds.page;renderChecks()}
    else{filters.page+=+ds.page;renderResults()}
    window.scrollTo(0,0)
  }
  if(ds.scope){checks.scope=ds.scope;checks.page=0;renderChecks()}
  if(ds.mode){filters.onlyMissing=ds.mode==='missing';filters.page=0;renderReview()}
  if(ds.step)step(+ds.step)
  if(ds.copy)copyText(ds.copy)
  if(ds.more)showMore(ds.more)
  if(e.target===el&&el.tagName==='DIALOG'){
    const r=el.getBoundingClientRect()
    if(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom)el.close()
  }
})
$('toggle').onclick=()=>document.body.classList.toggle('menuOpen')
$('shade').onclick=()=>document.body.classList.remove('menuOpen')
$('openSearch').onclick=()=>openSearch(false)
$('query').oninput=find
$('query').onkeydown=e=>{if(e.key==='Enter'&&!e.isComposing){e.preventDefault();$('found').querySelector('a')?.click()}}
document.onkeydown=e=>{
  if(e.key==='Escape')document.body.classList.remove('menuOpen')
  if(document.querySelector('dialog[open]')||e.target.matches('input,select,textarea')||e.metaKey||e.ctrlKey||e.altKey)return
  if(e.key==='/'){e.preventDefault();openSearch(false)}
  if(!guideMode&&!reviewMode&&!checksMode&&['ArrowLeft','ArrowRight'].includes(e.key))step(e.key==='ArrowLeft'?-1:1)
}
window.addEventListener('hashchange',render)
render()
