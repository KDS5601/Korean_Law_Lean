import KoreanLaw.Core

/-! 전자서명법 -/

namespace KoreanLaw.ElectronicSignature

/-- 제3조제1항. 전자적 형태만을 이유로 한 효력 부인 금지. -/
abbrev nonDiscrimination (solelyElectronicForm denied : Prop) : Prop :=
  solelyElectronicForm → ¬denied

/-- 제3조제2항. 법령 또는 당사자의 약정에 따른 전자서명 선택의 효과. -/
abbrev signatureEffect (chosenByLaw chosenByAgreement hasSignatureEffect : Prop) : Prop :=
  chosenByLaw ∨ chosenByAgreement → hasSignatureEffect

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제3항. 운영기준 준수사실의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 평가기관 선정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 평가기관 선정의 취소 등 중 ‘1년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ElectronicSignature
