import KoreanLaw.Core

/-! 기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법 -/

namespace KoreanLaw.CarbonNeutrality

/-- 제7조제1항. 국가비전의 탄소중립 목표 연도. -/
def targetYear : Nat := 2050

/-- 제7조제5항. 국가전략을 재검토하고 필요한 경우 변경한다. -/
abbrev strategyReview (intervalYears : Nat) (reviewed necessary changed : Prop) : Prop :=
  intervalYears = 5 ∧ reviewed ∧ (necessary → changed)

/-- 제8조제4항. 중장기감축목표등을 변경하거나 새로 설정한 경우의 국회 보고 의무. -/
abbrev targetReport (changed newlySet promptlyReported : Prop) : Prop :=
  changed ∨ newlySet → promptlyReported

/-- 제9조제3항. 연도별 목표 미달 시 결과 보고서 공개일부터 60일 이내 보완 계획 제출. -/
abbrev shortfallPlan (missedTarget : Prop) (daysAfterPublication : Nat)
    (submitted additionalReductions : Prop) : Prop :=
  missedTarget → daysAfterPublication ≤ 60 ∧ submitted ∧ additionalReductions

/-- 제9조제6항. 정당한 사유 없이 계획 작성ㆍ제출 또는 보완을 이행하지 않은 경우의 공표. -/
abbrev disclosure (planFailure supplementFailure goodCause published : Prop) : Prop :=
  (planFailure ∨ supplementFailure) ∧ ¬ goodCause → published

/-- 제10조제1항. 국가기본계획의 계획기간과 수립ㆍ시행 주기. -/
abbrev nationalPlan (horizonYears intervalYears : Nat) : Prop :=
  horizonYears = 20 ∧ intervalYears = 5

/-- 제11조제1항. 시ㆍ도계획의 계획기간과 수립ㆍ시행 주기. -/
abbrev provincialPlan (horizonYears intervalYears : Nat) : Prop :=
  horizonYears = 10 ∧ intervalYears = 5

/-- 제12조제1항. 시ㆍ군ㆍ구계획의 기간과 국가ㆍ시도 계획 및 지역 특성의 고려. -/
abbrev municipalPlan (horizonYears intervalYears : Nat) (national provincial localFactors : Prop) : Prop :=
  horizonYears = 10 ∧ intervalYears = 5 ∧ national ∧ provincial ∧ localFactors

/-- 제13조제1항. 국가기본계획의 연례 점검과 결과 보고서 공개. -/
abbrev annualReview (qualitative quantitative reportPublished : Prop) : Prop :=
  qualitative ∧ quantitative ∧ reportPublished

/-- 제15조제2항. 국가기후위기대응위원회는 위원장 2명을 포함하여 30명 이상 60명 이내이다. -/
abbrev committee (chairs members : Nat) : Prop :=
  chairs = 2 ∧ 30 ≤ members ∧ members ≤ 60

/-- 제15조제8항. 제4항제2호 위원의 임기와 연임 횟수. -/
abbrev appointedTerm (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제17조제2항 본문. 서면 심의ㆍ의결을 제외한 회의의 개의 및 의결 정족수. -/
abbrev passesAtMeeting (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제19조의2제2항ㆍ제3항. 기후시민회의 구성에서 고려할 요소 및 토론 결과 보고. -/
abbrev citizensAssembly (region sex age reported : Prop) : Prop :=
  region ∧ sex ∧ age ∧ reported

/-- 제26조제2항. 공공기관등의 목표 준수와 연간 이행실적 제출ㆍ공개. -/
abbrev publicEntity (complied submitted published : Prop) : Prop :=
  complied ∧ submitted ∧ published

/-- 제27조제5항. 관리업체의 비공개 요청 접수 후 심사ㆍ결정과 30일 이내 결과 통지. -/
abbrev nondisclosure (requested committeeFormed decided notified : Prop)
    (daysAfterRequest : Nat) : Prop :=
  requested → committeeFormed ∧ decided ∧ notified ∧ daysAfterRequest ≤ 30

/-- 제27조제6항. 목표 미달 시의 개선명령 기간 상한과 관리업체의 개선계획 작성ㆍ이행. -/
abbrev improvement (ordered : Prop) (months : Nat) (planned implemented : Prop) : Prop :=
  ordered → months ≤ 12 ∧ planned ∧ implemented

/-- 제28조제1항. 관리업체의 사업장ㆍ시설 이전과 승계 후 지정요건 충족. -/
abbrev succession (merger split sale lease transferred wouldQualify : Prop) : Prop :=
  (merger ∨ split ∨ sale ∨ lease) ∧ transferred ∧ wouldQualify

/-- 제28조제2항. 권리ㆍ의무 이전 시 계약서 작성일부터 15일 이내 보고할 주체. -/
abbrev transferReport (days : Nat) (transferorExists transferorReported successorReported : Prop) : Prop :=
  days ≤ 15 ∧ (transferorExists → transferorReported) ∧ (¬ transferorExists → successorReported)

/-- 제35조제4항. 등록된 국제감축실적의 거래ㆍ소멸 신고와 국경 간 이전의 사전 승인. -/
abbrev internationalCredit (traded extinguished outgoing incoming reported priorApproval : Prop) : Prop :=
  (traded ∨ extinguished → reported) ∧ (outgoing ∨ incoming → priorApproval)

/-- 제36조제5항. 정부의 배출량 등 정보ㆍ통계 분석, 검증 및 매년 공개. -/
abbrev emissionsData (analyzed verified publishedAnnually : Prop) : Prop :=
  analyzed ∧ verified ∧ publishedAnnually

/-- 제37조의2. 두 종류의 시나리오를 활용한 분야별 영향 예측과 정책 기초자료 활용. -/
abbrev prediction (nationalScenario climateScenario forecast usedForPolicy : Prop) : Prop :=
  nationalScenario ∧ climateScenario ∧ forecast ∧ usedForPolicy

/-- 제38조제1항ㆍ제3항. 국가 기후위기적응대책의 수립 주기와 수립ㆍ변경 시 심의. -/
abbrev adaptation (intervalYears : Nat) (minorAmendment reviewed : Prop) : Prop :=
  intervalYears = 5 ∧ (¬ minorAmendment → reviewed)

/-- 제39조제1항. 적응대책과 세부시행계획의 연례 점검 및 위원회 심의 후 공개. -/
abbrev progress (measuresChecked planChecked publishedAfterReview : Prop) : Prop :=
  measuresChecked ∧ planChecked ∧ publishedAfterReview

/-- 제40조제4항. 지방 적응대책 점검 결과의 제출처. 시ㆍ군ㆍ구는 관할 시ㆍ도지사에게도 제출한다. -/
abbrev localReport (municipal sentToMinister sentToGovernor : Prop) : Prop :=
  sentToMinister ∧ (municipal → sentToGovernor)

/-- 제41조제1항. 취약기관의 적응대책 수립ㆍ시행 및 이행실적 작성 주기. -/
abbrev vulnerableEntity (planYears performanceYears : Nat) : Prop :=
  planYears = 5 ∧ performanceYears = 1

/-- 제71조. 매 회계연도 교통ㆍ에너지ㆍ환경세의 1천분의 70을 전입한다. 반올림 전 금액. -/
def fundTransfer (tax : Nat) : Rat := (tax : Rat) * 70 / 1000

/-- 제72조의2. 기금 사업 성과 평가와 국회 보고. -/
abbrev fundReview (evaluated reportedToAssembly : Prop) : Prop :=
  evaluated ∧ reportedToAssembly

/-- 제78조제1항ㆍ제2항. 계획 수립ㆍ변경의 지체 없는 의회 보고와 경미한 변경의 예외. -/
abbrev legislativeReport (adopted changed minor promptlyReported : Prop) : Prop :=
  adopted ∨ (changed ∧ ¬ minor) → promptlyReported

/-- 제83조제1항. 산정자료ㆍ명세서 관련 위반 또는 개선명령 불이행 시 과태료 상한(원). -/
abbrev fine (dataViolation statementViolation failedOrder : Prop) (won : Nat) : Prop :=
  dataViolation ∨ statementViolation ∨ failedOrder → won ≤ 10000000

end KoreanLaw.CarbonNeutrality
