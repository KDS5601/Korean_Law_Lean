import KoreanLaw.Core

/-! 지방세기본법 -/

namespace KoreanLaw.LocalTaxes

/-- 제4조. 법률에서 정한 범위의 지방자치단체 과세권. -/
abbrev taxingPower (localGovernment statutoryScope power : Prop) :=
  localGovernment ∧ statutoryScope → power

/-- 제7조제1항. 지방세의 구분. -/
inductive Tax where
  | ordinary | earmarked
  deriving Repr, DecidableEq

/-- 제9조제2항. 공동과세 대상 재산세의 특별시분과 구분 비율. -/
def metropolitanPercent : Nat := 50
def districtPercent : Nat := 50

/-- 제17조제1항. 사실상 귀속자에 대한 실질과세. -/
abbrev substance (nominalOnly separateActualRecipient taxActualRecipient : Prop) :=
  nominalOnly ∧ separateActualRecipient → taxActualRecipient

/-- 제18조. 납세자와 세무공무원의 신의성실. -/
abbrev goodFaith (taxpayer officer : Prop) := taxpayer ∧ officer

/-- 제19조제1항. 장부와 관계 증거자료에 의한 근거과세. -/
abbrev evidence (keepsRequiredBooks usesBooks usesRelatedEvidence : Prop) :=
  keepsRequiredBooks → usesBooks ∧ usesRelatedEvidence

/-- 제20조제1항. 과세 형평과 조항의 목적에 비추어 부당한 재산권 침해 방지. -/
abbrev interpretation (equity purpose unjustInfringement : Prop) :=
  equity ∧ purpose ∧ ¬ unjustInfringement

/-- 제23조. 관련 법률과 조례에 특별규정이 없는 경우의 기간 계산. -/
abbrev periods (specialLaw specialOrdinance useCivilCode : Prop) :=
  ¬ (specialLaw ∨ specialOrdinance) → useCivilCode

/-- 제24조제1항. 열거한 기한의 특례. -/
abbrev deadline (listedDay followingDay : Prop) := listedDay → followingDay

/-- 제33조제1항. 공시송달 의제에 필요한 공고 경과 일수. -/
def publicNoticeDays : Nat := 14

/-- 제39조제1항. 가산세를 제외한 지방세액 기준 소멸시효 연수. -/
def limitationYears (taxExcludingPenaltiesWon : Nat) : Nat :=
  if 50000000 ≤ taxExcludingPenaltiesWon then 10 else 5

/-- 제42조. 상속받은 재산으로 보는 보험금 산식. 지방세 체납 일수를 사용한다. -/
abbrev inheritedInsurance (insurance delinquentDays periodDays : Nat) (amount : Rat) :=
  0 < periodDays ∧ amount * periodDays = (insurance : Rat) * delinquentDays

/-- 제55조제1항제4호. 매월 산식의 기초 금액에 이자상당액을 포함하고 가산세는 제외한다. -/
abbrev monthlyAmount (unpaid interest rateNum rateDen : Nat) (amount : Rat) :=
  0 < rateDen ∧ amount * rateDen = ((unpaid + interest : Nat) : Rat) * rateNum

/-- 제56조제1항제3호. 특별징수의무자의 월별 산식. 가산세 제외 금액을 입력한다. -/
abbrev specialCollection (unpaid rateNum rateDen : Nat) (amount : Rat) :=
  0 < rateDen ∧ amount * rateDen = (unpaid : Rat) * rateNum

end KoreanLaw.LocalTaxes
