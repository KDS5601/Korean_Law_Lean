import KoreanLaw.Core

/-! 재외공관 수입금 등 직접사용에 관한 법률 -/

namespace KoreanLaw.MissionRevenue

/-- 제3조. 재외공관 직접 사용 수입금과 관서 운영경비 잔액의 공제ㆍ납입. -/
abbrev remittance (transferToMission depositedToTreasury : Prop) (direct remaining deducted : Nat) :
    Prop :=
  transferToMission → deducted = direct + remaining ∧ depositedToTreasury

end KoreanLaw.MissionRevenue
