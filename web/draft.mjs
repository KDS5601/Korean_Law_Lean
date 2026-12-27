// Closed templates only. Draft text may occur in Lean string literals, never in
// identifiers, comments or commands. No user-provided Lean is evaluated.
function literal(value) {
  return JSON.stringify(value.toWellFormed ? value.toWellFormed() : value)
    .replace(/\\(?:\\|"|b|f)/g, s => s === '\\b' ? '\\u0008' : s === '\\f' ? '\\u000c' : s)
    .replace(/[\u007f-\u009f\u2028-\u202e\u2066-\u2069]/g,
      c => '\\u' + c.charCodeAt(0).toString(16).padStart(4, '0'))
}

const pairs = {'(':')', '（':'）', '[':']', '「':'」', '『':'』', '“':'”', '‘':'’', '"':'"'}
const article = /^(제\s*\d+\s*조(?:의\s*\d+)?)(?:\s*(제\s*\d+\s*항))?(?=\s|[(①-⑳㉑-㉟㊱-㊿]|$)/
const paragraph = /^[①-⑳㉑-㉟㊱-㊿]/
const item = /^(?:\d+(?:의\d+)?\.|[가-하]\.|\d+\))\s/
const simplify = text => text.trim().replace(/\s+/g,' ')

// Split at top-level sentence endings only. Dates, decimal points and quoted
// definitions can contain periods. Keep the article and paragraph on every row.
function splitText(text) {
  const units = [], stack = []
  let buffer = '', ref = '', para = '', bad = false
  function flush() {
    let body = simplify(buffer)
    const head = body.match(article)
    if (head) {
      ref = head[1].replace(/\s/g,'')
      para = (head[2] || '').replace(/\s/g,'')
      body = body.slice(head[0].length).trimStart().replace(/^\([^()]*\)\s*/,'')
    }
    if (body) units.push({body, ref, para, bad:bad || !!stack.length})
    buffer = ''
    bad = false
    stack.length = 0
  }
  for (let line of text.replace(/\r\n?/g,'\n').split('\n')) {
    line = line.trim()
    if (!line) { flush(); continue }
    if (article.test(line) || item.test(line) || paragraph.test(line)) flush()
    if (buffer && !stack.length && /다$/.test(buffer)) flush()
    if (buffer) buffer += ' '
    for (let i=0; i<line.length; i++) {
      const ch = line[i]
      if (!stack.length && paragraph.test(ch)) {
        flush()
        para = ch
        continue
      }
      if (ch === stack.at(-1)) stack.pop()
      else if (pairs[ch]) stack.push(pairs[ch])
      else if (/[)）\]」』”’]/.test(ch)) bad = true
      buffer += ch
      if (!stack.length && (ch === '。' || ch === '.' && /[다요]$/.test(line[i-1]))) flush()
    }
  }
  flush()
  return units
}

// A negative proviso can qualify only the immediately preceding sentence of
// the same paragraph. Other provisos and lists stay together for manual work.
function provisions(text) {
  const out = []
  for (const unit of splitText(text)) {
    const prev = out.at(-1)
    const same = prev && unit.ref === prev.ref && unit.para === prev.para
    if (same && /^(다만|그러나)[, ]/.test(unit.body)) {
      const ex = unit.body.match(/^(?:다만|그러나),? (.+(?:경우|때)(?:에는|에|는)?) 그러하지 (?:아니하다|않는다)[.。]?$/)
      if (ex && !prev.exception && !unit.bad) prev.exception = ex[1]
      else prev.bad = true
      prev.text += ' ' + unit.body
    } else if (same && item.test(unit.body) && !/^[^ ]+ [“"]/.test(unit.body) && (prev.list || /다음 각 (?:호|목)/.test(prev.body))) {
      prev.list = prev.bad = true
      prev.text += '\n' + unit.body
    } else {
      const number = unit.body.match(/^(\d+)(의\d+)?\. /)
      const sub = number ? '제'+number[1]+'호'+(number[2] || '') : ''
      out.push({...unit, sub, text:unit.body})
    }
  }
  return out
}

const comparisons = {'이상':'≥', '초과':'>', '이하':'≤', '이내':'≤', '미만':'<'}
const measure = /^(.+?)(?:은|는|이|가) (\d{1,12})\s*(개월|시간|일|주|년|명|인|회|세|원|만원|건|분)\s*(이상|초과|이하|이내|미만)?(?:\s+(\d{1,12})\s*\3\s*(이하|미만))?(?:으로 한다|로 한다|이다|이어야 한다|여야 한다)$/
const definition = /^(?:이 (?:조례|규칙|규정|법|계약|약정)(?:에서|에서 사용하는) )?[“"]([^”"]+)[”"](?:이?란|이?라 함은) (.+?)(?:을|를) 말한다$/
// Only a complete age definition licenses a numerical equivalence. Keep
// additional residence, status or exclusion criteria in the original wording.
const ageRange = /^(?:만 )?(\d{1,3})세 (이상|초과)(?: (?:만 )?(\d{1,3})세 (이하|미만))?인? (사람|자)$/
const upperAge = /^(?:만 )?(\d{1,3})세 (이하|미만)인? (사람|자)$/
const installation = /^(?:(.+?(?:에|소속으로|위하여)) )?([가-힣0-9ㆍ· ]+(?:위원회|협의회|심의회|센터))(\(이하 [“"]([^”"]+)[”"]이?라 한다\))?를 (둔다|설치한다|둘 수 있다|설치할 수 있다)$/
const condition = /(?:경우(?:에는|에|는)?|때(?:에는|에|는)?|하면|되면|으면|나면|려면|이면|없는 한)(?=,? )/
// Strip nominal 하다 endings. For other verbs whose conjugation cannot be
// inverted safely, keep the full wording rather than emitting a broken stem.
const modality = [
  ['금지', /(?:하여서는|해서는|해서|하여선) (?:아니 된다|안 된다|안된다)|하지 (?:못한다|말아야 한다)|할 수 없다|하는 것을 금지한다/],
  ['의무', /(?:하여야|해야|하여야만|해야만) 한다|할 의무가 있다/],
  ['허용', /할 수 있다/],
  ['권리', /(?:을|를) 가진다/],
  ['금지', /(?:을|를) 금지한다/],
  ['금지', /서는 (?:아니 된다|안 된다|안된다)|지 못한다|지 말아야 한다| 수 없다/, true],
  ['의무', /야 한다|을 의무가 있다/, true],
  ['허용', / 수 있다/, true],
  ['명시', /(?:지급|납부|제출|통지|반환|교부|신고|제공|공개|보관|부담|배상|준수|이행|인도|상환|입금|송금|사용|작성)한다/, true]
].map(([kind, pattern, keep]) => [kind, new RegExp('(?:'+pattern.source+')$'), keep])

function topic(s, beforeCondition=false) {
  if (s.startsWith('누구든지 ')) return {actor:'누구든지', tail:s.slice(5)}
  const m = s.match(/^(.{1,120}?)(은|는|이|가) (.+)$/)
  if (!m || /[,.;]/.test(m[1])) return null
  if (m[2]==='이' || m[2]==='가') {
    if (beforeCondition || !/(?:장|자|인|원|회|관|부|시|국민|주민|사람|갑|을|기관)$/.test(m[1])) return null
  } else if (/(?:하|되|지|였|있|없|받|라|따르|어야|같|않|경우|때|에게|에서|로서|때부터)$/.test(m[1])) return null
  return {actor:m[1].replace(/^모든 /,''), tail:m[3]}
}

function parse(unit) {
  const s = unit.body.replace(/[.。]$/,'').trim()
  if (!s || unit.bad || s.length>3000 || /^(?:다만|그러나|이 경우|그 경우|그 밖에)[, ]/.test(s)) return null
  const def = s.replace(/^\d+(?:의\d+)?\. /,'').match(definition)
  if (def && !unit.exception) {
    const age = def[2].match(ageRange) || def[2].match(upperAge)
    return {kind:'정의', name:def[1], meaning:def[2], age}
  }
  if (item.test(s) || /(?:에도 불구하고|제외하고|그러하지 아니|다음 각 (?:호|목)|다만[, ]|한다[.。]|하거나 |하며,? |하되,? |하고, |할 수 있고|아니하고|하지 않|하지 아니|없어도|아니하여도)/.test(s)) return null
  const inst = s.match(installation)
  if (inst && !unit.exception && !condition.test(s))
    return {kind:inst[5].includes('수 있다')?'설치허용':'설치의무', name:inst[2], alias:inst[4], owner:inst[1] || ''}
  const fine = s.match(/^(.+?)에게는? (\d{1,10})(만)?원 이하의 과태료를 부과한다$/)
  if (fine && !unit.exception && !condition.test(s))
    return {kind:'과태료',actor:fine[1],maxWon:Number(fine[2])*(fine[3]?10000:1)}
  const bound = s.match(measure)
  if (bound && !unit.exception && !condition.test(s)) {
    const [, subject, n, unitName, op, second, op2] = bound
    if (second && !['이상','초과'].includes(op)) return null
    return {kind:'수치', subject, unitName, n:Number(n), op:comparisons[op] || '=', second:second && Number(second), op2:comparisons[op2]}
  }
  const end = modality.find(([,regex]) => regex.test(s))
  if (!end) return null
  const [kind, suffix, keep] = end
  let rest = keep || /\s$/.test(s.replace(suffix,'')) ? s : s.replace(suffix,'').trim()
  let actor = '', when = ''
  const marker = rest.match(condition)
  if (marker) {
    const first = rest.slice(0, marker.index + marker[0].length)
    rest = rest.slice(first.length).replace(/^,? /,'')
    if (condition.test(rest)) return null
    const after = topic(rest)
    const before = topic(first,true)
    if (before && after) return null
    if (after) { actor = after.actor; when = first; rest = after.tail }
    else if (before) { actor = before.actor; when = before.tail }
    else when = first
  } else {
    const hit = topic(rest)
    if (hit) { actor = hit.actor; rest = hit.tail }
  }
  if (!rest || /(?:하는 한|인 한|시에는|인 경우|할 때|아니할 |아니할$|아니하면|하여야 하고)/.test(rest)) return null
  // The time parameter ranges over the applicable periods, not calendar epochs.
  const cycle = rest.match(/^([^ ]+에게 )?매(월|일|년|주) (.+)$/)
  const deadline = !cycle && rest.match(/^(.*?(?:날부터|날로부터|때부터) )?(\d{1,8})\s*(일|개월|시간|년) 이내에 (.+)$/)
  return {kind, actor, when, exception:unit.exception, cycle:cycle?.[2],
    deadline:deadline ? {anchor:deadline[1]?.trim() || '', n:Number(deadline[2]), unit:deadline[3]} : null,
    action:cycle ? (cycle[1] || '')+cycle[3] : deadline?.[4] || rest}
}

// Definitions apply within this draft. A bare 위원 never inherits the last
// committee across article boundaries or when two bodies share an article.
function context(rows) {
  const terms = new Map(), bodies = new Map()
  for (const r of rows) {
    if (r.kind === '정의') terms.set(r.name, terms.has(r.name) ? null : 'term'+r.id)
    if (r.kind.startsWith('설치')) {
      if (!bodies.has(r.ref)) bodies.set(r.ref, [])
      bodies.get(r.ref).push(r)
    }
  }
  return {
    term: name => terms.get(name) || literal(name),
    role(r, name) {
      const committees = (bodies.get(r.ref) || []).filter(b => b.id < r.id && b.name.endsWith('위원회'))
      const matches = committees.filter(b => [b.name, b.alias].some(n => n && (name===n || name.startsWith(n+' ') || name.startsWith(n+'의 '))))
      if (matches.length === 1) {
        const b = matches[0]
        const base = name.startsWith(b.name) ? b.name : b.alias
        const suffix = name.slice(base.length)
        return suffix ? `(body${b.id} ++ ${literal(suffix)})` : 'body'+b.id
      }
      if (/^(?:위원|위원장|부위원장|위촉위원|상임위원)(?:의 |$)/.test(name) && committees.length === 1)
        return `(body${committees[0].id} ++ ${literal(' '+name)})`
      return this.term(name)
    }
  }
}

function emit(r, index) {
  const {id, kind} = r
  const title = [r.ref, r.para, r.sub, '문장 '+id, kind, r.cycle && '매'+r.cycle].filter(Boolean).join(' · ')
  const lines = ['-- '+title]
  const prop = (params, body) => lines.push(`abbrev rule${id} ${params} : Prop :=\n  ${body}`)
  if (kind === '원문 유지') {
    lines.push(`def pending${id} : String := ${literal(r.text)}`)
  } else if (kind === '정의') {
    if (r.age) {
      const [,from,op,to,op2] = r.age
      const upper = op2 ? ` ∧ «나이» x ${comparisons[op2]} ${Number(to)}` : ''
      prop('{α : Type} («해당» : α → String → Prop) («나이» : α → Nat)',
        `∀ x, «해당» x term${id} ↔ «나이» x ${comparisons[op]} ${Number(from)}${upper}`)
    } else {
      prop('{α : Type} («해당» : α → String → Prop)',
        `∀ x, «해당» x term${id} ↔ «해당» x ${literal(r.meaning)}`)
    }
  } else if (kind.startsWith('설치')) {
    lines.push(`def body${id} : String := ${literal(r.name)}`)
    prop(`(«${kind}» : String → String → Prop)`,
      `«${kind}» ${literal(r.owner)} body${id}`)
  } else if (kind === '과태료') {
    prop('{α : Type} («해당» : α → String → Prop)\n    («과태료부과» : α → (Nat → Prop) → Prop)',
      `∀ x, «해당» x ${index.term(r.actor)} →\n    «과태료부과» x (fun won => won ≤ ${r.maxWon})`)
  } else if (kind === '수치') {
    const value = `«수치» ${index.role(r,r.subject)} ${literal(r.unitName)}`
    const more = r.op2 ? ` ∧\n  ${value} ${r.op2} ${r.second}` : ''
    prop('(«수치» : String → String → Nat)', `${value} ${r.op} ${r.n}${more}`)
  } else {
    const args = [], guards = []
    const x = r.actor ? ' x' : ''
    const t = r.cycle ? ' t' : ''
    const domains = [r.actor && 'α', r.cycle && `«적용${r.cycle}»`].filter(Boolean)
    if (domains.length) args.push('{'+domains.join(' ')+' : Type}')
    const base = [...domains,'String'].join(' → ')
    if (r.actor && r.actor !== '누구든지') {
      args.push(`(«해당» : ${base} → Prop)`)
      guards.push(`«해당»${x}${t} ${index.role(r,r.actor)}`)
    }
    if (r.when || r.exception) args.push(`(«사실» : ${base} → Prop)`)
    if (r.when) guards.push(`«사실»${x}${t} ${literal(r.when)}`)
    if (r.exception) guards.push(`¬ «사실»${x}${t} ${literal(r.exception)}`)
    // The time limit is part of the regulated act. It is not an extra premise
    // that would make the obligation disappear once a deadline is missed.
    const timed = r.deadline ? ' → String → String → (Nat → Prop)' : ''
    args.push(`(«${kind}» : ${base}${timed} → Prop)`)
    const quantifier = domains.length ? `∀${x}${t}, ` : ''
    const premise = guards.length ? guards.join(' ∧ ')+' →\n    ' : ''
    let effect = `«${kind}»${x}${t} ${literal(r.action)}`
    if (r.deadline) {
      const {anchor,n,unit} = r.deadline
      effect += ` ${literal(anchor)} ${literal(unit)} (fun n => n ≤ ${n})`
    }
    prop(args.join('\n    '), quantifier+premise+effect)
  }
  return lines.join('\n')
}

export function translateDraft(text) {
  if (!text.trim()) return {code:'', rows:[], translated:0}
  const rows = provisions(text).map((unit, i) => ({
    ...unit, id:i+1, ...(parse(unit) || {kind:'원문 유지'})
  }))
  const index = context(rows)
  // A definition may be cited before its own article in the source.
  const names = rows.filter(r => r.kind==='정의').map(r => `def term${r.id} : String := ${literal(r.name)}`)
  const blocks = rows.map(r => emit(r,index))
  const translated = rows.filter(r=>r.kind!=='원문 유지').length
  const code = ['namespace Draft', ...names, ...blocks,
    '-- 초안 원문\n'+'def source : String := '+literal(text), 'end Draft\n'].join('\n\n')
  return {code, rows, translated}
}
