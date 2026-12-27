import KoreanLaw.Core

/-! 표시ㆍ광고의 공정화에 관한 법률 -/

namespace KoreanLaw.FairAdvertising

/-- 제3조제1항. 두 가지 우려와 금지된 표시ㆍ광고 유형의 결합. -/
abbrev prohibited (misleadingRisk tradeOrderRisk falseOrExaggerated deceptive unfairComparison
    disparaging : Prop) : Prop :=
  misleadingRisk ∧ tradeOrderRisk ∧
    (falseOrExaggerated ∨ deceptive ∨ unfairComparison ∨ disparaging)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 중요정보의 고시 및 통합공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제3항. 표시ㆍ광고 내용의 실증 등 중 ‘15일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems7s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제7조의5제1항. 이행강제금 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount7s5p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제8조제3항. 임시중지명령 중 ‘7일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제4항. 표시ㆍ광고의 자율규약 중 ‘60일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제17조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 벌칙 중 ‘2년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare19 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제20조제1항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제20조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount20p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제20조제2항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p2n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제3항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제3항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount20p3n2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제20조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount20p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FairAdvertising
