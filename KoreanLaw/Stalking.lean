import KoreanLaw.Core

/-! 스토킹범죄의 처벌 등에 관한 법률 -/

namespace KoreanLaw.Stalking

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 긴급응급조치의 승인 신청 중 ‘48시간 이내’. -/
abbrev bound5p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제7조제6항. 긴급응급조치의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 스토킹행위자에 대한 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제12조제1항. 항고 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 항고 중 ‘7일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제2항. 항고장의 제출 중 ‘3일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제17조의3제1항. 피해자등의 신원과 사생활 비밀 누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제17조의6제1항. 피해자보호명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의6제1항. 피해자보호명령 중 ‘90일 이내’. -/
abbrev bound17s6p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조의9제1항. 국선보조인 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 스토킹범죄 중 ‘3년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 스토킹범죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제2항. 스토킹범죄 중 ‘5년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조제2항. 스토킹범죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조제4항제2호. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제4항제1호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p4i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제4항제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제4항제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p4i2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Stalking
