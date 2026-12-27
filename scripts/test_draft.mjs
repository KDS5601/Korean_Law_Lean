// Run with node --test scripts/test_draft.mjs in the Lean toolchain environment.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { execFileSync } from 'node:child_process'
import { translateDraft } from '../web/draft.mjs'

const samples = []
function example(input, checks='') {
  const result = translateDraft(input)
  const ns = 'Example'+samples.length
  samples.push(`namespace ${ns}\n${result.code}\n${checks}\nend ${ns}`)
  return result
}

test('빈 문안에는 코드를 만들지 않는다', () => {
  assert.equal(translateDraft(' \n\t').code, '')
})

test('조·항, 월별 의무, 조건, 단서, 한 항의 두 문장을 구분한다', () => {
  const {rows, code} = example(`제3조의2(자료 제출)
① 모든 주민은 매월 소득자료를 시장에게 제출하여야 한다. 다만, 재난이 발생한 경우에는 그러하지 아니하다.
② 시장은 신청을 받은 경우에는 통지할 수 있다. 시장은 자료를 공개하여서는 아니 된다.`)
  assert.deepEqual(rows.map(r=>r.kind), ['의무','허용','금지'])
  assert.deepEqual(rows.map(r=>r.para), ['①','②','②'])
  assert.ok(rows.every(r=>r.ref==='제3조의2'))
  assert.match(code, /∀ x t, «해당» x t "주민" ∧ ¬ «사실» x t "재난이 발생한 경우에는" →\s+«의무» x t "소득자료를 시장에게 제출"/)
  assert.match(code, /«사실» x "신청을 받은 경우에는" →\s+«허용» x "통지"/)
  assert.match(code, /«금지» x "자료를 공개"/)
})

test('기산점과 기한은 효과에 붙이고 시점 경계를 Lean으로 검사한다', () => {
  const {code} = example('제4조제1항 시장은 신청을 받은 날부터 7일 이내에 신청인에게 통지해야 한다.', `
example (d : Nat) :
    Draft.rule1 (α := Unit) (fun _ _ => True) (fun _ _ _ _ bound => bound d) ↔ d ≤ 7 := by
  simp [Draft.rule1]`)
  assert.match(code, /제4조 · 제1항/)
  assert.match(code, /«의무» x "신청인에게 통지" "신청을 받은 날부터" "일" \(fun n => n ≤ 7\)/)
})

test('같은 문안의 후속 정의와 호를 식별하고 다른 문안과 섞지 않는다', () => {
  const {code} = example(`제1조 신청인은 허가를 받아야 한다.
제2조(정의) 이 규칙에서 사용하는 용어의 뜻은 다음 각 호와 같다.
1. “신청인”이란 시에 주소를 둔 사람을 말한다.
2. “주민”이란 관내에 주소지를 둔 사람을 말한다.`)
  assert.match(code,/제2조 · 제1호/)
  assert.match(code,/«해당» x term3 →\s+«의무» x "허가를 받아야 한다"/)
  assert.match(code,/term3 ↔ «해당» x "시에 주소를 둔 사람"/)
  assert.doesNotMatch(example('신청인은 자료를 제출하여야 한다.').code, /term3/)
})

test('동일 직위의 임기도 기관별로 구분한다', () => {
  const {code} = example(`제1조(설치) ① 시장 소속으로 가위원회(이하 “위원회”라 한다)를 둔다.
② 위원의 임기는 3년으로 한다. 위원회는 회의를 소집할 수 있다.
제2조 ① 군수 소속으로 나위원회를 둘 수 있다. ② 위원의 임기는 2년으로 한다.`)
  assert.match(code,/«설치의무» "시장 소속으로" body1/)
  assert.match(code,/«수치» \(body1 \+\+ " 위원의 임기"\) "년" = 3/)
  assert.match(code,/«해당» x body1/)
  assert.match(code,/«설치허용» "군수 소속으로" body4/)
  assert.match(code,/«수치» \(body4 \+\+ " 위원의 임기"\) "년" = 2/)
})

test('수치 조건의 하한과 상한, 계약 문언, 금지를 분리한다', () => {
  const {rows,code}=example(`위원의 수는 5명 이상 10명 미만으로 한다.
임대차기간은 1년으로 한다. 갑은 을에게 매월 차임을 지급한다.
누구든지 개인정보를 공개할 수 없다.`, `
example : Draft.rule1 (fun _ _ => 5) := by decide
example : ¬ Draft.rule1 (fun _ _ => 10) := by decide
example : Draft.rule2 (fun _ _ => 1) := by decide`)
  assert.deepEqual(rows.map(r=>r.kind), ['수치','수치','명시','금지'])
  assert.match(code, /«명시» x t "을에게 차임을 지급한다"/)
  assert.match(code, /∀ x, «금지» x "개인정보를 공개"/)
})

test('불명확한 예외·나열·부정은 원문으로 남긴다', () => {
  const {rows,translated}=example(`① 시장은 자료를 제출하여야 한다. 다만, 기한은 따로 정한다.
② 다음 각 호의 자는 신청하여야 한다.
1. 각 기관의 장
2. 그 밖의 사람
③ 주민은 신고하지 않아도 된다.
④ 주민은 신청할 수 있다.
⑤ 다만, 재난이 발생한 경우에는 그러하지 아니하다.`)
  assert.equal(translated,1)
  assert.equal(rows[3].kind,'허용')
  assert.ok(rows[1].text.includes('2. 그 밖의 사람'))
  assert.equal(rows[4].kind,'원문 유지')
})

test('날짜, 괄호, 따옴표 안에서 문장을 끊지 않고 원문을 안전하게 인용한다', () => {
  const {rows}=example('시장은 명령 등(조례 등을 말한다. 이하 같다)을 2026. 1. 1.부터 통지하여야 한다. 주민은 “첫째다. 둘째다.”를 인용할 수 있다.')
  assert.equal(rows.length,2)
  const {code}=example('"\nend Draft\n#check notACommand\n-- \\b\\n \\f \t\u0000\b\f\u2028 </script><b> \\"')
  assert.doesNotMatch(code,/^#check/m)
  assert.match(code,/def pending1 : String/)
})

test('같은 줄의 다음 조 제목은 주체에서 제외하고 연령과 과태료는 범위로 옮긴다', () => {
  const {rows,code}=example('제1조 “청년”이란 19세 이상 34세 이하인 사람을 말한다. 제2조(신청) 청년은 지원을 신청할 수 있다. 제3조 위반한 자에게는 100만원 이하의 과태료를 부과한다.')
  assert.deepEqual(rows.map(r=>r.ref),['제1조','제2조','제3조'])
  assert.match(code,/«나이» x ≥ 19 ∧ «나이» x ≤ 34/)
  assert.match(code,/«해당» x term1 →\s+«허용» x "지원을 신청"/)
  assert.match(code,/«과태료부과» x \(fun won => won ≤ 1000000\)/)
  const other=example('“아동”이란 18세 미만인 사람을 말한다. “대상자”란 19세 이상인 주민을 말한다.')
  assert.match(other.code,/«나이» x < 18/)
  assert.match(other.code,/«해당» x "19세 이상인 주민"/)
})

test('생성한 모든 예제와 경계값 증명을 Lean 4에서 검사한다', () => {
  const out=execFileSync('lean',['-DautoImplicit=false','-DwarningAsError=true','--stdin'],
    {input:samples.join('\n'),encoding:'utf8'})
  assert.equal(out.trim(),'')
})
