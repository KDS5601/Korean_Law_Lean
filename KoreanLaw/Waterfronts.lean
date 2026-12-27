import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 친수구역 활용에 관한 특별법 -/

namespace KoreanLaw.Waterfronts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가하천» : LegalTerm .waterfronts :=
  ⟨"국가하천", "제2조제1호", "“국가하천”이란 「하천법」 제7조제2항에 따라 지정된 하천을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«친수구역» : LegalTerm .waterfronts :=
  ⟨"친수구역", "제2조제2호", "“친수구역”이란 국가하천의 하천구역 경계로부터 양안 2킬로미터 범위 내의 지역을 대통령령으로 정한 비율 이상 포함하여 제4조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«친수구역조성사업» : LegalTerm .waterfronts :=
  ⟨"친수구역조성사업", "제2조제3호", "“친수구역조성사업”이란 친수구역을 국가하천과 조화롭게 주거ㆍ상업ㆍ산업ㆍ문화ㆍ관광ㆍ레저 등의 기능을 갖추도록 조성ㆍ운영하는 사업을 말한다."⟩

/-- 제37조제1항. 설치 선언. -/
def «설치».«친수구역조성위원회» : Institution .waterfronts :=
  ⟨"친수구역조성위원회", "제37조제1항", .required, "친수구역에 관한 다음 각 호의 사항을 검토ㆍ심의하기 위하여 기후에너지환경부에 친수구역조성위원회를 둔다.\n1. 제4조에 따른 친수구역의 지정 및 변경에 관한 사항\n2. 제13조에 따른 실시계획의 수립 및 변경에 관한 사항\n3. 친수구역조성사업의 시행에 필요한 사항\n4. 제30조에 따른 기금의 운용에 관한 사항\n5. 친수구역 활용에 관한 주요 정책사항\n6. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제43조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제42조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제7항. 친수구역의 지정 등 중 ‘30일 이내’. -/
abbrev bound4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조. 사업계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제9조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 친수구역의 지정 효과 등 중 ‘40일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 40

/-- 제11조제1항. 친수구역 지정의 해제 중 ‘3년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제3항. 사업시행자 중 ‘3년 이내’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제4항. 친수구역조성사업 실시계획 중 각 호의 결합(모두). -/
abbrev allItems13p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제16조제3항. 「대도시권 광역교통관리에 관한 특별법」의 적용 특례 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 사업시행자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제2항. 친수구역조성위원회 중 ‘25명 이내’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제42조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Waterfronts
