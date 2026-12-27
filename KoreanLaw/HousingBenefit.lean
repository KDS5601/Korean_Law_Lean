import KoreanLaw.Core

/-! 주거급여법 -/

namespace KoreanLaw.HousingBenefit

/-- 제7조의2제1항. 수급자의 미혼자녀에게 임차료를 분리 지급할 수 있는 요건. -/
abbrev separateRent (age : Nat) (unmarriedChild livesApart : Prop) : Prop :=
  unmarriedChild ∧ 19 ≤ age ∧ age < 30 ∧ livesApart

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수급권자의 범위 중 ‘100분의 43 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 43 * base

/-- 제7조의2제1항. 주거급여의 분리 지급 중 ‘19세 이상 30세 미만’. -/
abbrev bound7s2p1 (age : Nat) : Prop :=
  age ≥ 19 ∧ age < 30

/-- 제11조제1항. 확인조사 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 주거급여신청의 각하 및 주거급여의 중지 중 ‘2회 이상’. -/
abbrev bound14p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조제2항. 주거급여신청의 각하 및 주거급여의 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항제1호. 주거급여신청의 각하 및 주거급여의 중지 중 ‘2회 이상’. -/
abbrev bound14p2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제3항. 주거급여 지급업무의 전산화 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 벌칙 중 ‘5년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.HousingBenefit
