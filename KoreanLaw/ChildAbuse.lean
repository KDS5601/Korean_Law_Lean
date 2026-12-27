import KoreanLaw.Core

/-! 아동학대범죄의 처벌 등에 관한 특례법 -/

namespace KoreanLaw.ChildAbuse

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 아동학대살해ㆍ치사 중 ‘7년 이상’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제4조제2항. 아동학대살해ㆍ치사 중 ‘5년 이상’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조. 아동학대중상해 중 ‘3년 이상’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조제4항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의4제3항. 고소에 대한 특례 중 ‘10일 이내’. -/
abbrev bound10s4p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제2항. 응급조치ㆍ긴급임시조치 후 임시조치의 청구 중 ‘48시간 이내’. -/
abbrev bound15p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제17조제2항. 준용 중 ‘13세 미만’. -/
abbrev bound17p2 (age : Nat) : Prop :=
  age < 13

/-- 제19조제1항. 아동학대행위자에 대한 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제3항. 아동학대행위자에 대한 임시조치 중 ‘24시간 이내’. -/
abbrev bound19p3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제30조제1항. 송치 시의 아동학대행위자 처리 중 ‘24시간 이내’. -/
abbrev bound30p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제30조제1항. 송치 시의 아동학대행위자 처리 중 ‘48시간 이내’. -/
abbrev bound30p1n2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제36조제1항. 보호처분의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제45조제3항. 항고와 재항고 중 ‘7일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제47조제2항. 가정법원의 피해아동에 대한 보호명령 중 ‘15일 이내’. -/
abbrev bound47p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조제1항. 국선보조인 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 피해아동보호명령의 기간 중 ‘15일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제59조제1항. 보호처분 등의 불이행죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 보호처분 등의 불이행죄 중 ‘2년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조제1항. 보호처분 등의 불이행죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조제2항. 보호처분 등의 불이행죄 중 ‘5년 이하’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조제2항. 보호처분 등의 불이행죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제59조제3항제1호. 보호처분 등의 불이행죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount59p3i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제59조제3항제2호. 보호처분 등의 불이행죄 중 ‘1년 이하’. -/
abbrev bound59p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제3항제2호. 보호처분 등의 불이행죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p3i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조. 피해자 등에 대한 강요행위 중 ‘7년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 7

/-- 제61조제1항. 업무수행 등의 방해죄 중 ‘5년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제61조제1항. 업무수행 등의 방해죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제61조제3항. 업무수행 등의 방해죄 중 ‘3년 이상’. -/
abbrev bound61p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제61조제3항. 업무수행 등의 방해죄 중 ‘5년 이상’. -/
abbrev bound61p3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제62조제1항. 비밀엄수 등 의무의 위반죄 중 ‘3년 이하’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조제1항. 비밀엄수 등 의무의 위반죄 중 ‘5년 이하’. -/
abbrev bound62p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조제1항. 비밀엄수 등 의무의 위반죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조제2항. 비밀엄수 등 의무의 위반죄 중 ‘3년 이하’. -/
abbrev bound62p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조제2항. 비밀엄수 등 의무의 위반죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조제3항. 비밀엄수 등 의무의 위반죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제62조의2제1항. 불이익조치 금지 위반죄 중 ‘2년 이하’. -/
abbrev bound62s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조의2제1항. 불이익조치 금지 위반죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount62s2p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조의2제2항. 불이익조치 금지 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제62조의2제2항. 불이익조치 금지 위반죄 중 ‘1년 이하’. -/
abbrev bound62s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2제2항. 불이익조치 금지 위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제63조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ChildAbuse
