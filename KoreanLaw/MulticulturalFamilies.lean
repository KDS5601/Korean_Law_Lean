import KoreanLaw.Core

/-! 다문화가족지원법 -/

namespace KoreanLaw.MulticulturalFamilies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘아동ㆍ청소년’의 정의 중 ‘24세 이하’. -/
abbrev bound2i3 (age : Nat) : Prop :=
  age ≤ 24

/-- 제3조의2제1항. 다문화가족 지원을 위한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 다문화가족 지원을 위한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5

/-- 제3조의2제6항. 다문화가족 지원을 위한 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의3제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의3제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual3s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조의4제3항. 다문화가족정책위원회의 설치 중 ‘20명 이내’. -/
abbrev bound3s4p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제4조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 아동ㆍ청소년 보육ㆍ교육 등 중 ‘18세 미만’. -/
abbrev bound10p3 (age : Nat) : Prop :=
  age < 18

/-- 제15조의2제2항. 정보 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MulticulturalFamilies
