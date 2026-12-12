import KoreanLaw.Core

/-! 국회법 -/

namespace KoreanLaw.NationalAssembly

/-- 제4조. 정기회 집회일의 9월 중 일자. -/
def regularSessionDay (firstIsHoliday : Bool) : Nat := if firstIsHoliday then 2 else 1

/-- 제5조제1항·제2항. 임시회 집회 공고 시점. -/
abbrev noticePeriod (daysBefore : Nat) (crisis nationalEmergency : Prop) : Prop :=
  daysBefore = 3 ∨ ((crisis ∨ nationalEmergency) ∧ daysBefore = 1)

/-- 제6조. 집회일 개회식의 생략. -/
abbrev openingCeremony (extraordinarySession held : Prop) : Prop :=
  extraordinarySession ∨ held

/-- 제7조제1항. 회기의 결정과 연장에 필요한 의결. -/
abbrev sessionResolution (fixedByVote extended extendedByVote : Prop) : Prop :=
  fixedByVote ∧ (extended → extendedByVote)

/-- 제8조제2항. 휴회 중 본회의 재개 사유. -/
abbrev resume (presidentialRequest speakerFindsUrgency : Prop) (total requests : Nat) : Prop :=
  presidentialRequest ∨ speakerFindsUrgency ∨
    (0 < total ∧ requests ≤ total ∧ total ≤ 4 * requests)

/-- 제9조제1항 본문·제2항. 의장과 부의장의 통상 임기 및 보궐 임기. -/
def ordinaryPresidingTermYears : Nat := 2
def replacementTermDays (predecessorRemainingDays : Nat) : Nat := predecessorRemainingDays

/-- 제13조. 임시의장 선출 사유. -/
abbrev temporarySpeaker (speakerUnavailable allDeputiesUnavailable : Prop) : Prop :=
  speakerUnavailable ∧ allDeputiesUnavailable

/-- 제15조제1항. 의장·부의장 선거의 무기명투표와 당선 요건. -/
abbrev election (secretBallot : Prop) (v : Vote) : Prop :=
  secretBallot ∧ v.valid ∧ majority v.yes v.total

/-- 제16조. 의장 또는 부의장 보궐선거 사유. -/
abbrev byElection (speakerVacant deputyVacant : Prop) : Prop :=
  speakerVacant ∨ deputyVacant

/-- 제33조제1항. 정당의 교섭단체 성립과 별도 교섭단체 구성. -/
abbrev partyGroup (seats : Nat) : Prop := 20 ≤ seats
abbrev separateGroup (members : Nat) (noneInOtherGroups : Prop) : Prop :=
  20 ≤ members ∧ noneInOtherGroups

/-- 제40조제1항 본문. 상임위원의 통상 임기. -/
def standingCommitteeYears : Nat := 2

/-- 제54조. 위원회의 개회와 의결. -/
abbrev committeeOpens (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ total ≤ 5 * present
abbrev committeePasses (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제73조제1항·제2항. 본회의 개의와 유회 선포의 수치 요건. -/
abbrev plenaryOpens (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ total ≤ 5 * present
abbrev mayPostpone (elapsedMinutes : Nat) (quorumNeverReached : Prop) : Prop :=
  60 ≤ elapsedMinutes ∧ quorumNeverReached

/-- 제75조제1항. 본회의 비공개가 가능한 경우. -/
abbrev mayCloseSession (speakerProposal : Prop) (signatories : Nat)
    (plenaryResolution floorLeadersConsulted securityNecessity : Prop) : Prop :=
  ((speakerProposal ∨ 10 ≤ signatories) ∧ plenaryResolution) ∨
    (floorLeadersConsulted ∧ securityNecessity)

/-- 제78조. 의사일정을 다시 정하는 사유. -/
abbrev reschedule (onAgenda couldNotOpen couldNotFinish : Prop) : Prop :=
  onAgenda ∧ (couldNotOpen ∨ couldNotFinish)

/-- 제79조제1항·제2항. 의원의 의안 발의 및 제출. -/
abbrev submission (supporters : Nat) (draft reasons cosigned submittedToSpeaker : Prop) : Prop :=
  10 ≤ supporters ∧ draft ∧ reasons ∧ cosigned ∧ submittedToSpeaker

/-- 제92조. 같은 회기 중 재발의·재제출 금지. -/
abbrev reintroductionBarred (rejected sameSession : Prop) : Prop := rejected ∧ sameSession

/-- 제109조. 헌법이나 국회법에 특별한 규정이 없는 경우의 의결정족수. -/
abbrev ordinaryVote (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

end KoreanLaw.NationalAssembly
