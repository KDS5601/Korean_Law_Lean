import KoreanLaw.Core

/-! 법령 등 공포에 관한 법률 -/

namespace KoreanLaw.Promulgation

/-- 제2조. 전문을 붙이는 공포문과 공고문. -/
inductive Document where
  | amendment | act | treaty | presidentialDecree | proposedAmendment | budget | treasuryContract
  deriving Repr, DecidableEq

/-- 제3조. 헌법개정안 공고문에 적는 발의 사실. -/
abbrev proposal (byPresident : Prop) (members sponsors : Nat) : Prop :=
  byPresident ∨ (0 < members ∧ sponsors ≤ members ∧ majority sponsors members)

/-- 제4조. 헌법개정 공포문에 적는 국회 및 국민투표 요건. -/
abbrev ratification (members votes electorate turnout approvals : Nat) : Prop :=
  0 < members ∧ votes ≤ members ∧ twoThirds votes members ∧
    turnout ≤ electorate ∧ majority turnout electorate ∧
    approvals ≤ turnout ∧ majority approvals turnout

/-- 제5조제1항. 대통령의 법률 공포문 작성 요건. -/
abbrev presidentialAct (assemblyPassageRecorded signedThenSealed dated premierSigned ministersSigned : Prop) : Prop :=
  assemblyPassageRecorded ∧ signedThenSealed ∧ dated ∧ premierSigned ∧ ministersSigned

/-- 제5조제2항. 국회의장의 법률 공포문 작성 요건. -/
abbrev speakerAct (passageRecorded authorityRecorded speakerSignedThenSealed dated : Prop) : Prop :=
  passageRecorded ∧ authorityRecorded ∧ speakerSignedThenSealed ∧ dated

/-- 제6조. 조약 공포문 전문의 기재 사항. -/
abbrev treatyPreamble (assemblyConsent cabinetDeliberation : Prop) : Prop :=
  assemblyConsent ∨ cabinetDeliberation

/-- 제7조. 대통령령 공포문의 작성 요건. -/
abbrev decree (deliberationRecorded signedThenSealed dated countersigned : Prop) : Prop :=
  deliberationRecorded ∧ signedThenSealed ∧ dated ∧ countersigned

/-- 제8조. 예산 및 예산 외 국고부담계약 공고문의 작성 요건. -/
abbrev budgetNotice (passageRecorded signedThenSealed dated countersigned : Prop) : Prop :=
  passageRecorded ∧ signedThenSealed ∧ dated ∧ countersigned

/-- 제9조제1항. 총리령 공포. -/
abbrev primeMinisterOrdinance (dated signedByPremier sealAfterSignature : Prop) : Prop :=
  dated ∧ signedByPremier ∧ sealAfterSignature

/-- 제9조제2항. 부령 공포. -/
abbrev ministryOrdinance (dated signedByMinister sealAfterSignature : Prop) : Prop :=
  dated ∧ signedByMinister ∧ sealAfterSignature

/-- 제10조제2항. 국회의장이 공포하는 법률의 번호 표시. -/
abbrev speakerNumber (promulgatedBySpeaker separateNumber distinctMark : Prop) : Prop :=
  promulgatedBySpeaker → separateNumber ∧ distinctMark

/-- 제11조제2항. 국회의장의 법률 공포에 필요한 서울특별시 발행 일간신문 수. -/
abbrev newspapers (seoulDailies : Nat) : Prop := 2 ≤ seoulDailies

/-- 제12조. 발행일과 공포일 또는 공고일. -/
abbrev publicationDate (issueDay publicationDay : Nat) : Prop := publicationDay = issueDay

/-- 제13조. 특별한 규정이 없는 대통령령·총리령·부령의 공포 후 경과 일수. -/
def defaultWaitingDays : Nat := 20

/-- 제13조의2. 법령의 시행유예기간과 긴급 시행의 예외. -/
abbrev minimumDelay (directlyRestrictsRights directlyImposesDuty urgentSpecialReason : Prop) (days : Nat) : Prop :=
  (directlyRestrictsRights ∨ directlyImposesDuty) ∧ ¬ urgentSpecialReason → 30 ≤ days

end KoreanLaw.Promulgation
