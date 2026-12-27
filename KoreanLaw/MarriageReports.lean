import KoreanLaw.Core

/-! 혼인신고특례법 -/

namespace KoreanLaw.MarriageReports

/-- 제2조. 제1조 사유로 사망한 경우 생존 당사자의 단독 신고 허용 요건. -/
abbrev soleReport (qualifyingDeath survivor familyCourtConfirmation : Prop) : Prop :=
  qualifyingDeath ∧ survivor ∧ familyCourtConfirmation

/-- 제4조. 제2조에 따라 신고한 때의 혼인신고 시점 의제. 동일 시간축의 시점을 입력한다. -/
abbrev effectiveTime (reportedUnderTwo : Prop) (death effective : Nat) : Prop :=
  reportedUnderTwo → effective = death

end KoreanLaw.MarriageReports
