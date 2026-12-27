import KoreanLaw.Core

/-! 환경정책기본법 -/

namespace KoreanLaw.EnvironmentalPolicy

/-- 제3조제4호. 사람의 활동으로 인한 오염 등이 건강이나 환경에 피해를 주는 상태. -/
abbrev pollution (humanCausedPollution healthHarm environmentHarm : Prop) : Prop :=
  humanCausedPollution ∧ (healthHarm ∨ environmentHarm)

/-- 제5조. 사업자의 자체 예방과 시책 참여ㆍ협력. -/
abbrev businessDuties (prevention participation cooperation : Prop) : Prop :=
  prevention ∧ participation ∧ cooperation

/-- 제6조의2. 환경정책에 관한 다른 법령 등을 제정ㆍ개정할 때의 기준. -/
abbrev legislation (enacting amending fitsPurpose fitsPrinciples : Prop) : Prop :=
  enacting ∨ amending → fitsPurpose ∧ fitsPrinciples

/-- 제7조. 오염ㆍ훼손 원인자의 방지 및 회복ㆍ복원 책임. -/
abbrev polluterDuties (causedPollution causedDamage prevention restoration : Prop) : Prop :=
  causedPollution ∨ causedDamage → prevention ∧ restoration

/-- 제7조의2. 국가ㆍ지자체 이외의 현저한 수익자에게 부과할 수 있는 사업비의 범위. -/
abbrev beneficiaryCharge (nonGovernment substantialBenefit : Prop)
    (benefit cost charge : Nat) : Prop :=
  nonGovernment ∧ substantialBenefit ∧ charge ≤ benefit ∧ charge ≤ cost

/-- 제11조제2항. 매년 국회에 제출하는 보고서의 필수 항목. -/
abbrev report (pollutionAndDamage trends progress otherKeyMatters : Prop) : Prop :=
  pollutionAndDamage ∧ trends ∧ progress ∧ otherKeyMatters

/-- 제11조제3항. 관계 중앙행정기관의 장의 자료 제출 의무. -/
abbrev supplyData (requested specialReason supplied : Prop) : Prop :=
  requested ∧ ¬ specialReason → supplied

/-- 제12조의2제1항. 환경기준과 그 설정 근거를 함께 공표한다. -/
abbrev standardsPublished (standards basis : Prop) : Prop := standards ∧ basis

/-- 제12조의3제1항. 환경기준 평가 주기의 상한. -/
abbrev evaluationInterval (years : Nat) : Prop := years ≤ 5

/-- 제14조제1항. 국가환경종합계획 수립 주기. -/
def planIntervalYears : Nat := 20

/-- 제14조제2항ㆍ제3항. 수립과 경미하지 않은 변경에 필요한 절차. -/
abbrev planProcedure (adoption amendment minor draft publicInput cabinetReview : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → draft ∧ publicInput ∧ cabinetReview

/-- 제16조의2제1항. 5년마다 타당성을 재검토하고 필요한 경우 정비한다. -/
abbrev review (intervalYears : Nat) (reviewed needsRevision revised : Prop) : Prop :=
  intervalYears = 5 ∧ reviewed ∧ (needsRevision → revised)

/-- 제18조의2제1항. 시ㆍ도 계획에 대한 장관의 승인. 경미한 변경은 제외한다. -/
abbrev provincialApproval (adoption amendment minor ministerApproved : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → ministerApproved

/-- 제19조의2제1항. 시ㆍ군ㆍ구 계획에 대한 시ㆍ도지사의 승인. -/
abbrev municipalApproval (adoption amendment minor governorApproved : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → governorApproved

/-- 제27조의2제4항. 국제환경협력센터의 지정 취소 또는 업무정지 사유. -/
abbrev sanctionGrounds (fraud violation lostCriteria comparableByDecree : Prop) : Prop :=
  fraud ∨ violation ∨ lostCriteria ∨ comparableByDecree

/-- 제27조의2제4항. 부정 지정 시 취소는 필수이며 업무정지 기간은 6개월 이내이다. -/
abbrev centerSanction (fraud revoked suspended : Prop) (months : Nat) : Prop :=
  (fraud → revoked) ∧ (suspended → months ≤ 6)

/-- 제30조제3항. 행정처분 사실 공표에서 영업상 비밀에 대한 단서를 반영한다. -/
abbrev disclosure (sanctionForViolation tradeSecret seriousRiskRecognized : Prop) : Prop :=
  sanctionForViolation ∧ ¬ (tradeSecret ∧ seriousRiskRecognized)

/-- 제44조제1항. 환경오염ㆍ훼손으로 피해가 생긴 경우 원인자의 배상 의무. -/
abbrev strictLiability (pollutionLoss damageLoss responsible compensated : Prop) : Prop :=
  (pollutionLoss ∨ damageLoss) ∧ responsible → compensated

/-- 제44조제2항. 피해의 원인자를 특정할 수 없을 때 연대배상 요건. -/
abbrev jointLiability (causes : Nat) (loss unidentified : Prop) : Prop :=
  loss ∧ 2 ≤ causes ∧ unidentified

/-- 제49조제1항. 세출재원 부족 시 장기차입의 한도. -/
abbrev longTermLoan (shortfall : Prop) (approved borrowed : Nat) : Prop :=
  shortfall ∧ borrowed ≤ approved

/-- 제51조. 결산상 잉여금을 이입할 세입 연도. -/
def surplusYear (year : Nat) : Nat := year + 1

/-- 제58조제3항. 중앙환경정책위원회의 분과위원장 수와 총원 상한. -/
abbrev committeeLimits (subchairs members : Nat) : Prop :=
  subchairs ≤ 10 ∧ subchairs ≤ members ∧ members ≤ 200

/-- 제61조. 위탁 업무 종사자의 공무원 의제가 적용되는 형법 조 번호. -/
abbrev deemedOfficial (entrusted : Prop) (article : Nat) : Prop :=
  entrusted ∧ 129 ≤ article ∧ article ≤ 132

end KoreanLaw.EnvironmentalPolicy
