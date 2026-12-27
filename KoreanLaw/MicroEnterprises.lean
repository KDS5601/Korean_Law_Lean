import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소상공인기본법 -/

namespace KoreanLaw.MicroEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«소상공인» : LegalTerm .microEnterprises :=
  ⟨"소상공인", "제2조제1항", "이 법에서 “소상공인”이란 「중소기업기본법」 제2조제2항에 따른 소기업(小企業) 중 다음 각 호의 요건을 모두 갖춘 자를 말한다.\n1. 상시 근로자 수가 10명 미만일 것\n2. 업종별 상시 근로자 수 등이 대통령령으로 정하는 기준에 해당할 것"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«소상공인정책심의회» : Institution .microEnterprises :=
  ⟨"소상공인정책심의회", "제10조제1항", .required, "소상공인의 보호ㆍ육성과 관련된 주요 정책 및 계획과 그 이행에 관한 사항을 심의ㆍ조정하기 위하여 중소벤처기업부에 소상공인정책심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제10조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .microEnterprises :=
  ⟨"전문위원회", "제10조제6항", .optional, "실무조정회의는 소관 사항을 전문적으로 검토하기 위하여 분과별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 소기업에 해당하고 근로자 수와 업종별 기준을 모두 충족해야 한다. -/
abbrev qualifies (smallEnterprise : Prop) (regularWorkers : Nat) (industryCriteria : Prop) : Prop :=
  smallEnterprise ∧ regularWorkers < 10 ∧ industryCriteria

/-- 제2조제2항. 규모 확대 등으로 자격을 잃은 다음 연도부터 3년간의 간주 요건.
합병은 소기업 외의 기업과의 합병을 말한다. -/
abbrev deemed (lostStatus mergedWithNonSmall otherExclusion : Prop)
    (lossYear year : Nat) : Prop :=
  lostStatus ∧ lossYear < year ∧ year ≤ lossYear + 3 ∧ ¬ (mergedWithNonSmall ∨ otherExclusion)

/-- 제3조제2항. 지방자치단체의 지역 시책 수립ㆍ시행 요건. -/
abbrev localPolicy (followsNational considersLocalConditions adopted implemented : Prop) : Prop :=
  followsNational ∧ considersLocalConditions ∧ adopted ∧ implemented

/-- 제5조제2항. 다른 법률에 특별한 규정이 없을 때의 적용. -/
abbrev defaultRule (specialProvision applies : Prop) : Prop :=
  ¬ specialProvision → applies

/-- 제6조. 소상공인의 날 이전 1주간. 당일은 포함하지 않는다. -/
abbrev awarenessWeek (day designatedDay : Nat) : Prop :=
  day < designatedDay ∧ designatedDay ≤ day + 7

/-- 제7조제1항. 종합계획의 수립ㆍ시행 주기. -/
def planIntervalYears : Nat := 3

/-- 제7조제2항. 대통령령상 경미한 변경만 국무회의 심의에서 제외된다. -/
abbrev cabinetReview (adoption amendment minorChange reviewed : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minorChange) → reviewed

/-- 제8조제1항. 매년 시행계획과 관련 예산의 국회 제출 기한. -/
abbrev annualSubmission (month : Nat) (plan budget : Prop) : Prop :=
  1 ≤ month ∧ month ≤ 3 ∧ plan ∧ budget

/-- 제8조제5항. 협조 요청을 받은 기관의 의무. -/
abbrev cooperation (requested specialReason activelyCooperated : Prop) : Prop :=
  requested ∧ ¬ specialReason → activelyCooperated

/-- 제9조제1항. 해당 연도의 실태조사와 결과 공표. -/
abbrev annualSurvey (surveyed published : Prop) : Prop := surveyed ∧ published

/-- 제10조제3항. 위원장 1명을 포함한 소상공인정책심의회 정원. -/
abbrev council (chairs members : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 25

/-- 제23조. 시장의 급격한 경색으로 상당수 소상공인에게 경영상 어려움이나 그 우려가 생긴 경우. -/
abbrev stabilization (marketContraction widespreadDistress riskOfDistress measures : Prop) : Prop :=
  marketContraction ∧ (widespreadDistress ∨ riskOfDistress) → measures

/-- 제25조. 폐업자와 폐업 예정자에 대한 정부의 지원 시책. -/
abbrev restart (closed intendsClosure supportMeasures : Prop) : Prop :=
  closed ∨ intendsClosure → supportMeasures

/-- 제26조제2항. 제1항의 소상공인 공제제도에는 보험업법을 적용하지 않는다. -/
abbrev mutualAid (scheme insuranceActApplies : Prop) : Prop :=
  scheme → ¬ insuranceActApplies

/-- 제28조제2항. 예비 소상공인의 정보 제공 요청에 대한 지방자치단체의 의무. -/
abbrev startupInformation (prospectiveOwner requested informationProvided : Prop) : Prop :=
  prospectiveOwner ∧ requested → informationProvided

/-- 제29조. 재난 피해 예방ㆍ대응 등 지원 시책의 대상 요건. -/
abbrev disasterSupport (owner disaster seriousLoss threatenedLoss : Prop) : Prop :=
  owner ∧ disaster ∧ (seriousLoss ∨ threatenedLoss)

/-- 제36조제1항. 시책에 참여하려는 자의 확인자료 제출. -/
abbrev verification (seeksParticipation submittedEvidence : Prop) : Prop :=
  seeksParticipation → submittedEvidence

/-- 제36조제3항. 국세청장에게 과세정보를 요청할 때의 문서와 필수 기재 사항. -/
abbrev taxRequest (written workerCount sales totalAssets : Prop) : Prop :=
  written ∧ workerCount ∧ sales ∧ totalAssets

/-- 제37조제1항. 비소상공인이 거짓 자료로 시책에 참여한 경우의 과태료 상한(원). -/
abbrev falseSubmission (owner falseEvidence participated : Prop) (won : Nat) : Prop :=
  ¬ owner ∧ falseEvidence ∧ participated → won ≤ 5000000

end KoreanLaw.MicroEnterprises
