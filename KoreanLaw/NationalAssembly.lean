import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국회법 -/

namespace KoreanLaw.NationalAssembly

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제22조제1항. 설치 선언. -/
def «설치».«국회도서관» : Institution .nationalAssembly :=
  ⟨"국회도서관", "제22조제1항", .required, "국회의 도서 및 입법자료에 관한 업무를 처리하기 위하여 국회도서관을 둔다."⟩

/-- 제22조의4제1항. 설치 선언. -/
def «설치».«국회기록원» : Institution .nationalAssembly :=
  ⟨"국회기록원", "제22조의4제1항", .required, "국회 의정활동 관련 기록물의 수집ㆍ분류ㆍ정리ㆍ보존ㆍ평가ㆍ활용 등 국회의 기록물관리에 관한 업무를 처리하기 위하여 국회기록원을 둔다."⟩

/-- 제44조제1항. 설치 선언. -/
def «설치».«특별위원회» : Institution .nationalAssembly :=
  ⟨"특별위원회", "제44조제1항", .optional, "국회는 둘 이상의 상임위원회와 관련된 안건이거나 특히 필요하다고 인정한 안건을 효율적으로 심사하기 위하여 본회의의 의결로 특별위원회를 둘 수 있다."⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«예산결산특별위원회» : Institution .nationalAssembly :=
  ⟨"예산결산특별위원회", "제45조제1항", .required, "예산안, 기금운용계획안 및 결산(세입세출결산과 기금결산을 말한다. 이하 같다)을 심사하기 위하여 예산결산특별위원회를 둔다."⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«윤리특별위원회» : Institution .nationalAssembly :=
  ⟨"윤리특별위원회", "제46조제1항", .required, "의원의 자격심사ㆍ징계에 관한 사항을 심사하기 위하여 제44조제1항에 따라 윤리특별위원회를 구성한다."⟩

/-- 제46조의2제1항. 설치 선언. -/
def «설치».«윤리심사자문위원회» : Institution .nationalAssembly :=
  ⟨"윤리심사자문위원회", "제46조의2제1항", .required, "다음 각 호의 사무를 수행하기 위하여 국회에 윤리심사자문위원회를 둔다.\n1. 의원의 겸직, 영리업무 종사와 관련된 의장의 자문\n2. 의원 징계에 관한 윤리특별위원회의 자문\n3. 의원의 이해충돌 방지에 관한 사항"⟩

/-- 제46조의3제1항. 설치 선언. -/
def «설치».«인사청문특별위원회» : Institution .nationalAssembly :=
  ⟨"인사청문특별위원회", "제46조의3제1항", .qualified, "국회는 다음 각 호의 임명동의안 또는 의장이 각 교섭단체 대표의원과 협의하여 제출한 선출안 등을 심사하기 위하여 인사청문특별위원회를 둔다. 다만, 「대통령직 인수에 관한 법률」 제5조제2항에 따라 대통령당선인이 국무총리 후보자에 대한 인사청문의 실시를 요청하는 경우에 의장은 각 교섭단체 대표의원과 협의하여 그 인사청문을 실시하기 위한 인사청문특별위원회를 둔다.\n1. 헌법에 따라 그 임명에 국회의 동의가 필요한 대법원장ㆍ헌법재판소장ㆍ국무총리ㆍ감사원장 및 대법관에 대한 임명동의안\n2. 헌법에 따라 국회에서 선출하는 헌법재판소 재판관 및 중앙선거관리위원회 위원에 대한 선출안"⟩

/-- 제57조제1항. 설치 선언. -/
def «설치».«소위원회_제57조제1항» : Institution .nationalAssembly :=
  ⟨"소위원회", "제57조제1항", .optional, "위원회는 소관 사항을 분담ㆍ심사하기 위하여 상설소위원회를 둘 수 있고, 필요한 경우 특정한 안건의 심사를 위하여 소위원회를 둘 수 있다. 이 경우 소위원회에 대하여 국회규칙으로 정하는 바에 따라 필요한 인원 및 예산 등을 지원할 수 있다."⟩

/-- 제57조제2항. 설치 선언. -/
def «설치».«소위원회_제57조제2항» : Institution .nationalAssembly :=
  ⟨"소위원회", "제57조제2항", .optional, "상임위원회는 소관 법률안의 심사를 분담하는 둘 이상의 소위원회를 둘 수 있다."⟩

/-- 제125조제1항. 설치 선언. -/
def «설치».«청원심사소위원회» : Institution .nationalAssembly :=
  ⟨"청원심사소위원회", "제125조제1항", .required, "위원회는 청원 심사를 위하여 청원심사소위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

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
