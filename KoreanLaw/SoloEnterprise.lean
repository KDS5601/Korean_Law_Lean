import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 1인 창조기업 육성에 관한 법률 -/

namespace KoreanLaw.SoloEnterprise

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«1인 창조기업» : LegalTerm .soloEnterprise :=
  ⟨"1인 창조기업", "제2조제1호", "“1인 창조기업”이란 창의성과 전문성을 갖춘 1인 또는 5인 미만의 공동사업자로서 상시근로자 없이 사업을 영위하는 자(부동산업 등 대통령령으로 정하는 업종을 영위하는 자는 제외한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«청년 1인 창조기업» : LegalTerm .soloEnterprise :=
  ⟨"청년 1인 창조기업", "제2조제2호", "“청년 1인 창조기업”이란 39세 이하인 청년이 소유하거나 경영하는 1인 창조기업으로서 대통령령으로 정하는 기준에 해당하는 기업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 설립 촉진과 성장기반 조성을 통한 육성 및 국민경제 발전. -/
abbrev purpose (encourageFormation createGrowthBase fosterEnterprises developEconomy : Prop) :=
  encourageFormation ∧ createGrowthBase ∧ fosterEnterprises ∧ developEconomy

/-- 제2조제1호. 1인 또는 5인 미만의 공동사업자. 업종 제외는 대통령령에 따른 입력이다. -/
abbrev enterprise (operators regularWorkers : Nat)
    (creative expertise conductsBusiness excludedSector : Prop) :=
  creative ∧ expertise ∧ (operators = 1 ∨ (2 ≤ operators ∧ operators < 5)) ∧
  regularWorkers = 0 ∧ conductsBusiness ∧ ¬ excludedSector

/-- 제2조제2호. 한 청년이 해당 기업을 소유하거나 경영하는 경우의 요건. -/
abbrev youthEnterprise (qualifyingEnterprise : Prop) (age : Nat)
    (owns manages meetsDecreeCriteria : Prop) :=
  qualifyingEnterprise ∧ age ≤ 39 ∧ (owns ∨ manages) ∧ meetsDecreeCriteria

/-- 제3조. 규모 확대로 요건을 벗어난 해의 다음 해부터 3년간의 인정 특례. -/
abbrev recognition (ceasedDueToGrowth mergedWithOtherEnterprise excludedByDecree : Prop)
    (eventYear currentYear : Nat) :=
  ceasedDueToGrowth ∧ ¬ mergedWithOtherEnterprise ∧ ¬ excludedByDecree ∧
  eventYear < currentYear ∧ currentYear ≤ eventYear + 3

/-- 제4조. 다른 법률의 특별 규정에 대한 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제5조제1항. 관계 중앙행정기관의 장과 협의를 거치는 육성계획 수립 주기(년). -/
def planYears : Nat := 3

/-- 제6조제1항. 매년 실태조사 및 결과 공표. -/
abbrev survey (conductedAnnually published : Prop) := conductedAnnually ∧ published

/-- 제7조. 종합관리시스템의 구축·운영 목적. -/
abbrev informationSystem (manageInformation enableCooperation provideUsefulInformation : Prop) :=
  manageInformation ∧ enableCooperation ∧ provideUsefulInformation

/-- 제8조제1항. 지원센터 지정 대상의 전문인력 및 시설 요건. -/
abbrev supportCenter (institutionOrGroup professionalStaff facilities : Prop) :=
  institutionOrGroup ∧ professionalStaff ∧ facilities

/-- 제9조제1항. 지식서비스 거래 지원 대상에 명시된 두 유형. -/
abbrev knowledgeService (enterpriseProvider recipientFromEnterprise : Prop) :=
  enterpriseProvider ∨ recipientFromEnterprise

/-- 제10조제1항. 교육훈련 지원의 대상. -/
abbrev training (enterprise prospectiveOperator : Prop) := enterprise ∨ prospectiveOperator

/-- 제11조제1항. 기술개발 지원의 대상. -/
abbrev technology (enterprise excellentIdeasAndTechnology : Prop) :=
  enterprise ∧ excellentIdeasAndTechnology

/-- 제12조제1항. 사업화 지원 대상의 선정. -/
abbrev commercialization (enterprise highSuccessPotential selected : Prop) :=
  enterprise ∧ highSuccessPotential ∧ selected

/-- 제13조. 해외진출 지원사업으로 열거한 예. -/
inductive InternationalProgram where
  | technologyExchange | personnelExchange | internationalEvent
  deriving Repr, DecidableEq

/-- 제14조. 홍보사업 등의 세 유형. -/
inductive Promotion where
  | successStories | forumOrSeminar | otherAnnouncedByMinister
  deriving Repr, DecidableEq

/-- 제15조제1항. 정부가 할 수 있는 금융 지원. -/
inductive Finance where
  | loan | investment | otherNecessarySupport
  deriving Repr, DecidableEq

/-- 제15조의2. 청년 1인 창조기업을 우대할 수 있는 조문 범위. -/
abbrev preference (youthOwnedOrManagedEnterprise : Prop) (article : Number) :=
  youthOwnedOrManagedEnterprise ∧ article.sub = 0 ∧ 9 ≤ article.main ∧ article.main ≤ 15

/-- 제16조제1항. 전담기관 지정 권한. -/
abbrev dedicatedInstitution (forEffectivePolicy mayDesignate : Prop) :=
  forEffectivePolicy → mayDesignate

/-- 제17조. 조세 관계 법률에 따른 감면의 범위. -/
abbrev taxRelief (enterprise authorizedByTaxLaw : Prop) := enterprise ∧ authorizedByTaxLaw

/-- 제18조. 전통식품·수산전통식품 제조 기업에 대한 품질인증기준 특례. -/
abbrev certification (enterprise traditionalFood traditionalSeafood byDecree : Prop) :=
  enterprise ∧ (traditionalFood ∨ traditionalSeafood) ∧ byDecree

/-- 제19조제1항. 감독상 필요에 따른 보고·자료 제출 명령과 검사 권한. -/
abbrev supervision (necessary mayRequireRecords mayInspect : Prop) :=
  necessary → mayRequireRecords ∧ mayInspect

/-- 제20조. 지정 취소·업무 정지 등 청문을 해야 하는 사유. -/
abbrev hearing (centerCancellationOrSuspension schoolCancellationOrSuspension
    projectSelectionRevoked institutionDesignationRevoked : Prop) :=
  centerCancellationOrSuspension ∨ schoolCancellationOrSuspension ∨
  projectSelectionRevoked ∨ institutionDesignationRevoked

/-- 제21조제1항. 중앙행정기관의 장이 일부 권한을 위임하는 경우. -/
abbrev delegation (partialPower grantedByDecree listedLocalAuthority : Prop) :=
  partialPower ∧ grantedByDecree ∧ listedLocalAuthority

/-- 제22조. 위탁업무에 종사하는 임직원의 공무원 의제 범위. -/
abbrev deemedOfficial (employeeOnEntrustedDuties : Prop) (article : Number) :=
  employeeOnEntrustedDuties ∧ article.sub = 0 ∧ 129 ≤ article.main ∧ article.main ≤ 132

/-- 제23조제1항. 유사 명칭 사용의 과태료 상한(원). -/
def similarNameMaxWon : Nat := 1000000

end KoreanLaw.SoloEnterprise
