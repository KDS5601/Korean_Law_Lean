import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 이중상환청구권부 채권 발행에 관한 법률 -/

namespace KoreanLaw.CoveredBonds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .coveredBonds :=
  ⟨"금융회사등", "제2조제1호", "\"금융회사등\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「은행법」에 따른 인가를 받아 설립된 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「한국수출입은행법」에 따른 한국수출입은행\n라. 「중소기업은행법」에 따른 중소기업은행\n마. 「농업협동조합법」에 따른 농협은행\n바. 「수산업협동조합법」에 따른 수협은행\n사. 「한국주택금융공사법」에 따른 한국주택금융공사(이하 \"한국주택금융공사\"라 한다)\n아. 삭제\n자. 그 밖에 다른 법률에 따라 금융업무를 하는 회사로서 대통령령으로 정하는 회사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«적격 발행기관» : LegalTerm .coveredBonds :=
  ⟨"적격 발행기관", "제2조제2호", "\"적격 발행기관\"이란 제1호의 자 중 제4조에 따른 요건을 갖춘 자로서 이 법에 따른 이중상환청구권부 채권을 발행할 수 있는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이중상환청구권부 채권» : LegalTerm .coveredBonds :=
  ⟨"이중상환청구권부 채권", "제2조제3호", "\"이중상환청구권부 채권\"(커버드본드, Covered Bond)이란 발행기관에 대한 상환청구권과 함께 발행기관이 담보로 제공하는 기초자산집합에 대하여 제3자에 우선하여 변제받을 권리를 가지는 채권으로서 이 법에 따라 발행되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기초자산집합» : LegalTerm .coveredBonds :=
  ⟨"기초자산집합", "제2조제4호", "\"기초자산집합\"(커버풀, Cover Pool)이란 이중상환청구권부 채권의 원리금 상환을 담보하는 자산으로서 제5조에 따라 구성되어 제6조제1항제2호에 따라 등록된 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 발행계획·기초자산집합 변경의 사전등록과 경미한 변경의 사후보고. -/
abbrev change (minorByDecree noEffect priorRegistration reportWithinWeek : Prop) : Prop :=
  ((minorByDecree ∧ noEffect) → reportWithinWeek) ∧
    (¬(minorByDecree ∧ noEffect) → priorRegistration)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기초자산집합의 적격요건 중 ‘100분의 105 이상’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 105 * base

/-- 제6조제2항. 이중상환청구권부 채권의 등록 등 중 ‘7일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조제3항. 이중상환청구권부 채권의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제6조제3항. 이중상환청구권부 채권의 등록 등 중 ‘10일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제7조제1항. 발행한도 등 중 ‘100분의 8 이하’. -/
abbrev ratio7p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 8 * base

/-- 제9조제2항. 기초자산집합 감시인의 선임 및 자격요건 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제9조제3항. 기초자산집합 감시인의 선임 및 자격요건 등 중 ‘100분의 75 이상’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제9조제4항. 기초자산집합 감시인의 선임 및 자격요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제4항. 기초자산집합 감시인의 선임 및 자격요건 등 중 ‘100분의 75 이상’. -/
abbrev ratio9p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제9조제5항. 기초자산집합 감시인의 선임 및 자격요건 등 중 ‘100분의 75 이상’. -/
abbrev ratio9p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제15조제1항. 대항요건의 특례 중 ‘2회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제2항. 위험 관리 및 공시 중 ‘1회 이상’. -/
abbrev bound17p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조제1항. 부실금융기관 지정 등 특례 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 부실금융기관 지정 등 특례 중 ‘100분의 75 이상’. -/
abbrev ratio22p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CoveredBonds
