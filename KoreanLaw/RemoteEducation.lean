import KoreanLaw.Core

/-! 디지털 기반의 원격교육 활성화 기본법 -/

namespace KoreanLaw.RemoteEducation

/-- 제3조제1항. 기본원칙. -/
abbrev remoteClasses (institutionHead educationalNeed mayOfferRemoteClasses : Prop) : Prop :=
  institutionHead ∧ educationalNeed → mayOfferRemoteClasses

/-- 제5조. 다른 법률과의 관계. -/
abbrev legislation (enactRemoteEducationLaw amendRemoteEducationLaw conforms : Prop) : Prop :=
  (enactRemoteEducationLaw ∨ amendRemoteEducationLaw) → conforms

/-- 제6조제1항. 학교등의 원격교육 운영 기준 중 각 호의 결합(어느 하나). -/
abbrev items6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 대학등의 원격교육 운영 기준 중 각 호의 결합(어느 하나). -/
abbrev items12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 원격교육 통계조사 등 중 주기 ‘매년’. -/
def intervalYears18p1 : Nat := 1

/-- 제22조제4항. 원격교육 전문기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev items22p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.RemoteEducation
