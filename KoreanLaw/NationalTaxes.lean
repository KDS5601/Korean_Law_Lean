import KoreanLaw.Core

/-! 국세기본법 -/

namespace KoreanLaw.NationalTaxes

/-- 제4조. 기간 계산의 원칙. -/
abbrev periods (specialRule useCivilCode : Prop) := ¬ specialRule → useCivilCode

/-- 제5조제1항. 열거한 기한의 특례. -/
abbrev deadline (listedDay followingDay : Prop) := listedDay → followingDay

/-- 제11조제1항. 공시송달 의제에 필요한 공고 경과 일수. -/
def publicNoticeDays : Nat := 14

/-- 제12조제1항 본문. 송달의 도달주의. -/
abbrev service (ordinary reached takesEffect : Prop) := ordinary ∧ reached → takesEffect

/-- 제14조제1항. 명의와 사실상 귀속자가 다른 경우. -/
abbrev substance (nominalOnly actualRecipientSeparate taxActualRecipient : Prop) :=
  nominalOnly ∧ actualRecipientSeparate → taxActualRecipient

/-- 제15조. 납세자와 세무공무원의 신의성실. -/
abbrev goodFaith (taxpayer officer : Prop) := taxpayer ∧ officer

/-- 제16조제1항. 장부와 관계 증거자료에 의한 조사와 결정. -/
abbrev evidence (keepsRequiredBooks usesBooks usesRelatedEvidence : Prop) :=
  keepsRequiredBooks → usesBooks ∧ usesRelatedEvidence

/-- 제18조제1항. 과세 형평·합목적성과 부당한 재산권 침해 방지. -/
abbrev interpretation (equity purpose unjustInfringement : Prop) :=
  equity ∧ purpose ∧ ¬ unjustInfringement

/-- 제23조. 합병으로 소멸된 법인의 납세의무 승계 주체. -/
abbrev succession (survivingCorporation newlyFormedCorporation : Prop) :=
  survivingCorporation ∨ newlyFormedCorporation

/-- 제24조. 상속받은 재산으로 보는 보험금 산식. 양의 기간을 전제로 나눗셈 전 등식으로 표시한다. -/
abbrev inheritedInsurance (insurance delinquentDays periodDays : Nat) (amount : Rat) :=
  0 < periodDays ∧ amount * periodDays = (insurance : Rat) * delinquentDays

/-- 제27조제1항. 국세징수권을 행사할 수 있는 때부터의 소멸시효 연수. -/
def limitationYears (taxWon : Nat) : Nat := if 500000000 ≤ taxWon then 10 else 5

/-- 제40조제2항. 법인의 제2차 납세의무 한도액. 자산·부채와 출자 비율에 관한 산식. -/
abbrev limit (assets debts share total : Int) (amount : Rat) :=
  0 < total ∧ amount * total = ((assets - debts : Int) : Rat) * share

end KoreanLaw.NationalTaxes
