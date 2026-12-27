import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경비교도대 폐지에 따른 보상 등에 관한 법률 -/

namespace KoreanLaw.PrisonGuardCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«경비교도» : LegalTerm .prisonGuardCompensation :=
  ⟨"경비교도", "제2조", "이 법에서 “경비교도”란 종전의 「병역법」(2016년 5월 29일 법률 제14183호로 개정되기 전의 것을 말한다) 제24조에 따라 전환복무된 사람으로서 종전의 「교정시설경비교도대설치법」(2016년 5월 29일 법률 제14170호로 폐지되기 전의 것을 말한다) 제3조에 따라 임용되어 교정시설경비교도대의 대원으로 복무한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 경비교도 부상 퇴직 또는 순직에 따른 급여금. -/
abbrev serviceBenefit (injuredOnDuty retired diedInService militaryEquivalentBenefit : Prop) : Prop
    :=
  ((injuredOnDuty ∧ retired) ∨ diedInService) → militaryEquivalentBenefit

end KoreanLaw.PrisonGuardCompensation
