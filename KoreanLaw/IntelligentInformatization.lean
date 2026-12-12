import KoreanLaw.Core

/-! 지능정보화 기본법 -/

namespace KoreanLaw.IntelligentInformatization

/-- 제4조제1항. 기본원칙과 목적을 고려한 지능정보사회 시책. -/
abbrev policies (state localGov considersPurpose considersPrinciples preparesMeasures : Prop) : Prop :=
  (state ∨ localGov) → considersPurpose ∧ considersPrinciples ∧ preparesMeasures

/-- 제4조제2항. 불필요한 규제의 개선. -/
abbrev regulation (state localGov unnecessary restrictsTechnology activelyImproved : Prop) : Prop :=
  (state ∨ localGov) ∧ unnecessary ∧ restrictsTechnology → activelyImproved

/-- 제4조제3항. 국가기관등의 안전성ㆍ신뢰성ㆍ공정성 확보 노력. -/
abbrev assurance (coveredBody develops usesTech providesService usesService safetyEffort reliabilityEffort fairnessEffort : Prop) : Prop :=
  coveredBody ∧ (develops ∨ usesTech ∨ providesService ∨ usesService) →
    safetyEffort ∧ reliabilityEffort ∧ fairnessEffort

/-- 제4조제4항. 불평등 해소 및 노동환경 변화에 대한 대응 노력. -/
abbrev work (state localGov equalityEffort laborResponseEffort : Prop) : Prop :=
  (state ∨ localGov) → equalityEffort ∧ laborResponseEffort

/-- 제6조제1항. 지능정보사회 종합계획의 단위 기간. -/
abbrev comprehensivePlan (established : Prop) (years : Nat) : Prop := established ∧ years = 3

/-- 제6조제4항. 지능정보사회 종합계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems6p4
    (item1 : Prop) -- 지능정보사회 정책의 기본방향 및 중장기 발전방향
    (item2 : Prop) -- 공공ㆍ민간ㆍ지역 등 분야별 지능정보화
    (item3 : Prop) -- 지능정보기술의 고도화 및 지능정보서비스의 이용촉진과 관련 과학기술 발전 지원
    (item4 : Prop) -- 전 산업의 지능정보화 추진, 지능정보기술 관련 산업의 육성, 규제개선 및 공정한 경쟁환경 조성 등을 통한 신산업ㆍ신서비스 창업생태계 조성
    (item5 : Prop) -- 정보의 공동활용ㆍ표준화 및 초연결지능정보통신망의 구축
    (item6 : Prop) -- 지능정보사회 관련 법ㆍ제도 개선
    (item7 : Prop) -- 지능정보화 및 지능정보사회 관련 교육ㆍ홍보ㆍ인력양성 및 국제협력
    (item8 : Prop) -- 건전한 정보문화 창달 및 지능정보사회윤리의 확립
    (item9 : Prop) -- 정보보호, 정보격차 해소, 제51조에 따른 기본계획의 수립에 관한 사항 등 역기능 해소, 이용자의 권익보호 및 지식재산권의 보호
    (item10 : Prop) -- 지능정보사회 구현을 위한 시책 추진에 필요한 재원의 조달ㆍ운용 및 인력확보 방안
    (item11 : Prop) -- 그 밖에 지능정보사회 구현을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 실행계획의 연도별 수립과 시행. -/
abbrev annualPlan (agencyHead localHead followsPlan established implemented : Prop) : Prop :=
  (agencyHead ∨ localHead) → followsPlan ∧ established ∧ implemented

/-- 제8조제1항. 지능정보화책임관 임명. -/
abbrev appointment (agencyHead localHead designatedOfficerAppointed : Prop) : Prop :=
  (agencyHead ∨ localHead) → designatedOfficerAppointed

/-- 제19조제1항. 지식재산권 보호 시책. -/
abbrev intellectualProperty (coveredBody pursuingInformatization protectiveMeasures : Prop) : Prop :=
  coveredBody ∧ pursuingInformatization → protectiveMeasures

/-- 제20조제2항. 지능정보기술의 개발 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20p2
    (item1 : Prop) -- 국ㆍ공립 연구기관
    (item2 : Prop) -- 「특정연구기관 육성법」의 적용을 받는 연구기관
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 정부출연연구기관 또는 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 과학기술분야 정부출연연구기관
    (item4 : Prop) -- 「고등교육법」 제2조 각 호에 따른 학교
    (item5 : Prop) -- 대통령령으로 정하는 기준에 따른 기업부설연구소
    (item6 : Prop) -- 「산업기술연구조합 육성법」에 따른 산업기술연구조합
    (item7 : Prop) -- 지능정보화에 관한 사업을 영위하는 사업자
    (item8 : Prop) -- 그 밖에 대통령령으로 정하는 기관이나 단체 또는 사업자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조제3항. 전문인력의 양성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 전문인력 양성기관으로 지정받은 경우
    (item2 : Prop) -- 제4항에 따른 지정 요건에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 정당한 사유 없이 전문인력 양성기관 지정일부터 1년 이상 교육 실적이 없는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 교육공무원 등의 휴직 허용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 「고등교육법」에 따른 대학(산업대학과 전문대학을 포함한다. 이하 같다)의 교원(대학부설연구소의 연구원을 포함한다. 이하 같다)
    (item2 : Prop) -- 국ㆍ공립 연구기관의 연구원
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조제1항에 따른 연구기관의 연구원
    (item4 : Prop) -- 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조제1항에 따른 연구기관의 연구원
    (item5 : Prop) -- 「특정연구기관 육성법」 제2조에 따른 연구기관의 연구원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 교육공무원 등의 휴직 허용의 수치 요건 ‘3년 이내’. -/
abbrev bound24p2n1 (years : Nat) : Prop := years ≤ 3

/-- 제24조제2항. 교육공무원 등의 휴직 허용의 수치 요건 ‘3년 이내’. -/
abbrev bound24p2n2 (years : Nat) : Prop := years ≤ 3

/-- 제24조제3항. 교육공무원 등의 휴직 허용의 수치 요건 ‘6개월 이상’. -/
abbrev bound24p3 (months : Nat) : Prop := months ≥ 6

/-- 제33조제4항. 선도사업 거점지구의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem33p4
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 거점지구 지정의 목적을 달성하기 어렵다고 판단할 만한 상당한 이유가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 지능정보서비스 과의존의 예방 및 해소 계획 수립의 주기 중 ‘3년마다’. -/
def intervalYears51p1 : Nat := 3

/-- 제54조제2항. 지능정보서비스 과의존 관련 교육 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem54p2
    (item1 : Prop) -- 「영유아보육법」 제2조제3호에 따른 어린이집: 연 1회 이상
    (item2 : Prop) -- 「유아교육법」 제2조제2호에 따른 유치원: 연 1회 이상
    (item3 : Prop) -- 「초ㆍ중등교육법」 제2조 각 호에 따른 학교: 반기별 1회 이상
    (item4 : Prop) -- 「고등교육법」 제2조 각 호에 따른 학교: 연 1회 이상
    (item5 : Prop) -- 그 밖에 대통령령으로 정하는 공공기관: 연 1회 이상
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.IntelligentInformatization
