import KoreanLaw.Core

/-! 상공회의소법 -/

namespace KoreanLaw.Chambers

/-- 제8조제1항. 상공회의소의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 설립인가 등 중 ‘30인 이상’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 30

/-- 제6조제1항. 설립인가 등 중 ‘100인 이상’. -/
abbrev bound6p1n2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제6조제1항. 설립인가 등 중 ‘100인 이상’. -/
abbrev bound6p1n3 (people : Nat) : Prop :=
  people ≥ 100

/-- 제6조제1항. 설립인가 등 중 ‘50인 이상’. -/
abbrev bound6p1n4 (people : Nat) : Prop :=
  people ≥ 50

/-- 제6조제2항. 설립인가 등 중 ‘30일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제3항. 설립등기 등 중 ‘3주 이내’. -/
abbrev bound8p3 (weeks : Nat) : Prop :=
  weeks ≤ 3

/-- 제9조. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 회원 중 ‘3년마다’. -/
abbrev cycle10p4 (years : Nat) : Prop :=
  years = 3

/-- 제15조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 제명과 권리 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 의원총회 중 ‘매년’의 주기. -/
abbrev annual18p3 (years : Nat) : Prop :=
  years = 1

/-- 제18조제4항. 의원총회 중 ‘15일 이내’. -/
abbrev bound18p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조제4항. 의원총회 중 ‘3분의 1 이상’. -/
abbrev ratio18p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제20조제1항. 의원총회의 의사 중 ‘3분의 2 이상’. -/
abbrev ratio20p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제20조제1항. 의원총회의 의사 중 ‘3분의 2 이상’. -/
abbrev ratio20p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제21조제1항. 의원과 특별의원의 정원 중 ‘100인 이내’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제22조제2항. 의원의 선거 중 ‘5분의 1 이상’. -/
abbrev ratio22p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제22조제2항. 의원의 선거 중 ‘5분의 1 미만’. -/
abbrev ratio22p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part < 1 * base

/-- 제23조제1항. 의원 등의 자격제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 의원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio24p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제26조제2항. 법인의원의 대표자 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 임원의 당연 퇴임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 상임의원회 중 ‘3분의 1 이상’. -/
abbrev ratio30p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제32조의2제3항. 상공회의소의 분할설립 중 ‘1개월 이상’. -/
abbrev bound32s2p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제32조의2제6항. 상공회의소의 분할설립 중 ‘3주 이내’. -/
abbrev bound32s2p6 (weeks : Nat) : Prop :=
  weeks ≤ 3

/-- 제32조의3제3항. 상공회의소의 합병 중 ‘30인 이상’. -/
abbrev bound32s3p3 (people : Nat) : Prop :=
  people ≥ 30

/-- 제32조의3제6항. 상공회의소의 합병 중 ‘1년 이내’. -/
abbrev bound32s3p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems35p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제36조제3항. 설립등기 등 중 ‘3주 이내’. -/
abbrev bound36p3 (weeks : Nat) : Prop :=
  weeks ≤ 3

/-- 제48조의2제1항. 외부 감사인에 의한 회계감사 중 ‘10억원 이상’(원 단위). -/
abbrev amount48s2p1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제49조제3항. 위법행위에 대한 행정처분 중 ‘15일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조제3항. 위법행위에 대한 행정처분 중 ‘15일 이내’. -/
abbrev bound49p3n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조제3항. 위법행위에 대한 행정처분 중 ‘3분의 1 이상’. -/
abbrev ratio49p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제49조제4항. 위법행위에 대한 행정처분 중 ‘3분의 2 이상’. -/
abbrev ratio49p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제49조제4항. 위법행위에 대한 행정처분 중 ‘3분의 2 이상’. -/
abbrev ratio49p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제55조의2제2항. 정치적 중립 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Chambers
