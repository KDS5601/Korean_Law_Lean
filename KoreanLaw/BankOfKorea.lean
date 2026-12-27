import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국은행법 -/

namespace KoreanLaw.BankOfKorea

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제11조제1항. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .bankOfKorea :=
  ⟨"금융기관", "제11조제1항", "이 법에서 \"금융기관\"이란 「은행법」 제2조에 따른 은행과 「금융지주회사법」에 따른 은행지주회사를 말한다."⟩

/-- 제12조. 설치 선언. -/
def «설치».«금융통화위원회» : Institution .bankOfKorea :=
  ⟨"금융통화위원회", "제12조", .required, "한국은행에 정책결정기구로서 금융통화위원회를 둔다."⟩

/-- 제77조제2항. 정의 선언. -/
def «정의».«정부대행기관» : LegalTerm .bankOfKorea :=
  ⟨"정부대행기관", "제77조제2항", "제1항에서 \"정부대행기관\"이란 생산ㆍ구매ㆍ판매 또는 배급에 있어서 정부를 위하여 공공의 사업 또는 기능을 수행하는 법인으로서 정부가 지정한 법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제2항. 금융통화위원회의 일반 의결 요건. 특별 규정이 없는 경우. -/
abbrev passes (v : Vote) : Prop :=
  v.valid ∧ 5 ≤ v.present ∧ majority v.yes v.present

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 통화신용정책 운영방향의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems8p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 위원의 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 겸직 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 회의 중 ‘2명 이상’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제2항. 회의 중 ‘5명 이상’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제21조제3항. 회의 중 ‘2명 이상’. -/
abbrev bound21p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조. 위원의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 의결서 작성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 집행간부 중 ‘5명 이내’. -/
abbrev bound32 (people : Nat) : Prop :=
  people ≤ 5

/-- 제38조. 부총재보의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제2항. 임무 중 ‘매년’의 주기. -/
abbrev annual45p2 (years : Nat) : Prop :=
  years = 1

/-- 제56조제2항. 지급준비율의 결정 등 중 ‘100분의 50 이하’. -/
abbrev ratio56p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제64조제1항제1호. 금융기관에 대한 여신업무 중 ‘1년 이내’. -/
abbrev bound64p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제1항제2호. 금융기관에 대한 여신업무 중 ‘1년 이내’. -/
abbrev bound64p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제1항. 금융기관에 대한 긴급여신 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제1항. 금융기관에 대한 긴급여신 중 ‘4명 이상’. -/
abbrev bound65p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제80조제1항. 영리기업에 대한 여신 중 ‘4명 이상’. -/
abbrev bound80p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제82조. 외국환업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제2항. 재의요구권 중 ‘3분의 2 이상’. -/
abbrev ratio89p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제92조제2항. 재의 요구 중 ‘5명 이상’. -/
abbrev bound92p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제95조. 감사원의 감사 중 ‘매년’의 주기. -/
abbrev annual95 (years : Nat) : Prop :=
  years = 1

/-- 제96조제1항. 국회 보고 등 중 ‘2회 이상’. -/
abbrev bound96p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제96조제1항. 국회 보고 등 중 ‘매년’의 주기. -/
abbrev annual96p1 (years : Nat) : Prop :=
  years = 1

/-- 제98조제4항. 예산ㆍ결산 중 ‘2개월 이내’. -/
abbrev bound98p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제99조제1항. 이익금 처분 중 ‘매년’의 주기. -/
abbrev annual99p1 (years : Nat) : Prop :=
  years = 1

/-- 제101조제1항. 대차대조표의 공고 중 ‘20일 이내’. -/
abbrev bound101p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제101조제1항. 대차대조표의 공고 중 ‘2개월 이내’. -/
abbrev bound101p1n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제102조제1항. 연차보고서의 공표 중 ‘3개월 이내’. -/
abbrev bound102p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제104조. 벌칙 중 ‘3년 이하’. -/
abbrev bound104 (years : Nat) : Prop :=
  years ≤ 3

/-- 제104조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount104 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제105조. 벌칙 중 ‘1년 이하’. -/
abbrev bound105 (years : Nat) : Prop :=
  years ≤ 1

/-- 제105조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount105 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제105조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound105s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제105조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount105s2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.BankOfKorea
