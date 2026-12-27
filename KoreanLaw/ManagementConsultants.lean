import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경영지도사 및 기술지도사에 관한 법률 -/

namespace KoreanLaw.ManagementConsultants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제38조제1항. 설치 선언. -/
def «설치».«경영기술지도사회» : Institution .managementConsultants :=
  ⟨"경영기술지도사회", "제38조제1항", .optional, "지도사는 지도사의 품위유지, 자질향상, 지도사제도의 운영 및 개선에 관한 업무를 효율적으로 수행하기 위하여 경영기술지도사회(이하 \"지도사회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 등록 지도사의 갱신 주기와 대통령령상 특별 사유 해소 후 신청 가능 기간. -/
abbrev registration (specialGrounds mayApply : Prop) (renewalYears daysFromResolution : Nat) : Prop
    :=
  (¬specialGrounds → renewalYears = 5) ∧ (specialGrounds ∧ daysFromResolution ≤ 30 → mayApply)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 1차 시험의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항제2호. 1차 시험의 면제 중 ‘7년 이상’. -/
abbrev bound6p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제6조제1항제2호. 1차 시험의 면제 중 ‘9년 이상’. -/
abbrev bound6p1i2n2 (years : Nat) : Prop :=
  years ≥ 9

/-- 제6조제1항제3호. 1차 시험의 면제 중 ‘5년 이상’. -/
abbrev bound6p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조. 시험부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 지도사의 등록 등 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제2항. 지도사의 등록 등 중 ‘5년마다’. -/
abbrev cycle8p2 (years : Nat) : Prop :=
  years = 5

/-- 제9조제1항. 등록거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 등록거부 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 등록취소와 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 등록취소와 업무정지 중 ‘2년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 합동사무소 중 ‘2명 이상’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조. 업무의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1호. 업무의 제한 중 ‘1년 이내’. -/
abbrev bound21i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제2호. 업무의 제한 중 ‘1년 이내’. -/
abbrev bound21i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제3호. 업무의 제한 중 ‘100분의 1 이상’. -/
abbrev ratio21i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제21조제4호. 업무의 제한 중 ‘1억원 이상’(원 단위). -/
abbrev amount21i4 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제23조제2항. 지정교육기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 경영기술지도법인 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제26조제2항. 사원 등 중 ‘3명 이상’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제26조제3항. 사원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제4항. 사원 등 중 ‘5명 이상’. -/
abbrev bound26p4 (people : Nat) : Prop :=
  people ≥ 5

/-- 제26조제6항. 사원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 자본금 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제27조제2항. 자본금 등 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제2항. 사무소 등 중 ‘2명 이상’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조제2항. 사무소 등 중 ‘1명 이상’. -/
abbrev bound31p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제34조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ManagementConsultants
