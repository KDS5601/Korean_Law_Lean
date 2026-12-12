import KoreanLaw.Core

/-! 1980년해직공무원의보상등에관한특별조치법 -/

namespace KoreanLaw.Dismissal1980

/-- 제1조. 정화계획에 따른 해직공무원 보상과 특별채용. -/
abbrev purpose (compensation specialRecruitment : Prop) := compensation ∧ specialRecruitment

/-- 제2조제1항. 해직일은 유효한 날짜를 YYYYMMDD 형식으로 나타낸 값이다. -/
abbrev covered (dismissedUnderPlan : Prop) (date : Nat) (procedureByDecree : Prop) :=
  dismissedUnderPlan ∧ ((19800701 ≤ date ∧ date ≤ 19800930) ∨
    ((date < 19800701 ∨ 19800930 < date) ∧ procedureByDecree))

/-- 제2조제2항. 직급·보수, 당연퇴직·파면, 직무상 비위 관련 선고, 면직 취소에 의한 제외. -/
abbrev excluded (ministerOrEquivalentPay automaticRetirementOrRemoval
    listedMisconductSentence dismissalRevoked : Prop) :=
  ministerOrEquivalentPay ∨ automaticRetirementOrRemoval ∨ listedMisconductSentence ∨ dismissalRevoked

/-- 제2조제4항. 보상액 산정에 사용하는 기준. -/
structure PayBasis where
  gradeAtDismissal : Nat
  stepAtDismissal : Nat
  monthlyPay1988 : Nat

/-- 제3조. 공고일부터 2개월 이내에 퇴직 당시 소속기관에 신청. -/
abbrev application (months : Nat) (formerAgency prescribedProcedure : Prop) :=
  months ≤ 2 ∧ formerAgency ∧ prescribedProcedure

/-- 제4조. 6급 이하를 급수 숫자 6 이상으로 표기한다. -/
abbrev recruitment (grade : Nat) (wishesToReturn : Prop) := 6 ≤ grade ∧ wishesToReturn

/-- 제5조. 산하기관 해직 직원에 대한 행정지도. -/
abbrev guidance (agencyEmployee dismissedUnderPlan dutyToGuide : Prop) :=
  agencyEmployee ∧ dismissedUnderPlan → dutyToGuide

/-- 제6조. 시행에 필요한 사항의 대통령령 위임. -/
abbrev implementation (necessary prescribedByDecree : Prop) := necessary → prescribedByDecree

end KoreanLaw.Dismissal1980
