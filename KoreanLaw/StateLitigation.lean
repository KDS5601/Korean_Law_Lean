import KoreanLaw.Core

/-! 국가를 당사자로 하는 소송에 관한 법률 -/

namespace KoreanLaw.StateLitigation

/-- 제2조. 국가가 당사자이거나 참가인인 경우의 대표. -/
abbrev representation (party intervenor justiceMinisterRepresents : Prop) : Prop :=
  party ∨ intervenor → justiceMinisterRepresents

/-- 제3조제1항. 법무부장관이 국가소송 수행자로 지정할 수 있는 사람. -/
abbrev eligible (ministryStaff prosecutor publicAdvocate : Prop) : Prop :=
  ministryStaff ∨ prosecutor ∨ publicAdvocate

/-- 제3조제2항. 해당 행정청 직원을 지정할 수 있는 경우. -/
abbrev agencyStaff (competence supervision necessary headHeard : Prop) : Prop :=
  (competence ∨ supervision) ∧ necessary ∧ headHeard

/-- 제3조제3항. 제2항에 따라 지정된 소송 수행자의 지휘 관계. -/
abbrev direction (designated followsMinister : Prop) : Prop :=
  designated → followsMinister

/-- 제4조. 법무부장관의 법률적 의견 제출 요건. -/
abbrev opinion (stateSuit administrativeSuit importantNationalInterest importantPublicWelfare
    courtPermission : Prop) : Prop :=
  (stateSuit ∨ administrativeSuit) ∧ (importantNationalInterest ∨ importantPublicWelfare) ∧ courtPermission

end KoreanLaw.StateLitigation
