import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 평화경제특별구역의 지정 및 운영에 관한 법률 -/

namespace KoreanLaw.PeaceZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«북한 인접지역» : LegalTerm .peaceZones :=
  ⟨"북한 인접지역", "제2조제1호", "“북한 인접지역”이란 1953년 7월 27일 체결된 「군사정전에관한협정」에 따라 설치된 비무장지대 남방한계선 또는 해상의 북방한계선과 경계를 접하고 있는 시ㆍ군의 관할구역에 속하는 지역과 남북 간의 경제교류ㆍ협력 촉진 및 지리적 여건 등을 고려하여 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«평화경제특별구역» : LegalTerm .peaceZones :=
  ⟨"평화경제특별구역", "제2조제2호", "“평화경제특별구역”(이하 “평화경제특구”라 한다)이란 북한 인접지역 중에 제8조에 따라 지정ㆍ고시된 구역(관광목적의 특별구역을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«평화경제특구개발사업» : LegalTerm .peaceZones :=
  ⟨"평화경제특구개발사업", "제2조제3호", "“평화경제특구개발사업”(이하 “개발사업”이라 한다)이란 남북교류협력 확대 및 남북경제공동체 형성 촉진에 기여하기 위하여 평화경제특구에서 시행하는 평화경제특구의 용지조성과 건축 및 이에 필요한 기반시설 조성 등의 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .peaceZones :=
  ⟨"외국인", "제2조제4호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«평화경제특구위원회» : Institution .peaceZones :=
  ⟨"평화경제특구위원회", "제31조제1항", .required, "평화경제특구에 관한 사무를 수행하기 위하여 통일부에 평화경제특구위원회를 둔다."⟩

/-- 제31조제7항. 설치 선언. -/
def «설치».«분과위원회» : Institution .peaceZones :=
  ⟨"분과위원회", "제31조제7항", .optional, "평화경제특구위원회의 소관 사무를 전문적으로 수행하기 위하여 분과위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 평화경제특별구역기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제39조. 개발사업시행자의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제43조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제42조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4p1 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 평화경제특별구역기본계획의 수립 중 ‘10년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제1항. 평화경제특별구역기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제6항. 평화경제특별구역기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조. 평화경제특구기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제11항. 평화경제특구의 지정 등 중 ‘14일 이상’. -/
abbrev bound8p11 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제1항. 평화경제특구개발계획 중 각 호의 결합(모두). -/
abbrev allItems10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제11조제3항제2호. 평화경제특구개발계획의 변경 중 ‘100분의 10 이상’. -/
abbrev ratio11p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제11조제3항제2호. 평화경제특구개발계획의 변경 중 ‘100분의 10 이상’. -/
abbrev ratio11p3i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제13조제2항. 행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 평화경제특구의 지정 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 개발사업시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항. 개발사업시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항제2호. 개발사업시행자의 지정 중 ‘100분의 50 미만’. -/
abbrev ratio15p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제17조제1항. 개발사업시행자의 지정 취소 및 대체 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제1항제5호. 개발사업시행자의 지정 취소 및 대체 지정 등 중 ‘2년 이내’. -/
abbrev bound17p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제1항. 개발사업 실시계획의 승인 중 ‘2년 이내’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제3항. 개발사업 실시계획의 승인 중 ‘1년 이내’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 실시계획 승인의 고시 등 중 ‘14일 이상’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제22조제1항. 개발사업의 착수 중 ‘1년 이내’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 토지수용 중 ‘3분의 2 이상’. -/
abbrev ratio23p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제1항. 토지수용 중 ‘2분의 1 이상’. -/
abbrev ratio23p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제31조제3항. 설치 및 운영 중 ‘10명 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제38조제2항. 평화경제특구 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제42조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제42조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제42조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PeaceZones
