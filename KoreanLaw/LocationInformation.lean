import KoreanLaw.Core

/-! 위치정보의 보호 및 이용 등에 관한 법률 -/

namespace KoreanLaw.LocationInformation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2호. 위치정보의 보호 및 이용 등을 위한 시책의 강구 중 ‘14세 미만’. -/
abbrev bound3i2 (age : Nat) : Prop :=
  age < 14

/-- 제5조의2제3항. 개인위치정보를 대상으로 하지 아니하는 위치정보사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 임원 또는 종업원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 위치정보사업의 양수 및 법인의 합병 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제3항. 위치기반서비스사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제1항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조의2제3항. 소상공인 등의 위치기반서비스사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제3항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조의2제4항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제1항. 이용약관의 공개 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item1s2 item2 item3 item4 item4s2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2

/-- 제13조제1항. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제3호. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 ‘6개월 이상’. -/
abbrev bound13p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제1항. 과징금의 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제14조제2항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio14p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제14조제3항. 과징금의 부과 등 중 ‘4억원 이하’(원 단위). -/
abbrev amount14p3 (won : Nat) : Prop :=
  won ≤ 400000000

/-- 제21조. 개인위치정보 등의 이용ㆍ제공의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2. 개인위치정보 처리방침의 공개 중 각 호의 결합(모두). -/
abbrev allItems21s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제22조. 사업의 양도 등의 통지 중 ‘30일 이내’. -/
abbrev bound22 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 개인위치정보주체의 권리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 법정대리인의 권리 중 ‘14세 미만’. -/
abbrev bound25p1 (age : Nat) : Prop :=
  age < 14

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1n2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1n3 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p2n2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제29조제2항. 긴급구조를 위한 개인위치정보의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 자료제출 요구 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제3항. 자료제출 요구 및 검사 중 ‘1회 이상’. -/
abbrev bound36p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조. 벌칙 중 ‘5년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound40s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item7s2 item8 item8s2 item8s3 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제43조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocationInformation
