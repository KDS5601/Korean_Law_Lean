import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공기관의 정보공개에 관한 법률 -/

namespace KoreanLaw.InformationDisclosure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보» : LegalTerm .informationDisclosure :=
  ⟨"정보", "제2조제1호", "“정보”란 공공기관이 직무상 작성 또는 취득하여 관리하고 있는 문서(전자문서를 포함한다. 이하 같다) 및 전자매체를 비롯한 모든 형태의 매체 등에 기록된 사항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공개» : LegalTerm .informationDisclosure :=
  ⟨"공개", "제2조제2호", "“공개”란 공공기관이 이 법에 따라 정보를 열람하게 하거나 그 사본ㆍ복제물을 제공하는 것 또는 「전자정부법」 제2조제10호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 정보를 제공하는 것 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .informationDisclosure :=
  ⟨"공공기관", "제2조제3호", "“공공기관”이란 다음 각 목의 기관을 말한다.\n가. 국가기관\n1) 국회, 법원, 헌법재판소, 중앙선거관리위원회\n2) 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다) 및 그 소속 기관\n3) 「행정기관 소속 위원회의 설치ㆍ운영에 관한 법률」에 따른 위원회\n나. 지방자치단체\n다. 「공공기관의 운영에 관한 법률」 제2조에 따른 공공기관\n라. 「지방공기업법」에 따른 지방공사 및 지방공단\n마. 그 밖에 대통령령으로 정하는 기관"⟩

/-- 제22조. 설치 선언. -/
def «설치».«정보공개위원회» : Institution .informationDisclosure :=
  ⟨"정보공개위원회", "제22조", .required, "다음 각 호의 사항을 심의ㆍ조정하기 위하여 행정안전부장관 소속으로 정보공개위원회(이하 “위원회”라 한다)를 둔다.\n1. 정보공개에 관한 정책 수립 및 제도 개선에 관한 사항\n2. 정보공개에 관한 기준 수립에 관한 사항\n3. 제12조에 따른 심의회 심의결과의 조사ㆍ분석 및 심의기준 개선 관련 의견제시에 관한 사항\n4. 제24조제2항 및 제3항에 따른 공공기관의 정보공개 운영실태 평가 및 그 결과 처리에 관한 사항\n5. 정보공개와 관련된 불합리한 제도ㆍ법령 및 그 운영에 대한 조사 및 개선권고에 관한 사항\n6. 그 밖에 정보공개에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호. 정보의 요건. -/
abbrev information (createdOnDuty acquiredOnDuty managed recorded : Prop) : Prop :=
  (createdOnDuty ∨ acquiredOnDuty) ∧ managed ∧ recorded

/-- 제3조. 공공기관이 보유·관리하는 정보의 공개 원칙. -/
abbrev disclosurePrinciple (heldOrManaged proactiveDisclosureUnderAct : Prop) : Prop :=
  heldOrManaged → proactiveDisclosureUnderAct

/-- 제5조제1항. 국민의 정보공개 청구권. -/
abbrev citizenRight (citizen hasRightToRequest : Prop) : Prop :=
  citizen → hasRightToRequest

/-- 제8조제1항·제2항. 정보목록의 비치·공개 및 시설 확보. -/
abbrev inventoryEntry (exemptPart available published : Prop) : Prop :=
  ¬ exemptPart → available ∧ published
abbrev facilities (locationSecured equipmentAvailable : Prop) : Prop :=
  locationSecured ∧ equipmentAvailable

/-- 제10조제1항. 정보공개 청구 방식. -/
inductive RequestMethod where
  | application | oral
  deriving Repr, DecidableEq

/-- 제11조제1항·제2항. 공개 결정 기간 및 연장 요건. -/
def decisionDays : Nat := 10
abbrev extension (unavoidableDelay writtenNoticeWithReasons : Prop) (extraDays : Nat) : Prop :=
  unavoidableDelay ∧ writtenNoticeWithReasons ∧ 0 < extraDays ∧ extraDays ≤ 10

/-- 제12조제2항. 정보공개심의회 구성. -/
abbrev panelSize (membersIncludingChair chairs : Nat) : Prop :=
  5 ≤ membersIncludingChair ∧ membersIncludingChair ≤ 7 ∧ chairs = 1

/-- 제13조제1항·제2항. 공개 결정 시 통지 및 사본·복제물 교부. -/
abbrev disclosureNotice (timeAndPlaceNotified copiesRequested copiesDelivered : Prop) : Prop :=
  timeAndPlaceNotified ∧ (copiesRequested → copiesDelivered)

/-- 제14조. 비공개 부분을 제외한 부분 공개 요건. -/
abbrev partialDisclosure (mixed separable consistentWithRequest : Prop) : Prop :=
  mixed ∧ separable ∧ consistentWithRequest

/-- 제15조제1항·제2항. 전자적 공개 요청과 변환. -/
abbrev electronicRequired (heldElectronically requested exceptionallyDifficult : Prop) : Prop :=
  heldElectronically ∧ requested ∧ ¬ exceptionallyDifficult
abbrev conversionPermitted (heldElectronically requested substantialDisruption
    riskOfImpairment : Prop) : Prop :=
  ¬ heldElectronically ∧ requested ∧ ¬ substantialDisruption ∧ ¬ riskOfImpairment

/-- 제16조. 즉시 또는 말로 처리가 가능한 정보의 공개. -/
abbrev immediateDisclosure (immediateOrOral preparedForDisclosure publicRelations
    decidedAndQuick designatedByHead : Prop) : Prop :=
  immediateOrOral ∧ (preparedForDisclosure ∨ publicRelations ∨ decidedAndQuick ∨ designatedByHead)

/-- 제17조제1항·제2항. 실비 한도와 감면 사유. -/
abbrev costLimit (charged actualCost : Nat) : Prop := charged ≤ actualCost
abbrev mayReduceCost (recognizedPublicWelfareNeed : Prop) : Prop := recognizedPublicWelfareNeed

/-- 제18조제1항. 청구인의 이의신청. -/
abbrev objection (contestsDenial contestsPartial noDecisionAfterTwentyDays written : Prop)
    (daysSinceTrigger : Nat) : Prop :=
  (contestsDenial ∨ contestsPartial ∨ noDecisionAfterTwentyDays) ∧ written ∧ daysSinceTrigger ≤ 30

/-- 제18조제2항·제3항. 심의회 생략 사유 및 이의신청 결정기간. -/
abbrev mayOmitPanel (alreadyConsidered simpleOrRepetitive statutorySecret : Prop) : Prop :=
  alreadyConsidered ∨ simpleOrRepetitive ∨ statutorySecret
def objectionDays : Nat := 7
abbrev extendObjection (unavoidableDelay reasonsNotified : Prop) (extraDays : Nat) : Prop :=
  unavoidableDelay ∧ reasonsNotified ∧ 0 < extraDays ∧ extraDays ≤ 7

/-- 제19조제1항·제2항. 이의신청을 거치지 않고도 청구할 수 있는 행정심판. -/
abbrev administrativeAppeal (contestsDecision noDecisionAfterTwentyDays : Prop) : Prop :=
  contestsDecision ∨ noDecisionAfterTwentyDays

/-- 제20조제1항. 행정소송 제기 사유. -/
abbrev administrativeSuit (contestsDecision noDecisionAfterTwentyDays : Prop) : Prop :=
  contestsDecision ∨ noDecisionAfterTwentyDays

/-- 제21조. 제3자의 비공개 요청·이의신청 및 공개 실시까지의 기간. -/
abbrev thirdPartyRequest (daysSinceNotice : Nat) : Prop := daysSinceNotice ≤ 3
abbrev thirdPartyObjection (daysSinceDecisionNotice : Nat) : Prop := daysSinceDecisionNotice ≤ 7
abbrev disclosureInterval (daysAfterDecision : Nat) : Prop := 30 ≤ daysAfterDecision

/-- 제23조제1항·제2항. 정보공개위원회 구성. -/
abbrev commission (members chairs viceChairs nonOfficials : Nat)
    (chairIsNonOfficial genderConsidered : Prop) : Prop :=
  members = 11 ∧ chairs = 1 ∧ viceChairs = 1 ∧ nonOfficials = 7 ∧
    chairIsNonOfficial ∧ genderConsidered

/-- 제26조제1항. 국회에 제출하는 전년도 보고서. -/
abbrev annualReport (coversPreviousYear beforeRegularSession submittedToAssembly : Prop) : Prop :=
  coversPreviousYear ∧ beforeRegularSession ∧ submittedToAssembly

/-- 제28조. 정당한 정보공개를 이유로 한 불이익 금지. -/
abbrev prohibitedDisadvantage (dueToLawfulDisclosure personnelDisadvantage
    workingConditionsDiscrimination : Prop) : Prop :=
  dueToLawfulDisclosure ∧ (personnelDisadvantage ∨ workingConditionsDiscrimination)

/-- 제29조제2항. 열거된 기간의 일수 계산에 첫날부터 각 날짜를 입력. -/
structure CalendarDay where
  publicHoliday : Bool
  saturday : Bool
  deriving Repr
def countedDays (fromFirstDay : List CalendarDay) : Nat :=
  (fromFirstDay.filter fun d => !d.publicHoliday && !d.saturday).length

end KoreanLaw.InformationDisclosure
