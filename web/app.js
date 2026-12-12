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
const data = JSON.parse($('source').textContent)
const groups = [['기본 법전',data.slice(0,7)],['일반법',data.slice(17)],['기타 법률',data.slice(7,17)]]
const laws=groups.flatMap(([name,ls])=>ls.map(l=>Object.assign(l,{group:name})))
const reasons = ['복합 조건·단서','해석이 필요한 표현','여러 문장','준용·위임','구조 미분리']
const rationale = [
  '조건이나 단서의 범위를 자동으로 나누기 어렵습니다.',
  '구체적 사정에 따라 판단해야 하는 표현이 있습니다.',
  '여러 문장이 한 항에 있어 각각의 효과를 구분해야 합니다.',
  '인용한 규정이나 위임받은 법령의 내용이 필요합니다.',
  '별도 정의가 없고 조건이나 종결 형태도 인식되지 않았습니다.'
]
const tests=[
  /다만[,\s]|그러나 | 경우에는 | 때에는 |제외하고는|불구하고|예외로/,
  /상당한 (?:기간|이유|근거|사유)|합리적(?:인)? (?:사유|이유|범위)|정당한 (?:사유|이유|이익)|선량한 풍속|공공복리|부득이한 (?:사유|경우|사정)|사회질서|현저히|필요하다고 인정|특별한 사정/,
  /[다요]\.\s+\S/,
  /준용|대통령령으로|대법원규칙으로|부령으로|법률로 정|조례로 정/
]
const clean=s=>s.replace(/<[^>]+>/g,'').trim()
const plain=s=>s.toLowerCase().replace(/\s/g,'').replace(/[·ㆍ]/g,'.')
const searchIndex=[], review=[], missing=[]
function numberLabel(c){return c.n?'제'+c.n+'항':'본문'}
for (const l of laws) {
  for (const [j,a] of l.articles.entries()) {
    const href='#read/'+l.seq+'/'+j
    const info={l,a,j,href}
    searchIndex.push({...info,term:plain(l.name+a.title+' '+a.lines.join(' ')+' '+(a.code||''))})
    if(!a.deleted && !a.code) missing.push(info)
    for(const c of a.clauses) {
      c.effect ??= a.lines[c.i]
      c.reasons=[]
      const original=clean(a.lines[c.i]).replace(/^([①-⑳])\s*/,'$1 ')
      for(const [k,re] of tests.entries()) {
        const part = k === 0 || k === 2 ? c.effect : original
        if(re.test(part)) c.reasons.push(k)
      }
      if(!a.code&&!c.form&&!c.when&&!c.except&&!c.reasons.length) c.reasons.push(4)
      if(c.reasons.length) review.push({...info,c,original,href:href+'/'+c.i})
    }
  }
}
let current={l:laws[0],j:0}, reviewMode=false, jump=false, toastTimer
const filters={law:'',reason:'',page:0,onlyMissing:false,q:''}
const link=(s,external=true)=>'<a href="'+escapeHTML(s)+'"'+(external?' target="_blank" rel="noopener"':'')+'>'
function lawList(){
  const q=plain($('filter').value)
  $('laws').innerHTML=groups.map(([name,ls])=>{
    const found=ls.filter(l=>plain(l.name).includes(q))
    if(!found.length)return ''
    return '<h3>'+name+'</h3>'+found.map(l=>{
      const active = reviewMode ? filters.law===String(l.seq) : l===current.l
      return '<a href="'+(reviewMode?'#review/'+l.seq:'#read/'+l.seq+'/0')+'" '+(active?'aria-current="page"':'')+'><span>'+escapeHTML(l.name)+'</span><small>'+fmt(l.articles.length)+'</small></a>'
    }).join('')
  }).join('')||'<p class="noLaw">일치하는 법령이 없습니다.</p>'
}
$('filter').oninput=lawList
$('reviewCount').textContent=fmt(review.length)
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
      .replace(/\b(def|abbrev|structure|inductive|where|deriving|if|then|else|match|with|variable|namespace|end|fun|let|some|none|do|return)\b|\b(Prop|Type|Nat|Bool|Int|Rat|List|String|Option|Array|Vote|Number|Repr|DecidableEq)\b|\b\d+\b|[∀∃→∨∧↔≤≥¬]/g,
      (s,k,t)=>'<b class="'+(k?'key':t?'type':'val')+'">'+s+'</b>')
    return '<span class="line" data-no="'+(i+1)+'">'+(body||' ')+'</span>'
  }).join('')
}
function sourceText(a,focus) {
  return a.lines.map((s,i)=>{
    const note=/^\[/.test(s)
    return '<p id="line'+i+'" class="'+(focus===i?'focus ':'')+(note?'note':/^\d+(의\d+)?\. |^[가-힣]\. /.test(s)?'item':'')+'">'+escapeHTML(s).replace(/^([①-⑳])\s*/,'<span class="para">$1</span> ')+'</p>'
  }).join('')
}
function chip(k){return '<span class="warn">'+reasons[k]+'</span>'}
function structure(c,a,focus) {
  const row=(k,t)=>'<div><dt>'+k+'</dt><dd>'+escapeHTML(t)+'</dd></div>'
  const extracted=c.when||c.except||c.form
  return '<section class="struct '+(focus===c.i?'focused':'')+'"><div class="structTitle"><strong>'+numberLabel(c)+'</strong>'+
    (c.form?'<span class="form">'+c.form+'</span>':'')+c.reasons.map(chip).join('')+'</div>'+
    '<dl>'+(c.when?row('조건',c.when):'')+(c.except?row('예외',c.except):'')+
    row(extracted?'효과':'원문',c.effect)+'</dl>'+
    (c.reasons.length?'<p class="why">'+rationale[c.reasons[0]]+'</p>':'')+'</section>'
}
const sourcePath=l=>'https://github.com/KDS5601/Korean_Law_Lean/blob/main/KoreanLaw/'+l.module+'.lean'
function leanSource(l,a){
  if (a.deleted) return ''
  if (a.code) return a.code
  const code=l.module[0].toLowerCase()+l.module.slice(1)
  const num=a.num.match(/\d+/g).join(' ')
  return 'import KoreanLaw\nopen KoreanLaw\n\n-- '+l.name+' '+a.num+'\n-- 개별 정의가 없어 문장 구조를 조회합니다.\n#eval (article? .'+code+' '+num+').map (·.clauses)\n#check Clause.toProp'
}
function renderRead(l,j,focus){
  const a=l.articles[j]
  const path=clean(a.path).split(' / ').filter(Boolean)
  crumbs([l.group,l.name,...path])
  const nav=(k,dir,title)=>'<button class="step" data-step="'+k+'" aria-label="'+title+'" title="'+title+'" '+(l.articles[j+k]?'':'disabled')+'>'+icon(dir)+'</button>'
  const code=leanSource(l,a)
  const noCode='삭제 표시가 있는 조문입니다.'
  const count=a.clauses.filter(c=>c.reasons.length).length
  document.title=l.name+' '+a.title+' · 한국법 Lean'
  $('main').innerHTML='<div class="headline"><div><h1>'+escapeHTML(l.name)+'</h1><div class="meta">'+icon('calendar')+escapeHTML(l.description.replaceAll('] [','   ·   ').replace(/[\[\]]/g,''))+'</div></div>'+
    '<div class="jump">'+nav(-1,'back','이전 조문')+'<button id="jump" title="조문 이동">'+escapeHTML(a.num)+icon('down')+'</button>'+nav(1,'arrow','다음 조문')+'</div></div>'+
    '<div class="topTools">'+(l.preamble?'<button data-more="preamble">전문</button>':'')+'<button data-more="addenda">부칙 <small>'+l.addenda.length+'</small></button>'+
    link(l.url)+'국가법령정보센터 '+icon('external')+'</a></div>'+
    '<div class="pair"><section class="original box"><div class="boxHead">'+icon('book')+'법령 원문<button class="utility" data-copy="law" aria-label="원문 복사" title="원문 복사">'+icon('copy')+'</button></div>'+
    '<div class="paper"><h2>'+escapeHTML(a.title.replace('조(','조 ('))+'</h2>'+sourceText(a,focus)+'</div></section>'+
    '<section class="lean box"><div class="boxHead">'+icon('code')+'Lean 4'+(code?'<span class="badge">'+(a.code?'개별 정의':'구조 조회')+'</span>':'')+
    (code?'<button class="utility" data-copy="code" aria-label="Lean 코드 복사" title="Lean 코드 복사">'+icon('copy')+'</button>':'')+'</div>'+
    (code?'<pre><code>'+leanHTML(code)+'</code></pre><div class="codeLink">'+link(a.code?sourcePath(l)+'#L'+a.line:sourcePath({module:'Translation'}))+escapeHTML(a.code?l.module:'Translation')+'.lean '+icon('external')+'</a></div>':
    '<div class="noCode">'+icon('code')+'<strong>'+noCode+'</strong>'+'</div>')+'</section></div>'+
    (a.deleted?'':'<div class="secHead"><h2>'+icon('tree')+'문장별 구조</h2>'+(count?'<a class="flag" href="#review/'+l.seq+'">이 법령 검토하기 '+icon('arrow')+'</a>':'')+
      '<button class="help" data-more="method">'+icon('info')+' 표시 기준</button></div><div class="structs">'+a.clauses.map(c=>structure(c,a,focus)).join('')+'</div>')+
    '<footer>개별 정의는 조문의 일부만 다룰 수 있습니다. 문장 구조는 자동으로 분리한 초안입니다.</footer>'
  $('jump').onclick=()=>openSearch(true)
  if(Number.isInteger(focus)){
    const line=$('line'+focus)
    if(line)requestAnimationFrame(()=>line.scrollIntoView({block:'center'}))
  }
}
function renderReview() {
  document.title='검토할 문장 · 한국법 Lean'
  crumbs(['검토할 문장',laws.find(l=>l.seq==filters.law)?.name||'전체 법령'])
  const mode=filters.onlyMissing
  $('main').innerHTML='<div class="reviewHead"><h1>검토할 문장</h1><button class="help" data-more="method">'+icon('info')+' 선정 기준</button></div>'+
    '<p class="sub">원문을 Lean으로 옮길 때 문장 구조나 표현을 살펴볼 곳입니다. 법적 모순이나 오류를 판정한 결과는 아닙니다.</p>'+
    '<div class="modes"><button data-mode="review" class="'+(mode?'':'active')+'">문장 검토 후보 <small>'+fmt(review.length)+'</small></button>'+
    '<button data-mode="missing" class="'+(mode?'active':'')+'">개별 정의 없는 조문 <small>'+fmt(missing.length)+'</small></button></div>'+
    '<div class="filters"><select id="selLaw" aria-label="검토 법령"><option value="">전체 법령</option>'+
    groups.map(([group,ls])=>'<optgroup label="'+group+'">'+ls.map(l=>'<option value="'+l.seq+'">'+escapeHTML(l.name)+'</option>').join('')+'</optgroup>').join('')+'</select>'+
    (mode?'':'<select id="reason" aria-label="검토 사유"><option value="">모든 사유</option>'+reasons.map((r,k)=>'<option value="'+k+'">'+r+'</option>').join('')+'</select>')+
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
function markText(text,reason){
  const re=reason===2?/(?<=[다요]\.\s)[^.]+(?:\.|$)/:
    reason===3?/(?:준용|대통령령으로|대법원규칙으로|부령으로|법률로 정|조례로 정)[^.,\s]*/:tests[reason]
  if(!re)return escapeHTML(text)
  const m=text.match(re)
  if(!m)return escapeHTML(text)
  return escapeHTML(text.slice(0,m.index))+'<mark>'+escapeHTML(m[0])+'</mark>'+escapeHTML(text.slice(m.index+m[0].length))
}
function renderResults() {
  const q=plain(filters.q)
  const mode=filters.onlyMissing
  const results=(mode?missing:review).filter(({l,a,c,original})=>
    (!filters.law||l.seq==filters.law)&&
    (mode||filters.reason===''||c.reasons.includes(Number(filters.reason)))&&
    (!q || plain(l.name+a.title+(original||a.lines.join(''))).includes(q)))
  const pages=Math.max(1,Math.ceil(results.length/15))
  const page=filters.page=Math.min(filters.page,pages-1)
  const pagination='<div class="pagination"><button data-page="-1" aria-label="이전 목록" '+(page?'':'disabled')+'>'+icon('back')+'</button><span>'+(page+1)+' / '+pages+'</span><button data-page="1" aria-label="다음 목록" '+(page+1===pages?'disabled':'')+'>'+icon('arrow')+'</button></div>'
  $('resultList').innerHTML='<div class="resultTitle"><strong>'+fmt(results.length)+(mode?'개 조문':'건')+'</strong>'+pagination+'</div>'+
    (results.length?'<div class="results">'+results.slice(page*15,page*15+15).map(({l,a,href,c,original})=>{
      const reason=mode?null:filters.reason===''?c.reasons[0]:+filters.reason
      return '<a class="result" href="'+href+'"><div class="resultRef"><strong>'+escapeHTML(l.name)+'</strong><span>'+escapeHTML(a.title)+' '+(c?.n?numberLabel(c):'')+'</span></div>'+
        '<div class="resultText">'+(mode?escapeHTML(a.lines[0]):markText(original,reason))+'</div>'+
        (!mode?'<div class="tags">'+c.reasons.map(chip).join('')+'<span>'+rationale[reason]+'</span></div>':'')+icon('arrowRight')+'</a>'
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
    if(!q) return jump||a.num==='제1조'
    return (parts&&plain(l.name).includes(parts[1])&&a.num===exact)||(jump?plain(a.title):term).includes(q)
  })
  if(parts)results.sort((x,y)=>Number(y.a.num===exact)-Number(x.a.num===exact))
  const visible=results.slice(0,jump?results.length:80)
  $('found').innerHTML='<p>'+(jump?'조문 이동':!q?'법령 바로가기':fmt(results.length)+'건'+(visible.length<results.length?' · 상위 80건 표시':''))+'</p>'+
    (visible.map(({l,a,href})=>{
      const line=q&&a.lines.find(s=>plain(s).includes(q))
      return '<a href="'+href+'"><strong>'+(!jump?escapeHTML(l.name)+' ':'')+escapeHTML(a.title)+'</strong><small>'+escapeHTML((line||a.lines[0]).slice(0,110))+'</small></a>'
    }).join('')||'<div class="empty">검색 결과가 없습니다.</div>')
  $('found').scrollTop=0
}
function showMore(type){
  const l=current.l
  $('moreTitle').textContent=type==='method'?'번역과 검토 기준':l.name+' '+(type==='preamble'?'전문':'부칙')
  $('moreBody').innerHTML=type==='method'?
    '<p><strong>개별 정의</strong>는 조문에 명시된 내용 중 일부를 직접 옮긴 Lean 코드입니다. 파일의 공통 자료형과 보조 정의는 GitHub에서 볼 수 있습니다.</p>'+
    '<p><strong>문장별 구조</strong>는 번호 없는 본문이나 한 항을 단위로 표시합니다. 조건·단서 및 문장 끝 표현을 자동으로 분리합니다. 호와 목은 원문에서 함께 확인하세요.</p>'+
    '<p><strong>검토 후보</strong>에는 다음에 해당하는 본문과 항이 한 번씩 들어갑니다. 사유는 겹칠 수 있고, 이미 개별 정의가 있는 조문도 포함됩니다.</p>'+
    reasons.map((r,i)=>'<p>'+chip(i)+' '+rationale[i]+'</p>').join('')+
    '<p>개별 정의 없는 조문은 삭제 표시를 제외한 별도 목록에서 볼 수 있습니다. 전문과 부칙은 검토 후보 집계에 포함되지 않습니다.</p>':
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
  $('toast').textContent=ok?'복사했습니다.':'복사 권한을 확인해 주세요.'
  $('toast').classList.add('visible')
  clearTimeout(toastTimer)
  toastTimer=setTimeout(()=>$('toast').classList.remove('visible'),1800)
}
function step(n){
  if(current.l.articles[current.j+n])location.hash='read/'+current.l.seq+'/'+(current.j+n)
}
function render(){
  const [route,seq,index,focus]=location.hash.slice(1).split('/')
  reviewMode=route==='review'
  document.body.classList.remove('menuOpen')
  document.querySelectorAll('dialog[open]').forEach(d=>d.close())
  if(reviewMode){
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
  $('readTab').classList.toggle('selected',!reviewMode)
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
    if(el.hash===location.hash&&el.hash)render()
  }
  if(ds.close!==undefined)el.closest('dialog').close()
  if(ds.page){filters.page+=+ds.page;renderResults();window.scrollTo(0,0)}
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
  if(!reviewMode&&['ArrowLeft','ArrowRight'].includes(e.key))step(e.key==='ArrowLeft'?-1:1)
}
window.addEventListener('hashchange',render)
render()
