import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 향교재산법 -/

namespace KoreanLaw.ConfucianProperty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«향교재산» : LegalTerm .confucianProperty :=
  ⟨"향교재산", "제2조", "이 법에서 “향교재산”이란 향교(鄕校)를 유지하고 운영하기 위하여 조성된 동산(動産)과 부동산, 그 밖의 재산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 향교재단 이사 수. -/
abbrev directors (count : Nat) : Prop :=
  7 ≤ count ∧ count ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 향교재단의 수입의 사용 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 향교재단의 수입의 사용 중 ‘100분의 80 이내’. -/
abbrev ratio6p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 80 * base

/-- 제7조제1항. 향교재단의 이사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 향교재단의 이사 중 ‘7명 이상 15명 이하’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제8조제1항. 허가 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제2항. 허가 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 벌칙 중 ‘2년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제13조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare13 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ConfucianProperty
