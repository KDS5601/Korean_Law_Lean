import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방기본법 -/

namespace KoreanLaw.FireServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소방대상물» : LegalTerm .fireServices :=
  ⟨"소방대상물", "제2조제1호", "“소방대상물”이란 건축물, 차량, 선박(「선박법」 제1조의2제1항에 따른 선박으로서 항구에 매어둔 선박만 해당한다), 선박 건조 구조물, 산림, 그 밖의 인공 구조물 또는 물건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관계지역» : LegalTerm .fireServices :=
  ⟨"관계지역", "제2조제2호", "“관계지역”이란 소방대상물이 있는 장소 및 그 이웃 지역으로서 화재의 예방ㆍ경계ㆍ진압, 구조ㆍ구급 등의 활동에 필요한 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관계인» : LegalTerm .fireServices :=
  ⟨"관계인", "제2조제3호", "“관계인”이란 소방대상물의 소유자ㆍ관리자 또는 점유자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소방본부장» : LegalTerm .fireServices :=
  ⟨"소방본부장", "제2조제4호", "“소방본부장”이란 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)에서 화재의 예방ㆍ경계ㆍ진압ㆍ조사 및 구조ㆍ구급 등의 업무를 담당하는 부서의 장을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소방대» : LegalTerm .fireServices :=
  ⟨"소방대", "제2조제5호", "“소방대”(消防隊)란 화재를 진압하고 화재, 재난ㆍ재해, 그 밖의 위급한 상황에서 구조ㆍ구급 활동 등을 하기 위하여 다음 각 목의 사람으로 구성된 조직체를 말한다.\n가. 「소방공무원법」에 따른 소방공무원\n나. 「의무소방대설치법」 제3조에 따라 임용된 의무소방원(義務消防員)\n다. 「의용소방대 설치 및 운영에 관한 법률」에 따른 의용소방대원(義勇消防隊員)"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소방대장» : LegalTerm .fireServices :=
  ⟨"소방대장", "제2조제6호", "“소방대장”(消防隊長)이란 소방본부장 또는 소방서장 등 화재, 재난ㆍ재해, 그 밖의 위급한 상황이 발생한 현장에서 소방대를 지휘하는 사람을 말한다."⟩

/-- 제3조제4항. 설치 선언. -/
def «설치».«소방본부» : Institution .fireServices :=
  ⟨"소방본부", "제3조제4항", .required, "시ㆍ도에서 소방업무를 수행하기 위하여 시ㆍ도지사 직속으로 소방본부를 둔다"⟩

/-- 제49조의2제3항. 설치 선언. -/
def «설치».«손실보상심의위원회» : Institution .fireServices :=
  ⟨"손실보상심의위원회", "제49조의2제3항", .optional, "소방청장 또는 시ㆍ도지사는 제1항에 따른 손실보상청구사건을 심사ㆍ의결하기 위하여 필요한 경우 손실보상심의위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제3호. 소방대상물의 관계인. -/
abbrev interestedParty (owner manager occupant : Prop) : Prop :=
  owner ∨ manager ∨ occupant

/-- 제6조제1항ㆍ제4항. 소방청의 종합계획과 시ㆍ도 세부계획의 수립 주기. -/
abbrev planning (nationalYears localYears : Nat) : Prop :=
  nationalYears = 5 ∧ localYears = 1

/-- 제7조제1항. 소방의 날. -/
abbrev fireServiceDay (month day : Nat) : Prop := month = 11 ∧ day = 9

/-- 제10조제1항 단서. 수도법에 따라 소화전을 설치하는 일반수도사업자의 의무. -/
abbrev waterSupplier (priorConsultation installed notified maintained : Prop) : Prop :=
  priorConsultation ∧ installed ∧ notified ∧ maintained

/-- 제11조제2항. 소방본부장ㆍ소방서장의 응원 요청 거절 금지. -/
abbrev mutualAid (requested goodCause refused : Prop) : Prop :=
  requested ∧ ¬ goodCause → ¬ refused

/-- 제11조의2제2항. 시ㆍ도지사의 동원 요청 거절 금지. -/
abbrev mobilization (requested goodCause refused : Prop) : Prop :=
  requested ∧ ¬ goodCause → ¬ refused

/-- 제16조제1항. 위급한 상황이 발생하면 신속히 출동시켜 필요한 활동을 하게 한다. -/
abbrev dispatch (fire disaster otherEmergency promptDispatch necessaryAction : Prop) : Prop :=
  fire ∨ disaster ∨ otherEmergency → promptDispatch ∧ necessaryAction

/-- 제16조의2제2항. 소방지원활동은 본래 소방활동에 지장을 주지 않아야 한다. -/
abbrev support (supportActivity interferes : Prop) : Prop :=
  supportActivity → ¬ interferes

/-- 제17조의3. 소방안전교육사의 결격사유. 경과 연수는 금고 이상 실형 집행 종료ㆍ면제 기준. -/
abbrev disqualified (underGuardianship completedOrExemptedSentence : Prop) (elapsedYears : Nat)
    (onProbationForQualifyingSentence qualificationSuspendedOrLost : Prop) : Prop :=
  underGuardianship ∨ (completedOrExemptedSentence ∧ elapsedYears < 2) ∨
    onProbationForQualifyingSentence ∨ qualificationSuspendedOrLost

/-- 제17조의4제2항. 부정행위에 따른 시험 정지ㆍ무효 처분일부터의 응시 제한. -/
abbrev examBar (stopped invalidated : Prop) (elapsedYears : Nat) : Prop :=
  (stopped ∨ invalidated) ∧ elapsedYears < 2

/-- 제19조제1항. 현장 발견 시 지체 없이 통지할 수신처 중 하나. -/
abbrev notification (foundFire foundRescueScene headquarters station authority : Prop) : Prop :=
  foundFire ∨ foundRescueScene → headquarters ∨ station ∨ authority

/-- 제20조제1항. 위급한 상황에서 관계인이 소방대 도착 전 취할 조치. -/
abbrev initialResponse (party emergency beforeArrival rescue extinguish contain : Prop) : Prop :=
  party ∧ emergency ∧ beforeArrival → rescue ∨ extinguish ∨ contain

/-- 제21조제3항. 화재진압ㆍ구조ㆍ구급을 위한 사이렌 출동 시 금지 행위. -/
abbrev rightOfWay (emergencyDispatch siren yielded cutIn blocked otherInterference : Prop) : Prop :=
  emergencyDispatch ∧ siren → yielded ∧ ¬ cutIn ∧ ¬ blocked ∧ ¬ otherInterference

/-- 제21조의2제2항. 소방자동차 전용구역에서의 금지 행위. -/
abbrev zoneViolation (parked blockedAccess otherObstruction : Prop) : Prop :=
  parked ∨ blockedAccess ∨ otherObstruction

/-- 제23조제2항. 경찰공무원이 소방활동구역 출입제한 조치를 할 수 있는 조건. -/
abbrev policeMayRestrict (crewPresent commanderRequested : Prop) : Prop :=
  ¬ crewPresent ∨ commanderRequested

/-- 제24조제3항. 명령에 따라 활동한 사람의 비용 지급 대상과 세 가지 제외 사유. -/
abbrev reimbursable (servedUnderOrder party causedIntentionallyOrNegligently tookGoods : Prop) : Prop :=
  servedUnderOrder ∧ ¬ (party ∨ causedIntentionallyOrNegligently ∨ tookGoods)

/-- 제25조제4항. 견인차량ㆍ인력 등의 지원 요청에 대한 협조 의무. -/
abbrev towing (requested goodCause cooperated : Prop) : Prop :=
  requested ∧ ¬ goodCause → cooperated

/-- 제28조. 정당한 사유 단서는 사용 및 효용 침해에 붙고 정당한 사용 방해에는 붙지 않는다. -/
abbrev equipmentViolation (used impaired goodCause obstructedLawfulUse : Prop) : Prop :=
  ((used ∨ impaired) ∧ ¬ goodCause) ∨ obstructedLawfulUse

/-- 제40조의2제1항. 안전원장이 매년 거칠 교육계획 절차. -/
abbrev annualTraining (surveyed planned approved : Prop) : Prop := surveyed ∧ planned ∧ approved

/-- 제44조의2제1항. 원장 1명이 이사 정원에 포함된다. -/
abbrev officers (presidents directors auditors : Nat) : Prop :=
  presidents = 1 ∧ presidents ≤ directors ∧ directors ≤ 9 ∧ auditors = 1

/-- 제49조의2제2항. 손실보상 청구권을 행사하지 않은 기간의 두 시효 기준. -/
abbrev limitation (yearsSinceKnowledge yearsSinceLoss : Nat) : Prop :=
  3 ≤ yearsSinceKnowledge ∨ 5 ≤ yearsSinceLoss

/-- 제55조. 업무상 위반에 대한 양벌규정 중 법인ㆍ개인에 대한 벌금형과 면책 단서. -/
abbrev employerFine (violationInBusiness dueCare supervision fined : Prop) : Prop :=
  violationInBusiness ∧ ¬ (dueCare ∧ supervision) → fined

/-- 제56조제3항. 소방자동차 전용구역 방해에 대한 과태료 상한(원). -/
abbrev zoneFine (parked blockedAccess otherObstruction : Prop) (won : Nat) : Prop :=
  zoneViolation parked blockedAccess otherObstruction → won ≤ 1000000

/-- 제57조제1항. 제19조제2항의 신고 누락으로 출동하게 한 경우 과태료 상한(원). -/
abbrev falseAlarmFine (omissionCausedDispatch : Prop) (won : Nat) : Prop :=
  omissionCausedDispatch → won ≤ 200000

end KoreanLaw.FireServices
