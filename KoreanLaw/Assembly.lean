import KoreanLaw.Core

/-! 집회 및 시위에 관한 법률 -/

namespace KoreanLaw.Assembly

/-- 제6조제1항. 옥외집회ㆍ시위 개시 전 신고서 제출 시간 범위. -/
abbrev filingWindow (hoursBeforeStart : Nat) : Prop :=
  48 ≤ hoursBeforeStart ∧ hoursBeforeStart ≤ 720

/-- 제6조제2항. 신고서 접수 즉시 접수 일시를 적은 접수증 교부. -/
abbrev receipt (accepted issuedImmediately timeRecorded : Prop) : Prop :=
  accepted → issuedImmediately ∧ timeRecorded

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 집회 및 시위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 신고서의 보완 등 중 ‘12시간 이내’. -/
abbrev bound7p1 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제8조제1항. 집회 및 시위의 금지 또는 제한 통고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 집회 및 시위의 금지 또는 제한 통고 중 ‘48시간 이내’. -/
abbrev bound8p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제8조제5항. 집회 및 시위의 금지 또는 제한 통고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘10일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제2항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘24시간 이내’. -/
abbrev bound9p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제9조제2항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘24시간 이내’. -/
abbrev bound9p2n2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제11조. 옥외집회와 시위의 금지 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제16조제2항. 주최자의 준수 사항 중 ‘18세 이상’. -/
abbrev bound16p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제16조제4항. 주최자의 준수 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 집회 또는 시위의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제2항. 집회ㆍ시위자문위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제22조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제22조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제2항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제22조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제3항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제22조제4항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound22p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제4항. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount22p4 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제23조제1호. 벌칙 중 ‘1년 이하’. -/
abbrev bound23i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1호. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount23i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제23조제2호. 벌칙 중 ‘6개월 이하’. -/
abbrev bound23i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2호. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount23i2 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제23조제3호. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount23i3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제26조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Assembly
