import KoreanLaw.Core

/-! 농업ㆍ농촌 및 식품산업 기본법 -/

namespace KoreanLaw.Agriculture

/-- 제3조제2호. 농업 경영 또는 종사와 대통령령상 기준을 함께 요구한다. -/
abbrev farmer (operates works meetsCriteria : Prop) : Prop :=
  (operates ∨ works) ∧ meetsCriteria

/-- 제3조제5호. 읍ㆍ면 및 그 밖에 장관이 고시한 지역. -/
abbrev rural (town township designatedOtherArea : Prop) : Prop :=
  town ∨ township ∨ designatedOtherArea

/-- 제3조제7호. 사람이 직접 먹거나 마실 수 있는 농수산물 또는 이를 원료로 한 음식물. -/
abbrev food (directlyEdibleProduce foodMadeFromProduce : Prop) : Prop :=
  directlyEdibleProduce ∨ foodMadeFromProduce

/-- 제4조의2제1항. 농업인의 날. -/
abbrev farmersDay (month day : Nat) : Prop := month = 11 ∧ day = 11

/-- 제5조. 관련 법률의 제정ㆍ개정 시 이 법과의 부합 의무. -/
abbrev legislation (enacting amending conforms : Prop) : Prop :=
  enacting ∨ amending → conforms

/-- 제11조의2제5항. 농정원 설립ㆍ운영비 지원액의 범위. -/
abbrev instituteFunding (budget expenses amount : Nat) : Prop :=
  amount ≤ budget ∧ amount ≤ expenses

/-- 제14조제1항ㆍ제3항. 발전계획 수립과 자급목표 관련 지표 설정ㆍ고시 주기. -/
abbrev planning (planYears indicatorYears : Nat) : Prop :=
  planYears = 5 ∧ indicatorYears = 5

/-- 제14조제3항제5호. 열량 자급률의 분자와 분모. 반올림 전 비율을 비교한다. -/
abbrev calorieRatio (domestic total numerator denominator : Nat) : Prop :=
  0 < total ∧ domestic ≤ total ∧ 0 < denominator ∧
    domestic * denominator = total * numerator

/-- 제14조제4항. 기본계획을 세운 때 국회 제출과 소관 상임위원회 보고. -/
abbrev planReport (adopted promptlySubmitted reportedToCommittee : Prop) : Prop :=
  adopted → promptlySubmitted ∧ reportedToCommittee

/-- 제16조제1항. 매년 예산에 시행 사업비를 우선 반영하도록 노력할 의무. -/
abbrev budgetPriority (state localGov effortsForPriority : Prop) : Prop :=
  state ∨ localGov → effortsForPriority

/-- 제17조제3항. 정부와 지방자치단체의 연차보고서에 공통으로 포함할 사항. -/
abbrev annualReport (evaluation supplementaryPlan : Prop) : Prop :=
  evaluation ∧ supplementaryPlan

/-- 제23조의2. 식품 지원 정책을 세우고 시행할 의무. -/
abbrev foodSupport (planned implemented : Prop) : Prop := planned ∧ implemented

/-- 제23조의3제1항. 농식품이용권 지급 대상과 신청 요건. -/
abbrev voucher (underserved meetsCriteria applied : Prop) : Prop :=
  underserved ∧ meetsCriteria ∧ applied

/-- 제23조의3제2항. 수급자 확인자료 요청에는 당사자 동의가 필요하며 특별한 사유가 없으면 응한다. -/
abbrev verification (requested consent specialReason responded : Prop) : Prop :=
  requested → consent ∧ (¬ specialReason → responded)

/-- 제23조의4제2항. 거짓ㆍ부정 지정은 취소가 필수이며 그 밖의 지정기준 미달은 정지할 수 있다. -/
abbrev suspension (fraud lostCriteria : Prop) (months : Nat) : Prop :=
  ¬ fraud ∧ lostCriteria ∧ months ≤ 6

/-- 제23조의4제2항ㆍ제3항. 부정 지정 시 취소 의무와 지정 취소 전 청문. -/
abbrev revocation (fraud revoked priorHearing : Prop) : Prop :=
  (fraud → revoked) ∧ (revoked → priorHearing)

/-- 제23조의5제1항. 업무정지를 갈음할 수 있는 과징금의 사유와 상한(원). -/
abbrev substituteSurcharge (suspensionDue severeInconvenience publicRisk : Prop) (won : Nat) : Prop :=
  suspensionDue ∧ (severeInconvenience ∨ publicRisk) ∧ won ≤ 10000000

/-- 제23조의6제1항. 지역먹거리계획을 수립할 때 포함할 아홉 항목. -/
abbrev localFoodPlan (goals analysis localSupply safeProduction farmers vulnerable
    urbanRuralCooperation education otherNecessary : Prop) : Prop :=
  goals ∧ analysis ∧ localSupply ∧ safeProduction ∧ farmers ∧ vulnerable ∧
    urbanRuralCooperation ∧ education ∧ otherNecessary

/-- 제39조제4항. 직업전환ㆍ농업 재취업 지원 대상. 제3항제3호의 지원 이력 단서는 재취업에 적용한다. -/
abbrev careerSupport (eligibleFarmer changesIndustry returnsToFarming receivedTransferSupport : Prop) : Prop :=
  eligibleFarmer ∧ (changesIndustry ∨ (returnsToFarming ∧ ¬ receivedTransferSupport))

/-- 제40조. 농업경영정보를 등록하도록 할 대상 경영체. -/
abbrev registrationTarget (enterprise receivesAid seeksAid : Prop) : Prop :=
  enterprise ∧ (receivesAid ∨ seeksAid)

/-- 제47조의2제1항. 기후변화 영향ㆍ취약성 조사와 평가, 공표 및 정책 활용. -/
abbrev climateReview (intervalYears : Nat) (impact vulnerability published usedForPolicy : Prop) : Prop :=
  intervalYears = 5 ∧ impact ∧ vulnerability ∧ published ∧ usedForPolicy

/-- 제52조의2제3항. 통합정보시스템 정보 활용 시 사전 협의 및 보유ㆍ이용 목적의 제한. -/
abbrev informationUse (needsInformation consulted retainedOrUsed withinPurpose : Prop) : Prop :=
  (needsInformation → consulted) ∧ (retainedOrUsed → withinPurpose)

/-- 제61조. 농촌 외 지역 중 농촌으로 보아 지원할 수 있는 두 지역 유형. -/
abbrev quasiRural (alreadyRural promotionZone restrictedDevelopmentZone : Prop) : Prop :=
  ¬ alreadyRural ∧ (promotionZone ∨ restrictedDevelopmentZone)

/-- 제63조의2제3항. 농금원은 주된 사무소 소재지에서 설립등기를 함으로써 성립한다. -/
abbrev incorporation (registeredAtMainOffice established : Prop) : Prop :=
  registeredAtMainOffice → established

/-- 제64조. 농식품이용권 전담기관 또는 기후영향평가 위탁 업무 임직원의 공무원 의제. -/
abbrev deemedOfficial (voucherAgencyStaff entrustedClimateStaff : Prop) (article : Nat) : Prop :=
  (voucherAgencyStaff ∨ entrustedClimateStaff) ∧ 129 ≤ article ∧ article ≤ 132

end KoreanLaw.Agriculture
