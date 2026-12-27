import KoreanLaw.Core

/-! 정보통신산업 진흥법 -/

namespace KoreanLaw.DigitalIndustry

/-- 제30조. 정보통신산업진흥원이 아닌 자의 동일ㆍ유사 명칭 사용 금지. -/
abbrev nameProtection (isAgency sameName similarName : Prop) : Prop :=
  ¬isAgency → ¬sameName ∧ ¬similarName

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정보통신기술진흥 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 연구개발부담금의 부과ㆍ징수 등 중 ‘100분의 1 이내’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제43조제4항. 연구개발부담금의 부과ㆍ징수 등 중 ‘15일 이상’. -/
abbrev bound43p4 (days : Nat) : Prop :=
  days ≥ 15

/-- 제43조제4항. 연구개발부담금의 부과ㆍ징수 등 중 ‘100분의 80 이내’. -/
abbrev ratio43p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 80 * base

/-- 제44조제1항. 기금의 용도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제46조제1항. 정보통신산업의 진흥에 관한 연차보고 중 ‘매년’의 주기. -/
abbrev annual46p1 (years : Nat) : Prop :=
  years = 1

/-- 제46조제2항. 정보통신산업의 진흥에 관한 연차보고 중 각 호의 결합(모두). -/
abbrev allItems46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제50조. 벌칙 중 ‘3년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DigitalIndustry
