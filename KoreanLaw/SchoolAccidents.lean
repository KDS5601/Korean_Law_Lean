import KoreanLaw.Core

/-! 학교안전사고 예방 및 보상에 관한 법률 -/

namespace KoreanLaw.SchoolAccidents

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 학교안전사고 예방계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item5 ∧ item6

/-- 제4조제4항. 학교안전사고 예방계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조제5항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p5 (years : Nat) : Prop :=
  years = 1

/-- 제4조제6항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p6 (years : Nat) : Prop :=
  years = 1

/-- 제4조제7항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p7 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제2항. 학교안전사고예방위원회 구성 중 ‘21명 이내’. -/
abbrev bound4s2p2 (people : Nat) : Prop :=
  people ≤ 21

/-- 제4조의2제3항. 학교안전사고예방위원회 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의2제3항. 학교안전사고예방위원회 구성 중 ‘1명 이상’. -/
abbrev bound4s2p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조의2제4항. 학교안전사고 예방활동 단체에 대한 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 학교안전공제의 피공제자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 학교안전공제의 피공제자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 공제회의 임원 등 중 ‘7인 이상 15인 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제19조제1항. 공제회의 임원 등 중 ‘2인 이내’. -/
abbrev bound19p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제20조제2항. 공제회 임원의 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 공제회 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제5항. 이사회 중 ‘7일 이내’. -/
abbrev bound22p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조제2항. 지도ㆍ감독 중 ‘3개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 공제중앙회의 임원 등 중 ‘19인 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 19

/-- 제30조제1항. 공제중앙회의 임원 등 중 ‘2인 이내’. -/
abbrev bound30p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제41조제2항. 공제급여의 청구 및 지급 등 중 ‘14일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제41조제2항. 공제급여의 청구 및 지급 등 중 ‘14일 이내’. -/
abbrev bound41p2n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제43조제1항. 공제급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 피공제자 등에 대한 공제급여금의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 부당이득의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 국가 등의 공제료 부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제58조제2항. 학교안전공제보상심사위원회 중 ‘9인 이상 15인 이내’. -/
abbrev bound58p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제58조제3항. 학교안전공제보상심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제58조제3항제4호. 학교안전공제보상심사위원회 중 ‘5년 이상’. -/
abbrev bound58p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제3항제5호. 학교안전공제보상심사위원회 중 ‘10년 이상’. -/
abbrev bound58p3i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제59조제1항. 심사청구에 대한 심리ㆍ결정 중 ‘60일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제61조제2항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound61p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제62조제2항. 학교안전공제보상재심사위원회 중 ‘9인 이상 15인 이내’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제62조제3항. 학교안전공제보상재심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제62조제3항제4호. 학교안전공제보상재심사위원회 중 ‘10년 이상’. -/
abbrev bound62p3i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제62조제3항제5호. 학교안전공제보상재심사위원회 중 ‘15년 이상’. -/
abbrev bound62p3i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제64조. 재결의 효력 중 ‘60일 이내’. -/
abbrev bound64 (days : Nat) : Prop :=
  days ≤ 60

/-- 제71조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제71조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제72조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제72조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.SchoolAccidents
