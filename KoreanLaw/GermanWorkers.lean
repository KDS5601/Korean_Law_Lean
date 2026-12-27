import KoreanLaw.Core

/-! 파독 광부ㆍ간호사ㆍ간호조무사에 대한 지원 및 기념사업에 관한 법률 -/

namespace KoreanLaw.GermanWorkers

/-- 제2조. 제1호 광부 지원 요건. 독일 진출일 연월일 여덟 자리 기준. -/
abbrev eligibleMiner (miner underListedAgreements paidWorkInGermany : Prop) (entryDate : Nat) : Prop
    :=
  miner ∧ underListedAgreements ∧ paidWorkInGermany ∧ 19631221 ≤ entryDate ∧ entryDate ≤ 19771231

end KoreanLaw.GermanWorkers
