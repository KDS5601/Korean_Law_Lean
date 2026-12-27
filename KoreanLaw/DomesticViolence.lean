import KoreanLaw.Core

/-! 가정폭력범죄의 처벌 등에 관한 특례법 -/

namespace KoreanLaw.DomesticViolence

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제4항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound3s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제2항. 신고의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조제2항제2호. 신고의무 등 중 ‘60세 이상’. -/
abbrev bound4p2i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제6조제3항. 고소에 관한 특례 중 ‘10일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의3제1항. 긴급임시조치와 임시조치의 청구 중 ‘48시간 이내’. -/
abbrev bound8s3p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제13조제1항. 송치 시의 가정폭력행위자 처리 중 ‘24시간 이내’. -/
abbrev bound13p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제13조제1항. 송치 시의 가정폭력행위자 처리 중 ‘48시간 이내’. -/
abbrev bound13p1n2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제27조제2항. 동행영장의 집행 등 중 ‘1년 이상’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제1항. 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제2항. 임시조치 중 ‘24시간 이내’. -/
abbrev bound29p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제37조제1항. 처분을 하지 아니한다는 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 처분의 기간 등 중 ‘3개월 이내’. -/
abbrev bound38 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조. 처분의 기간 등 중 ‘3개월 이내’. -/
abbrev bound38n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조제1항. 보호처분의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제49조제3항. 항고 중 ‘7일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조제2항. 항고장의 제출 중 ‘3일 이내’. -/
abbrev bound50p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제55조의2제1항. 피해자보호명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조의2제5항. 피해자보호명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의6. 병합심리 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제3항. 불복 중 ‘7일 이내’. -/
abbrev bound60p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제60조제4항. 불복 중 ‘7일 이내’. -/
abbrev bound60p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제63조제1항. 보호처분 등의 불이행죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 보호처분 등의 불이행죄 중 ‘2년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조제1항. 보호처분 등의 불이행죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제63조제2항. 보호처분 등의 불이행죄 중 ‘1년 이하’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제2항. 보호처분 등의 불이행죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제3항. 보호처분 등의 불이행죄 중 ‘3년 이하’. -/
abbrev bound63p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제3항. 보호처분 등의 불이행죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제4항제1호. 보호처분 등의 불이행죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount63p4i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조제4항제2호. 보호처분 등의 불이행죄 중 ‘1년 이하’. -/
abbrev bound63p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제4항제2호. 보호처분 등의 불이행죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p4i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘1년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘2년 이하’. -/
abbrev bound64p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제2항. 비밀엄수 등 의무의 위반죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DomesticViolence
