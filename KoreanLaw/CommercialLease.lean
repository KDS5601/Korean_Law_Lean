import KoreanLaw.Core

/-! 상가건물 임대차보호법 -/

namespace KoreanLaw.CommercialLease

/-- 제3조제1항. 건물 인도와 사업자등록 신청을 모두 마친 다음 날부터의 대항력. -/
abbrev opposable (delivered businessRegistrationApplied : Prop) (elapsedDays : Nat) : Prop :=
  delivered ∧ businessRegistrationApplied ∧ 1 ≤ elapsedDays

/-- 제9조제1항. 약정 기간이 없거나 1년 미만인 경우와 임차인의 단기 약정 주장. -/
def termMonths (agreed : Option Nat) (tenantInvokesShortTerm : Bool) : Nat :=
  match agreed with
  | none => 12
  | some months => if tenantInvokesShortTerm then months else max 12 months

/-- 제9조제2항. 종료 후 보증금을 돌려받을 때까지의 임대차 관계 존속. -/
abbrev continuation (ended depositReturned continues : Prop) : Prop :=
  ended ∧ ¬depositReturned → continues

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제6항. 보증금의 회수 중 ‘7일 이내’. -/
abbrev bound5p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조제8항. 보증금의 회수 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 임대차기간 등 중 ‘1년 미만’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years < 1

/-- 제9조제1항. 임대차기간 등 중 ‘1년 미만’. -/
abbrev bound9p1n2 (years : Nat) : Prop :=
  years < 1

/-- 제10조의4제1항. 권리금 회수기회 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제2항. 권리금 회수기회 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제4항. 권리금 회수기회 보호 등 중 ‘3년 이내’. -/
abbrev bound10s4p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조의5. 권리금 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 차임 등의 증감청구권 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의2제1항. 폐업으로 인한 임차인의 해지권 중 ‘3개월 이상’. -/
abbrev bound11s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조의2제2항. 상가건물임대차위원회 중 ‘10명 이상 15명 이하’. -/
abbrev bound14s2p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제14조의2제4항. 상가건물임대차위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조의2제4항. 상가건물임대차위원회 중 ‘1명 이상’. -/
abbrev bound14s2p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조의2제4항. 상가건물임대차위원회 중 ‘2분의 1 이상’. -/
abbrev ratio14s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제14조의2제4항제1호. 상가건물임대차위원회 중 ‘5년 이상’. -/
abbrev bound14s2p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조의2제4항제2호. 상가건물임대차위원회 중 ‘5년 이상’. -/
abbrev bound14s2p4i2 (years : Nat) : Prop :=
  years ≥ 5

end KoreanLaw.CommercialLease
