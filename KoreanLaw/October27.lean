import KoreanLaw.Core

/-! 10ㆍ27법난 피해자의 명예회복 등에 관한 법률 -/

namespace KoreanLaw.October27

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
