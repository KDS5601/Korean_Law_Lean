import KoreanLaw.Core

/-! 노동감독관 직무집행법 -/

namespace KoreanLaw.LaborInspection

/-- 제14조제1항. 현직ㆍ전직 중앙노동감독관의 직무상 비밀 공개ㆍ누설 금지. -/
abbrev secrecy (currentInspector formerInspector disclosed leaked : Prop) : Prop :=
  currentInspector ∨ formerInspector → ¬disclosed ∧ ¬leaked

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제17조제1항. 사업장 감독 종합시행계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 연례보고서 발간 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조제1항. 권한의 위임과 지방노동감독관 중 ‘30명 미만’. -/
abbrev bound28p1 (people : Nat) : Prop :=
  people < 30

/-- 제28조제9항. 권한의 위임과 지방노동감독관 중 ‘매년’의 주기. -/
abbrev annual28p9 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 징계의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 노동감독관에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제2항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LaborInspection
