import KoreanLaw.Core

/-! 국토안전관리원법 -/

namespace KoreanLaw.InfrastructureSafety

/-- 제6조제1항. 국토안전관리원 원장 포함 이사와 감사 인원. -/
abbrev officers (presidents directors auditors : Nat) : Prop :=
  presidents = 1 ∧ presidents ≤ directors ∧ directors ≤ 13 ∧ auditors = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 임원 중 ‘13명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제17조제2항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InfrastructureSafety
