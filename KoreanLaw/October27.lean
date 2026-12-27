import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 10ㆍ27법난 피해자의 명예회복 등에 관한 법률 -/

namespace KoreanLaw.October27

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«10ㆍ27법난» : LegalTerm .october27 :=
  ⟨"10ㆍ27법난", "제2조제1호", "“10ㆍ27법난”이란 1980년 10월 계엄사령부의 합동수사본부 합동수사단이 불교계 정화를 명분으로 대한불교 조계종의 승려 및 불교 관련자를 강제로 연행ㆍ수사하고, 포고령 위반 수배자 및 불순분자를 검거한다는 구실로 군ㆍ경 합동으로 전국의 사찰 및 암자 등을 수색한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .october27 :=
  ⟨"피해자", "제2조제2호", "“피해자”란 10ㆍ27법난으로 인하여 사망한 사람 또는 부상 및 장애를 입은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해종교단체» : LegalTerm .october27 :=
  ⟨"피해종교단체", "제2조제3호", "“피해종교단체”란 10ㆍ27법난으로 인하여 종교적 존엄성과 명예를 훼손당한 대한불교 조계종 및 10ㆍ27법난 당시 피해자가 소속된 사찰을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«10ㆍ27법난피해자명예회복심의위원회» : Institution .october27 :=
  ⟨"10ㆍ27법난피해자명예회복심의위원회", "제3조제1항", .required, "피해자 또는 피해종교단체(이하“피해자등”이라 한다)의 명예회복에 관한 사항을 심의ㆍ의결하기 위하여 문화체육관광부장관 소속으로 10ㆍ27법난피해자명예회복심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 피해자와 불교계의 명예회복을 통한 인권신장과 국민화합. -/
abbrev purpose (restoreHonor advanceRights nationalHarmony : Prop) :=
  restoreHonor ∧ advanceRights ∧ nationalHarmony

/-- 제2조제2호. 사망 또는 법문상 부상 및 장애와 사건 사이의 인과관계. -/
abbrev victim (deathDueToEvent injuryAndDisabilityDueToEvent : Prop) :=
  deathDueToEvent ∨ injuryAndDisabilityDueToEvent

/-- 제2조제3호. 피해종교단체의 범위. -/
abbrev religiousGroup (affectedJogyeOrder victimsTempleAtEvent : Prop) :=
  affectedJogyeOrder ∨ victimsTempleAtEvent

/-- 제3조제3항·제4항. 위원장을 포함한 정원 및 호선. -/
abbrev committee (total : Nat) (chairElectedFromMembers : Prop) :=
  1 ≤ total ∧ total ≤ 11 ∧ chairElectedFromMembers

/-- 제3조의2. 비공무원 위원에 대한 형법상 공무원 의제의 적용 범위. -/
abbrev deemedOfficial (nonPublicMember : Prop) (article : Number) :=
  nonPublicMember ∧ article.sub = 0 ∧
    (article.main = 127 ∨ (129 ≤ article.main ∧ article.main ≤ 132))

/-- 제5조제1항. 이 법 시행 당시의 계속 치료·상시 간병·보조장구 필요에 따른 일시 지급. -/
abbrev medicalSupport (eventInjury ongoingTreatment constantCare assistiveDevice : Prop) :=
  eventInjury ∧ (ongoingTreatment ∨ constantCare ∨ assistiveDevice)

/-- 제6조제1항. 이미 지급한 의료지원금의 환수 사유. -/
abbrev recovery (paid fraudOrOtherImproperMeans erroneousPayment : Prop) :=
  paid ∧ (fraudOrOtherImproperMeans ∨ erroneousPayment)

/-- 제7조. 관계 기관의 협조 의무와 자료 제출·증언에 따른 불이익 금지. -/
abbrev cooperation (requested specialReason complyWithoutDelay : Prop) :=
  requested ∧ ¬ specialReason → complyWithoutDelay
abbrev protection (submitted testified disadvantageForDoingSo : Prop) :=
  submitted ∨ testified → ¬ disadvantageForDoingSo

end KoreanLaw.October27
