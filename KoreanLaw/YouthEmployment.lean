import KoreanLaw.Core

/-! 청년고용촉진 특별법 -/

namespace KoreanLaw.YouthEmployment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘청년’의 정의 중 ‘15세 이상 34세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제5조제1항. 공공기관의 청년 미취업자 고용 의무 중 ‘100분의 3 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제5조제1항. 공공기관의 청년 미취업자 고용 의무 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 청년 미취업자의 취업실태 및 지원계획 공표 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.YouthEmployment
