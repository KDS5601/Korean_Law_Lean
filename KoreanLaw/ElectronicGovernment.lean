import KoreanLaw.Core

/-! 전자정부법 -/

namespace KoreanLaw.ElectronicGovernment

/-- 제5조제1항. 전자정부기본계획의 수립. -/
abbrev masterPlan (combinesAgencyPlans : Prop) (intervalYears : Nat) : Prop :=
  combinesAgencyPlans ∧ intervalYears = 5

/-- 제5조제2항. 전자정부기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems5p2
    (item1 : Prop) -- 전자정부 구현의 기본방향 및 중장기 발전방향
    (item2 : Prop) -- 전자정부 구현을 위한 관련 법령ㆍ제도의 정비
    (item3 : Prop) -- 전자정부서비스의 제공 및 활용 촉진
    (item4 : Prop) -- 전자적 행정관리
    (item5 : Prop) -- 행정정보 공동이용의 확대 및 안전성 확보
    (item6 : Prop) -- 정보기술아키텍처의 도입 및 활용
    (item7 : Prop) -- 정보자원의 통합ㆍ공동이용 및 효율적 관리
    (item8 : Prop) -- 전자정부 표준화, 상호운용성 확보 및 공유서비스의 확대
    (item9 : Prop) -- 전자정부사업 및 지역정보화사업의 추진과 성과 관리
    (item10 : Prop) -- 전자정부 구현을 위한 업무 재설계
    (item11 : Prop) -- 전자정부의 국제협력
    (item12 : Prop) -- 그 밖에 정보화인력의 양성 등 전자정부의 구현ㆍ운영 및 발전에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12

/-- 제5조의2제1항. 기관별 계획 수립·제출. -/
abbrev agencyPlan (prepared submitted : Prop) (intervalYears : Nat) : Prop :=
  prepared ∧ submitted ∧ intervalYears = 5

/-- 제5조의3제1항. 전자정부의 날의 월과 일. -/
def calendarDate5a3p1 : Nat × Nat := (6, 24)

/-- 제21조제1항. 전자정부서비스의 민간 참여 및 활용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem21p1
    (item1 : Prop) -- 민간등의 서비스와 결합하여 전자정부서비스를 개발ㆍ제공하는 방법
    (item2 : Prop) -- 민간등의 서비스를 그대로 전자정부서비스로 제공하는 방법
    : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 개선 방안 수립 및 제출 기한. -/
abbrev improvementPlan (prepared submitted : Prop) (daysSinceRecommendation : Nat) : Prop :=
  prepared ∧ submitted ∧ daysSinceRecommendation ≤ 30

/-- 제39조제2항. 행정정보 공동이용의 신청ㆍ승인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem39p2
    (item1 : Prop) -- 공동이용을 신청한 행정정보가 다른 법률 또는 다른 법률에서 위임한 명령(국회규칙, 대법원규칙, 헌법재판소규칙, 중앙선거관리위원회규칙, 감사원규칙, 대통령령, 총리령ㆍ부령 및 조례ㆍ규칙만 해당한다)에서 비밀 또는 비공개 사항으로 규정된 경우
    (item2 : Prop) -- 공동이용을 신청한 행정정보가 국가안전보장 또는 국방ㆍ통일ㆍ외교관계 등에 관한 사항으로서 공동이용할 경우에는 국가의 중대한 이익을 크게 해칠 우려가 있다고 인정되는 경우
    (item3 : Prop) -- 공동이용을 신청한 기관(이하 "신청기관"이라 한다)이 공동이용하려는 행정정보가 그 신청기관 고유의 업무수행에 필요하지 아니하다고 인정되는 경우
    (item4 : Prop) -- 그 밖에 이 법에 따른 공동이용의 목적이나 행정정보의 안전성과 신뢰성을 해칠 우려가 있다고 인정되는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제5항. 행정정보 공동이용의 신청ㆍ승인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem39p5
    (item1 : Prop) -- 이미 공동이용의 승인을 한 사무에 있어 법령의 제정ㆍ개정 등으로 인하여 단순히 그 명칭이나 소관 부서 등이 변경되는 경우
    (item2 : Prop) -- 「민원 처리에 관한 법률」 제36조제1항에 따른 민원처리기준표에 올라있는 민원의 처리를 위하여 행정정보 공동이용이 필요한 경우
    : Prop :=
  item1 ∨ item2

/-- 제39조제7항. 행정정보 공동이용의 신청ㆍ승인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem39p7
    (item1 : Prop) -- 그 기관의 공동이용에 관한 사항을 총괄관리할 권한이 있는 사람
    (item2 : Prop) -- 그 기관의 업무담당자에게 행정정보에 접근할 수 있는 권한을 부여할 권한이 있는 사람
    (item3 : Prop) -- 공동이용을 통하여 처리하는 소관 업무와 행정정보에 접근할 권한이 있는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 심사ㆍ승인ㆍ협의의 의제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem40p2
    (item1 : Prop) -- 「부동산등기법」 제109조의2제1항에 따른 등기정보자료의 이용ㆍ활용에 관한 심사ㆍ승인 및 협의
    (item2 : Prop) -- 「가족관계의 등록 등에 관한 법률」 제13조제1항에 따른 등록전산정보자료의 이용ㆍ활용에 관한 심사ㆍ승인 및 협의
    (item3 : Prop) -- 「주민등록법」 제30조에 따른 주민등록전산정보자료의 이용ㆍ활용에 관한 심사 및 승인
    (item4 : Prop) -- 「공간정보의 구축 및 관리 등에 관한 법률」 제76조에 따른 지적전산자료의 이용ㆍ활용에 관한 심사 및 승인
    (item5 : Prop) -- 「자동차관리법」 제69조제2항에 따른 전산자료의 이용에 관한 심의 및 승인
    (item6 : Prop) -- 「건축법」 제32조에 따른 전산자료의 이용에 관한 심사 및 승인
    (item7 : Prop) -- 「상업등기법」 제21조제2항에 따른 등기전산정보자료의 이용ㆍ활용에 관한 심사ㆍ승인 및 협의
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제41조제1항. 행정정보 공동이용 승인의 철회 및 정지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem41p1
    (item1 : Prop) -- 제39조제2항에 따라 정한 공동이용의 조건을 위반한 경우
    (item2 : Prop) -- 공동이용을 신청한 후에 제39조제2항 각 호의 어느 하나에 해당하는 사유가 발생한 경우
    (item3 : Prop) -- 제35조에 따른 금지행위를 하거나 제74조에 따른 준수의무를 위반한 경우
    (item4 : Prop) -- 그 밖에 제1호부터 제3호까지의 경우에 준하여 행정정보의 공동이용을 금지하여야 할 불가피한 사유가 있는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 정보주체의 사전동의 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p2
    (item1 : Prop) -- 정보주체의 생명 또는 신체를 보호하기 위하여 긴급하게 공동이용할 필요가 있는 경우
    (item2 : Prop) -- 법령에 따라 정보주체에게 의무를 부과하거나 권리ㆍ이익을 취소ㆍ철회하는 업무를 수행하기 위하여 공동이용이 불가피한 경우
    (item3 : Prop) -- 법령을 위반한 정보주체에 대한 조사 또는 처벌 등 제재와 관련된 업무를 수행하기 위하여 공동이용이 불가피한 경우
    (item4 : Prop) -- 그 밖에 법령에서 정하는 업무를 수행함에 있어서 정보주체의 사전동의를 받는 것이 그 업무 또는 정보의 성질에 비추어 현저히 부적합하다고 인정되는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제2항. 열람 신청 후 통보와 정당한 지연 사유. -/
abbrev accessNotice (justifiedDelay promptlyAfterCauseEnds : Prop) (daysSinceRequest : Nat) : Prop :=
  (¬ justifiedDelay → daysSinceRequest ≤ 10) ∧ (justifiedDelay → promptlyAfterCauseEnds)

/-- 제43조제3항. 정보주체의 열람청구권의 수치 요건 ‘30일 이내’. -/
abbrev bound43p3 (days : Nat) : Prop := days ≤ 30

/-- 제43조의2제7항. 정보주체 본인에 관한 행정정보의 제공요구권 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43a2p7
    (item1 : Prop) -- 제10조에 따른 민원인 등의 본인 확인 방법
    (item2 : Prop) -- 행정기관등이 보유하고 있는 지문 등의 생체정보를 이용하는 방법
    (item3 : Prop) -- 「주민등록법」 제35조제2호, 「도로교통법」 제137조제7항 또는 「여권법」 제23조의2제2항에 따라 신분증명서의 진위를 확인하는 방법
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 방법
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조제1항. 감리법인 등의 결격사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem61p1
    (item1 : Prop) -- 피성년후견인 또는 피한정후견인
    (item2 : Prop) -- 제62조에 따라 등록이 취소된 감리법인의 임원으로서 등록이 취소된 날부터 2년이 지나지 아니한 사람(등록취소의 원인이 된 행위를 한 사람과 그 대표자를 말한다)
    : Prop :=
  item1 ∨ item2

/-- 제62조제1항. 감리법인의 등록취소 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem62p1
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 등록을 한 경우
    (item2 : Prop) -- 최근 3년간 3회 이상의 업무정지처분을 받은 경우
    (item3 : Prop) -- 업무정지기간에 정보시스템 감리를 한 경우. 다만, 제63조에 따라 업무정지기간에 정보시스템 감리를 한 경우에는 그러하지 아니하다.
    (item4 : Prop) -- 제57조제6항을 위반하여 감리기준을 준수하지 아니하고 감리업무를 수행한 경우
    (item5 : Prop) -- 제58조제1항에 따른 등록기준에 미달하게 된 경우
    (item6 : Prop) -- 제58조제2항에 따른 변경사항을 신고하지 아니하거나 거짓으로 신고한 경우
    (item7 : Prop) -- 제59조제1항을 위반하여 감리원이 아닌 사람에게 감리업무를 수행하게 한 경우
    (item8 : Prop) -- 제59조제2항을 위반하여 거짓으로 감리보고서를 작성한 경우
    (item9 : Prop) -- 제59조제3항을 위반하여 다른 자에게 자기의 명칭을 사용하여 정보시스템 감리를 하게 한 경우
    (item10 : Prop) -- 임원이 제61조제1항에 따른 결격사유에 해당되는 경우. 다만, 결격사유에 해당되는 날부터 6개월 이내에 해당 임원을 바꾸어 임명하는 경우에는 그러하지 아니하다.
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제62조제1항. 감리법인의 등록취소 등의 수치 요건 ‘1년 이내’. -/
abbrev bound62p1 (years : Nat) : Prop := years ≤ 1

/-- 제63조제2항. 특별한 사유가 없는 경우 계약 해지 기간. -/
abbrev terminationPeriod (daysSinceKnowledge : Nat) : Prop := daysSinceKnowledge ≤ 30

/-- 제64조의2제1항. 전자정부사업관리의 위탁 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem64a2p1
    (item1 : Prop) -- 대국민 서비스 및 행정의 효율성에 미치는 영향이 큰 사업
    (item2 : Prop) -- 사업의 난이도가 높아 특별한 관리가 필요한 사업
    (item3 : Prop) -- 그 밖에 사업의 원활한 수행을 위하여 행정기관등의 장이 전자정부사업관리의 위탁이 필요하다고 인정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조. 비밀누설 등의 금지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem74
    (item1 : Prop) -- 행정정보를 공동이용하는 사무
    (item2 : Prop) -- 감리업무
    (item3 : Prop) -- 제64조의2제1항에 따라 위탁받은 전자정부사업관리 업무
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제1항. 벌칙의 수치 요건 ‘10년 이하’. -/
abbrev bound76p1 (years : Nat) : Prop := years ≤ 10

/-- 제76조제2항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p2
    (item1 : Prop) -- 제35조제2호를 위반하여 행정정보 공동이용을 위한 정보시스템을 정당한 이유 없이 위조ㆍ변경ㆍ훼손하거나 이용한 자
    (item2 : Prop) -- 제35조제3호를 위반하여 행정정보를 변경하거나 말소하는 방법 및 프로그램을 공개ㆍ유포하는 행위를 한 자
    : Prop :=
  item1 ∨ item2

/-- 제76조제2항. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound76p2 (years : Nat) : Prop := years ≤ 5

/-- 제76조제3항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p3
    (item1 : Prop) -- 다른 사람의 모바일신분증이나 모바일신분증의 이미지 파일 또는 복사본(이하 이 항에서 "모바일신분증등"이라 한다)을 부정하게 사용한 자
    (item1a2 : Prop) -- 모바일신분증등을 변조하거나 변조된 모바일신분증등을 행사한 자
    (item1a3 : Prop) -- 모바일신분증으로 오인ㆍ혼동할 수 있도록 이미지 파일, 전자문서 또는 복사본 등을 위조하거나 위조된 모바일신분증등을 행사한 자
    (item1a4 : Prop) -- 부정하게 사용할 목적으로 모바일신분증등이나 위조 또는 변조된 모바일신분증등을 제공하거나 제공받은 자 또는 이를 알선한 자
    (item1a5 : Prop) -- 제35조제4호를 위반하여 행정정보를 누설하는 행위를 한 자
    (item2 : Prop) -- 제35조제5호를 위반하여 행정정보를 권한 없이 처리하거나 권한 범위를 넘어서 처리하는 행위를 한 자
    (item3 : Prop) -- 제35조제6호를 위반하여 행정정보를 권한 없이 다른 사람으로 하여금 이용하게 하는 행위를 한 자
    (item4 : Prop) -- 제35조제7호를 위반하여 승인받지 아니한 방식으로 행정정보를 공동이용하거나 승인받지 아니한 정보시스템 또는 저장장치에 저장한 자
    (item5 : Prop) -- 제74조를 위반하여 직무상 알게 된 비밀을 누설하거나 도용한 자
    : Prop :=
  item1 ∨ item1a2 ∨ item1a3 ∨ item1a4 ∨ item1a5 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조제3항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound76p3 (years : Nat) : Prop := years ≤ 3

/-- 제76조제4항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound76p4 (years : Nat) : Prop := years ≤ 2

/-- 제76조제5항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound76p5 (years : Nat) : Prop := years ≤ 2

/-- 제76조제6항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound76p6 (years : Nat) : Prop := years ≤ 1

/-- 제78조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem78p1
    (item1 : Prop) -- 제42조제1항을 위반하여 정보주체의 사전동의를 받지 아니한 자
    (item2 : Prop) -- 제43조제2항 및 제3항을 위반하여 정당한 사유 없이 정보주체에게 같은 조 제1항 각 호의 사항을 통보하지 아니한 자
    : Prop :=
  item1 ∨ item2

end KoreanLaw.ElectronicGovernment
