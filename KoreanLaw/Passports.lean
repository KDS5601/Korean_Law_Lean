import KoreanLaw.Core

/-! 여권법 -/

namespace KoreanLaw.Passports

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2. 관용여권의 발급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의3. 외교관여권의 발급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제5조제1항제1호. 여권의 유효기간 중 ‘10년 이내’. -/
abbrev bound5p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제1항제2호. 여권의 유효기간 중 ‘5년 이내’. -/
abbrev bound5p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조제1항제3호. 여권의 유효기간 중 ‘5년 이내’. -/
abbrev bound5p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조의2제2항. 관용여권의 발급 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 단수여권의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항. 단수여권의 발급 중 ‘1년 이내’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제1항. 여권업무의 수행에 필요한 정보의 수집ㆍ보관과 관리 중 ‘3개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제4항. 여권의 발급 신청 중 ‘18세 미만’. -/
abbrev bound9p4 (age : Nat) : Prop :=
  age < 18

/-- 제11조제1항. 여권의 재발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 여권의 재발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 여권의 재발급 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항제1호. 여권의 재발급 중 ‘5년 이내’. -/
abbrev bound11p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제11조제2항제1호. 여권의 재발급 중 ‘2회 이상’. -/
abbrev bound11p2i1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제12조제1항. 여권의 발급 등의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item2s2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제12조제1항제1호. 여권의 발급 등의 거부 중 ‘2년 이상’. -/
abbrev bound12p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제12조제1항제1호. 여권의 발급 등의 거부 중 ‘3년 이상’. -/
abbrev bound12p1i1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제12조의2제1항. 여권의 발급 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제2항제1호. 여권의 발급 등의 제한 중 ‘1년 이상’. -/
abbrev bound12s2p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조의2제2항제2호. 여권의 발급 등의 제한 중 ‘1년 미만’. -/
abbrev bound12s2p2i2 (years : Nat) : Prop :=
  years < 1

/-- 제12조의2제2항제2호. 여권의 발급 등의 제한 중 ‘3년 이상’. -/
abbrev bound12s2p2i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제12조의2제2항제3호. 여권의 발급 등의 제한 중 ‘1년 미만’. -/
abbrev bound12s2p2i3 (years : Nat) : Prop :=
  years < 1

/-- 제12조의2제2항제3호. 여권의 발급 등의 제한 중 ‘3년 미만’. -/
abbrev bound12s2p2i3n2 (years : Nat) : Prop :=
  years < 3

/-- 제13조제1항. 여권의 효력상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9

/-- 제14조제2항. 여권을 갈음하는 증명서 중 ‘1년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 여권정책협의회 중 ‘20명 이내’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제19조제1항. 여권 등의 반납 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘3년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 벌칙 중 ‘1년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Passports
