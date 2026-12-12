import KoreanLaw.Core

/-! 2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법.
법문과 제정 부칙 제2조의 유효기간은 따로 표현한다. -/

namespace KoreanLaw.PyeongChang2018

/-- 제3조. 대회관련시설 사업·특구의 규제완화 특례 및 더 완화된 다른 법률에 대한 단서. -/
abbrev priority (coveredRegulatoryRelief otherLawMoreRelaxed thisActFirst followOtherLaw : Prop) :=
  coveredRegulatoryRelief →
    (¬ otherLawMoreRelaxed → thisActFirst) ∧ (otherLawMoreRelaxed → followOtherLaw)

/-- 제4조제2항. 장애인에 대한 차별 없는 안전하고 편리한 운영을 위한 조치. -/
abbrev accessibility (withoutDiscrimination safe convenient : Prop) :=
  withoutDiscrimination ∧ safe ∧ convenient

/-- 제5조제1항. 조직위원회 설립 인가. -/
abbrev organization (established ministerApproval : Prop) := established → ministerApproval

/-- 제21조. 사업계획서와 예산서의 다음 연도 개시 전 승인 기한(개월). -/
abbrev budget (planApproved budgetApproved : Prop) (monthsBefore : Nat) :=
  planApproved ∧ budgetApproved ∧ 1 ≤ monthsBefore

/-- 제22조. 다음 연도 3월 말까지 결산보고서 및 사업실적 제출. -/
abbrev settlement (report resultsAttached toMinister byEndOfMarchNextYear : Prop) :=
  report ∧ resultsAttached ∧ toMinister ∧ byEndOfMarchNextYear

/-- 제24조. 조직위원회 외의 자의 명칭 사용 제한. -/
abbrev nameBar (organizingCommittee sameName similarName : Prop) :=
  ¬ organizingCommittee ∧ (sameName ∨ similarName)

/-- 제25조의2. 조직위원회 발행 입장권의 부정판매 금지 요건. -/
abbrev ticketResaleBar (committee entrusted habitual commercial : Prop) (purchase resale : Nat) :=
  ¬ committee ∧ ¬ entrusted ∧ (habitual ∨ commercial) ∧ purchase < resale

/-- 제26조제2항. 대회지원위원회 정원과 위원장. -/
abbrev supportCommittee (total : Nat) (primeMinisterChairs : Prop) :=
  1 ≤ total ∧ total ≤ 30 ∧ primeMinisterChairs

/-- 제44조. 특구 지정 고시에 따른 종합계획상 지정 등의 의제. -/
abbrev deemedDesignation (notice coveredByPlan listed deemed : Prop) :=
  notice ∧ coveredByPlan ∧ listed → deemed

/-- 제45조제1항. 특구 내 허가 대상과 대통령령상 제외. -/
abbrev permit (inZone prescribedActOrChange excludedByDecree : Prop) :=
  inZone ∧ prescribedActOrChange ∧ ¬ excludedByDecree

/-- 제46조. 특구 지정 해제의 의견 청취, 협의, 심의·의결. -/
abbrev revocation (localViewsHeard consultedCentralAuthorities deliberated resolved : Prop) :=
  localViewsHeard ∧ consultedCentralAuthorities ∧ deliberated ∧ resolved

/-- 제47조. 필요시 도지사 소속 전담기구 설치 권한. -/
abbrev organizationInProvince (necessary governorMayEstablish : Prop) :=
  necessary → governorMayEstablish

/-- 제60조제1항. 비용 부담 원칙과 지방자치단체 시행 사업의 일부 보조. -/
abbrev developmentCost (developerBearsCost localProject subsidyUnderDecreePermitted : Prop) :=
  developerBearsCost ∧ (localProject → subsidyUnderDecreePermitted)

/-- 제65조. 사업시행에 따른 이주자 및 특구 내 주민의 우선고용. -/
abbrev employmentPreference (displacedByProject zoneResident : Prop) :=
  displacedByProject ∨ zoneResident

/-- 제76조제1항. 중기·장기 지역문화예술진흥계획. -/
abbrev artsPlan (mediumTerm longTerm adopted implemented : Prop) :=
  mediumTerm ∧ longTerm ∧ adopted ∧ implemented

/-- 제81조. 특구 내 일정 규모 이하 경상거래에 대한 직접 지급 허용 요건. -/
abbrev directPayment (zoneCurrentTransaction statutoryExternalMeans : Prop) (amount limit : Nat) :=
  zoneCurrentTransaction ∧ amount ≤ limit ∧ statutoryExternalMeans

/-- 제91조. 업무 관련 행위의 양벌규정과 상당한 주의·감독의 단서. -/
abbrev additionalFine (listedActor inBusiness offence89 offence90 dueCareAndSupervision : Prop) :=
  listedActor ∧ inBusiness ∧ (offence89 ∨ offence90) ∧ ¬ dueCareAndSupervision

/-- 부칙(법률 제11226호) 제2조에 열거된 번호와 명시된 기한.
가지조문에 관한 확장 해석 없이 열거된 본조와 제6조의2만 적는다. -/
abbrev sunsetListed (n : Number) :=
  (n.sub = 0 ∧ (n.main = 5 ∨ n.main = 6 ∨ (7 ≤ n.main ∧ n.main ≤ 39) ∨
    (83 ≤ n.main ∧ n.main ≤ 85) ∨ n.main = 88 ∨ n.main = 90 ∨ n.main = 92)) ∨
  (n.main = 6 ∧ n.sub = 2)
def sunsetDate : Nat × Nat × Nat := (2019, 3, 31)

end KoreanLaw.PyeongChang2018
