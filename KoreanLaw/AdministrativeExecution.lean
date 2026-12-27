import KoreanLaw.Core

/-! 행정대집행법 -/

namespace KoreanLaw.AdministrativeExecution

/-- 제1조. 다른 법률에 따로 정한 경우를 제외한 행정의무 이행 확보. -/
abbrev scope (administrativeDuty specialLaw : Prop) : Prop :=
  administrativeDuty ∧ ¬specialLaw

/-- 제2조. 법률 또는 이에 근거한 명령에 따른 대체적 작위의무의 대집행 요건. -/
abbrev grounds (statute lawfulOrder substitutable unfulfilled noOtherPracticalMeans gravePublicHarm : Prop) : Prop :=
  (statute ∨ lawfulOrder) ∧ substitutable ∧ unfulfilled ∧ noOtherPracticalMeans ∧ gravePublicHarm

/-- 제3조제2항. 계고 후 기한을 넘긴 경우 영장에 담아 통지할 사항. -/
abbrev warrant (warned overdue timeNotified officerNamed costEstimated : Prop) : Prop :=
  warned ∧ overdue → timeNotified ∧ officerNamed ∧ costEstimated

/-- 제3조제3항. 계고와 영장 통지 절차를 생략할 수 있는 경우. -/
abbrev urgent (emergency imminentDanger immediateAction noTime : Prop) : Prop :=
  (emergency ∨ imminentDanger) ∧ immediateAction ∧ noTime

/-- 제4조제1항. 일출 전ㆍ일몰 후 대집행 금지와 예외. -/
abbrev nightBan (beforeSunrise afterSunset consent startedBeforeSunset daylightImpossible
    emergency imminentDanger : Prop) : Prop :=
  (beforeSunrise ∨ afterSunset) ∧
    ¬(consent ∨ startedBeforeSunset ∨ daylightImpossible ∨ emergency ∨ imminentDanger)

/-- 제5조. 실제 비용과 납기일을 정한 문서에 의한 납부명령. -/
abbrev paymentOrder (actual charged : Nat) (deadlineSet written : Prop) : Prop :=
  charged = actual ∧ deadlineSet ∧ written

end KoreanLaw.AdministrativeExecution
