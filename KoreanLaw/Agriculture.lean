import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업ㆍ농촌 및 식품산업 기본법 -/

namespace KoreanLaw.Agriculture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«농업» : LegalTerm .agriculture :=
  ⟨"농업", "제3조제1호", "“농업”이란 농작물재배업, 축산업, 임업 및 이들과 관련된 산업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .agriculture :=
  ⟨"농업인", "제3조제2호", "“농업인”이란 농업을 경영하거나 이에 종사하는 자로서 대통령령으로 정하는 기준에 해당하는 자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«농업경영체» : LegalTerm .agriculture :=
  ⟨"농업경영체", "제3조제3호", "“농업경영체”란 「농어업경영체 육성 및 지원에 관한 법률」 제2조제3호에 따른 농업경영체를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«생산자단체» : LegalTerm .agriculture :=
  ⟨"생산자단체", "제3조제4호", "“생산자단체”란 농업 생산력의 증진과 농업인의 권익보호를 위한 농업인의 자주적인 조직으로서 대통령령으로 정하는 단체를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«농촌» : LegalTerm .agriculture :=
  ⟨"농촌", "제3조제5호", "“농촌”이란 다음 각 목의 어느 하나에 해당하는 지역을 말한다.\n가. 읍ㆍ면의 지역\n나. 가목 외의 지역 중 그 지역의 농업, 농업 관련 산업, 농업인구 및 생활여건 등을 고려하여 농림축산식품부장관이 고시하는 지역"⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«농수산물» : LegalTerm .agriculture :=
  ⟨"농수산물", "제3조제6호", "“농수산물”이란 다음 각 목의 것을 말한다.\n가. 농산물: 농업활동으로 생산되는 산물로서 대통령령으로 정하는 것\n나. 수산물: 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업활동 및 같은 호 마목에 따른 양식업활동으로 생산되는 산물로서 대통령령으로 정하는 것"⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«식품» : LegalTerm .agriculture :=
  ⟨"식품", "제3조제7호", "“식품”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 사람이 직접 먹거나 마실 수 있는 농수산물\n나. 농수산물을 원료로 하는 모든 음식물"⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«식품산업» : LegalTerm .agriculture :=
  ⟨"식품산업", "제3조제8호", "“식품산업”이란 식품을 생산, 가공, 제조, 조리, 포장, 보관, 수송 또는 판매하는 산업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제8호의2. 정의 선언. -/
def «정의».«농식품이용권» : LegalTerm .agriculture :=
  ⟨"농식품이용권", "제3조제8호의2", "“농식품이용권”이란 저소득층 등 식품 이용 소외계층이 식품을 안정적으로 공급받을 수 있도록 일정한 금액이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다)된 증표를 말한다."⟩

/-- 제3조제8호의3. 정의 선언. -/
def «정의».«농산업» : LegalTerm .agriculture :=
  ⟨"농산업", "제3조제8호의3", "“농산업”이란 제1호에 따른 농업 및 제8호에 따른 식품산업과 농산물 가공ㆍ유통업, 농업ㆍ농촌 관련 서비스업, 농업 관련 투입재(投入材)산업 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«농업ㆍ농촌의 공익기능» : LegalTerm .agriculture :=
  ⟨"농업ㆍ농촌의 공익기능", "제3조제9호", "“농업ㆍ농촌의 공익기능”이란 농업ㆍ농촌이 가지는 다음 각 목의 어느 하나에 해당하는 기능을 말한다.\n가. 식량의 안정적 공급\n나. 국토환경 및 자연경관의 보전\n다. 수자원의 형성과 함양\n라. 토양유실 및 홍수의 방지\n마. 생태계의 보전\n바. 농촌사회의 고유한 전통과 문화의 보전"⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 농업ㆍ농촌및식품산업정책심의회» : Institution .agriculture :=
  ⟨"시ㆍ군ㆍ구 농업ㆍ농촌및식품산업정책심의회", "제15조제1항", .required, "농림축산식품부에 중앙 농업ㆍ농촌및식품산업정책심의회를 두고, 시ㆍ도에 시ㆍ도 농업ㆍ농촌및식품산업정책심의회를 두며, 시ㆍ군 및 자치구에 시ㆍ군ㆍ구 농업ㆍ농촌및식품산업정책심의회를 둔다."⟩

/-- 제23조의6제2항. 설치 선언. -/
def «설치».«지역먹거리위원회» : Institution .agriculture :=
  ⟨"지역먹거리위원회", "제23조의6제2항", .optional, "지방자치단체의 장은 제1항에 따른 지역먹거리계획의 수립ㆍ추진에 관한 중요한 사항을 심의하기 위하여 지역먹거리위원회를 둘 수 있다."⟩

/-- 제23조의6제3항. 설치 선언. -/
def «설치».«먹거리통합지원센터» : Institution .agriculture :=
  ⟨"먹거리통합지원센터", "제23조의6제3항", .optional, "지방자치단체의 장은 제1항의 지역먹거리계획에 따른 사업을 효율적으로 추진하기 위하여 다음 각 호의 업무를 수행하는 먹거리통합지원센터를 설치ㆍ운영할 수 있다.\n1. 공공급식에 지역농산물을 안정적으로 공급하기 위한 지역농산물 생산ㆍ가공ㆍ유통의 체계적 관리\n2. 농산물 생산자 조직화 및 안전성 관리\n3. 먹거리 관련 교육 및 홍보 지원\n4. 먹거리 관련 거버넌스 운영ㆍ지원\n5. 그 밖에 지역먹거리계획 수립ㆍ시행을 위하여 필요한 업무"⟩

-- 법정 용어와 설치기관 선언 끝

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
