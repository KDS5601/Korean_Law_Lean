import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학기술기본법 -/

namespace KoreanLaw.ScienceTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제20조제1항. 설치 선언. -/
def «설치».«한국과학기술기획평가원» : Institution .scienceTechnology :=
  ⟨"한국과학기술기획평가원", "제20조제1항", .required, "과학기술정책의 수립ㆍ조정 및 국가연구개발사업의 평가 등을 지원하기 위하여 한국과학기술기획평가원(이하 \"기획평가원\"이라 한다)을 설립한다."⟩

/-- 제30조의2제1항. 설치 선언. -/
def «설치».«한국과학창의재단» : Institution .scienceTechnology :=
  ⟨"한국과학창의재단", "제30조의2제1항", .required, "과학기술정보통신부장관은 과학기술문화의 창달과 창의적 인재육성 체제의 구축을 지원하기 위하여 한국과학창의재단(이하 \"재단\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가의 종합시책 수립과 추진. -/
abbrev statePolicy (state planned promoted : Prop) : Prop := state → planned ∧ promoted

/-- 제4조제3항. 과학기술 법령ㆍ조례의 제정과 개정. -/
abbrev legislation (state localGov relevantLawOrOrdinance enacts amends consistentWithPurpose : Prop) : Prop :=
  (state ∨ localGov) ∧ relevantLawOrOrdinance ∧ (enacts ∨ amends) → consistentWithPurpose

/-- 제5조제1항. 자원 동원과 창의적 연구개발ㆍ개방형 혁신 지원. -/
abbrev support (maximalResources creativeResearch openInnovation : Prop) : Prop :=
  maximalResources ∧ creativeResearch ∧ openInnovation

/-- 제6조제1항. 국가과학기술혁신체제 구축. -/
abbrev nationalSystem (government establishesEffectiveInnovationSystem : Prop) : Prop :=
  government → establishesEffectiveInnovationSystem

/-- 제7조제1항. 중장기 목표와 방향의 설정ㆍ심의ㆍ확정. -/
abbrev policyGoals (objectives direction councilDeliberation finalizedAfterDeliberation : Prop) : Prop :=
  objectives ∧ direction ∧ councilDeliberation ∧ finalizedAfterDeliberation

/-- 제7조제2항. 과학기술기본계획의 주기 중 ‘5년마다’. -/
def intervalYears7p2 : Nat := 5

/-- 제7조제3항. 과학기술기본계획 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7p3
    (item1 : Prop) -- 과학기술의 발전목표 및 정책의 기본방향
    (item2 : Prop) -- 과학기술혁신 관련 산업정책, 인력정책 및 지역기술혁신정책 등의 추진방향
    (item3 : Prop) -- 과학기술투자의 확대
    (item4 : Prop) -- 과학기술 연구개발의 추진 및 협동ㆍ융합연구개발 촉진
    (item4a2 : Prop) -- 미래유망기술의 확보
    (item5 : Prop) -- 기업, 교육기관, 연구기관 및 과학기술 관련 기관ㆍ단체 등의 과학기술혁신 역량의 강화
    (item6 : Prop) -- 연구개발성과의 확산, 기술이전 및 실용화의 촉진, 기술창업의 활성화
    (item6a2 : Prop) -- 과학기술에 기반을 둔 성장동력의 발굴ㆍ육성
    (item6a3 : Prop) -- 과학기술을 활용한 삶의 질 향상, 경제적ㆍ사회적 현안 및 범지구적 문제의 해결
    (item7 : Prop) -- 기초연구의 진흥
    (item8 : Prop) -- 과학기술교육의 다양화 및 질적 고도화
    (item9 : Prop) -- 과학기술인력의 양성 및 활용 증진
    (item10 : Prop) -- 과학기술지식과 정보자원의 확충ㆍ관리 및 유통체제의 구축
    (item11 : Prop) -- 지방과학기술의 진흥
    (item12 : Prop) -- 과학기술의 국제화 촉진
    (item13 : Prop) -- 남북 간 과학기술 교류협력의 촉진
    (item14 : Prop) -- 과학기술문화의 창달 촉진
    (item15 : Prop) -- 민간부문의 과학기술혁신 촉진
    (item15a2 : Prop) -- 과학기술혁신의 촉진을 위한 제도나 규정의 개선
    (item15a3 : Prop) -- 과학기술에 기반을 둔 지식재산의 창출ㆍ보호ㆍ활용의 촉진과 그 기반의 조성
    (item15a4 : Prop) -- 성별 등 특성을 고려하고 사회적 가치를 증진하기 위한 과학기술의 구현
    (item16 : Prop) -- 그 밖에 대통령령으로 정하는 과학기술진흥에 관한 중요 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4a2 ∧ item5 ∧ item6 ∧ item6a2 ∧ item6a3 ∧ item7 ∧
    item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item15a2 ∧
    item15a3 ∧ item15a4 ∧ item16

/-- 제7조의2제2항. 국가연구개발 중장기 투자전략 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7a2p2
    (item1 : Prop) -- 국가연구개발의 중장기 투자 목표 및 방향
    (item2 : Prop) -- 국가연구개발의 분야 및 추진단계별 투자재원 배분 방향
    (item3 : Prop) -- 국가연구개발사업과 민간의 연구개발사업 간의 역할 분담 방안
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 국가연구개발사업 예산의 전략적 투자에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제1항. 지방과학기술진흥종합계획의 심의 및 통지. -/
abbrev regionalPlan (deliberated adoptedAfterDeliberation localHeadsNotified : Prop) (years : Nat) : Prop :=
  years = 5 ∧ deliberated ∧ adoptedAfterDeliberation ∧ localHeadsNotified

/-- 제8조제2항. 지방과학기술진흥종합계획 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p2
    (item1 : Prop) -- 연구개발사업의 지원
    (item2 : Prop) -- 과학기술기반 구축의 지원
    (item3 : Prop) -- 지방과학기술진흥 성과의 확산 및 산업화 촉진
    (item3a2 : Prop) -- 지방의 기업, 교육기관, 연구기관 및 과학기술 관련 기관ㆍ단체 등의 과학기술혁신 역량의 강화에 관한 사항
    (item4 : Prop) -- 지방의 과학기술인력과 산업인력의 양성 및 과학기술정보 유통체제 구축 등에 대한 지원
    (item5 : Prop) -- 그 밖에 지방과학기술의 진흥을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3a2 ∧ item4 ∧ item5

/-- 제8조의2제1항. 정기국회 개회 전 연차보고서 제출. -/
abbrev annualReport (prepared submittedToAssembly beforeRegularSession : Prop) : Prop :=
  prepared ∧ submittedToAssembly ∧ beforeRegularSession

/-- 제8조의3. 지방자치단체의 조례 제정 권한. -/
abbrev ordinance (localGov regionalPromotionNeed mayRegulateByOrdinance : Prop) : Prop :=
  localGov ∧ regionalPromotionNeed → mayRegulateByOrdinance

/-- 제12조의3제1항. 구축형 연구개발사업의 사업추진심사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem12a3p1
    (item1 : Prop) -- 연구개발 시설ㆍ장비 등을 구축하거나 획득하는 것을 목적으로 하는 사업
    (item2 : Prop) -- 연구단지, 연구시설 등 연구공간 조성을 목적으로 하는 사업
    (item3 : Prop) -- 「우주개발 진흥법」 제2조제3호가목에 따른 인공우주물체의 연구ㆍ시험ㆍ제작 및 인공우주물체의 발사ㆍ관제ㆍ정보송수신 등에 필요한 기반시설 구축을 목적으로 하는 사업
    (item4 : Prop) -- 그 밖에 제1호부터 제3호까지의 사업에 준하는 사업으로서 과학기술정보통신부장관이 정하여 고시하는 사업
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의4제1항. 구축형 연구개발사업의 계획변경심사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem12a4p1
    (item1 : Prop) -- 사업추진심사를 거친 사업에 대하여 기본설계 및 실시설계를 실시한 결과 사업계획의 변경이 필요한 경우
    (item2 : Prop) -- 사업추진심사를 거친 사업의 추진 과정에서 사업 환경의 변동 등으로 사업계획의 변경이 필요한 경우
    (item3 : Prop) -- 총사업비 또는 국가의 재정지원 규모가 사업추진심사 대상사업 규모에 미달하여 사업추진심사를 실시하지 아니한 구축형 연구개발사업으로서 사업의 추진 과정에서 총사업비와 국가의 재정지원 규모가 사업추진심사 대상사업 규모로 증가하여 사업계획의 변경이 필요한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 주기적 예측과 정책 반영. -/
abbrev forecast (periodic techTrends socialChange incorporatedInPolicy : Prop) : Prop :=
  periodic ∧ techTrends ∧ socialChange ∧ incorporatedInPolicy

/-- 제14조제1항. 신기술 영향의 사전 평가 및 정책 반영. -/
abbrev impact (newTechnology assessedInAdvance reflectedInPolicy : Prop) : Prop :=
  newTechnology → assessedInAdvance ∧ reflectedInPolicy

/-- 제22조제3항. 과학기술진흥기금 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem22p3
    (item1 : Prop) -- 과학기술에 관한 연구ㆍ학술활동과 인력 양성 및 국제교류 등 과학기술의 진흥을 위한 사업의 지원
    (item2 : Prop) -- 과학기술 연구개발을 수행하거나 연구개발 성과를 실용화하려는 관련 기업, 교육기관, 연구기관 및 과학기술 관련 기관ㆍ단체 등에 대한 지원으로서 대통령령으로 정하는 출연ㆍ투자 또는 융자
    (item3 : Prop) -- 기금의 운용자금 중 대통령령으로 정하는 범위에서 「벤처기업육성에 관한 특별법」 제2조제1항에 따른 벤처기업 또는 「기술보증기금법」 제2조제1호에 따른 신기술사업자에 대한 투자
    (item4 : Prop) -- 과학기술의 진흥ㆍ개발과 과학기술문화의 창달 및 과학기술인의 복지 증진에 이바지할 목적으로 설립된 법인ㆍ단체 또는 「과학관의 설립ㆍ운영 및 육성에 관한 법률」에 따라 등록된 과학관에 대한 지원
    (item5 : Prop) -- 국공립 과학관의 건설 및 전시시설, 전시용 장비, 관련부대시설의 확보를 위한 지원
    (item6 : Prop) -- 제8조제2항제1호부터 제4호까지의 규정에 따른 사업에 대한 지원
    (item7 : Prop) -- 「공공자금관리기금법」에 따른 공공자금관리기금으로부터의 예수금에 대한 원리금 상환
    (item8 : Prop) -- 기금의 조성ㆍ운용 및 관리를 위한 경비의 지출
    (item9 : Prop) -- 「과학기술유공자 예우 및 지원에 관한 법률」에 따른 과학기술유공자에 대한 지원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

end KoreanLaw.ScienceTechnology
