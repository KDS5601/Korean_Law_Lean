import KoreanLaw.Core

/-! 지방자치법 -/

namespace KoreanLaw.LocalAutonomy

/-- 제2조제1항. 지방자치단체의 종류. -/
inductive Upper where
  | specialCity | integratedSpecialCity | metropolitanCity | selfGoverningCity
  | province | selfGoverningProvince
  deriving Repr, DecidableEq
inductive Lower where
  | city | county | autonomousDistrict
  deriving Repr, DecidableEq

/-- 제3조제2항. 시·군·자치구를 둘 수 있는 관할 구역. -/
def jurisdiction : Lower → Upper → Bool
  | .city, .integratedSpecialCity | .city, .province | .city, .selfGoverningProvince => true
  | .county, .integratedSpecialCity | .county, .metropolitanCity
  | .county, .province | .county, .selfGoverningProvince => true
  | .autonomousDistrict, .specialCity | .autonomousDistrict, .integratedSpecialCity
  | .autonomousDistrict, .metropolitanCity => true
  | _, _ => false

/-- 제3조제3항. 자치구가 아닌 구를 둘 수 있는 시의 인구 요건. -/
abbrev districtPopulation (residents : Nat) : Prop := 500000 ≤ residents

/-- 제5조제3항. 관계 지방의회의 의견 청취. -/
abbrev councilOpinion (reorganization areaChange boundaryOnly nameChange referendum : Prop) : Prop :=
  (reorganization ∨ (areaChange ∧ ¬ boundaryOnly) ∨ nameChange) ∧ ¬ referendum

/-- 제5조제6항·제9항. 신청내용 공고 기간과 결정 통보 후 제소기간. -/
abbrev announcement (days : Nat) : Prop := 20 ≤ days
abbrev filingPeriod (daysAfterNotice : Nat) : Prop := daysAfterNotice ≤ 15

/-- 제10조제1항·제3항 본문. 시와 읍의 기본 설치기준. -/
abbrev ordinaryCity (mostlyUrban : Prop) (population : Nat) : Prop :=
  mostlyUrban ∧ 50000 ≤ population
abbrev ordinaryTown (mostlyUrban : Prop) (population : Nat) : Prop :=
  mostlyUrban ∧ 20000 ≤ population

/-- 제38조. 지방의회의원 선거. -/
abbrev councilElection (byResidents universal equal direct secret : Prop) : Prop :=
  byResidents ∧ universal ∧ equal ∧ direct ∧ secret

/-- 제39조. 지방의회의원 임기. -/
def councilTermYears : Nat := 4

/-- 제53조제1항. 매년 개최하는 정례회 횟수. -/
def annualRegularSessions : Nat := 2

/-- 제54조제1항. 총선거 후 최초 임시회의 소집 기한. -/
abbrev firstSession (daysSinceTermStart : Nat) : Prop := daysSinceTermStart ≤ 25

/-- 제55조. 단체장이 제출할 안건의 사전 공고. -/
abbrev noticeRequired (duringMeeting urgent : Prop) : Prop := ¬ (duringMeeting ∧ urgent)

/-- 제57조제1항·제3항. 지방의회 의장과 부의장 선거 및 임기. -/
abbrev officers (upperTier : Bool) (chairs deputies : Nat) (secretBallot : Prop) : Prop :=
  chairs = 1 ∧ deputies = (if upperTier then 2 else 1) ∧ secretBallot
def presidingTermYears : Nat := 2

/-- 제62조제1항·제2항. 의장·부의장에 대한 불신임 사유와 정족수. -/
abbrev noConfidence (violation nonperformance justified : Prop)
    (proposers : Nat) (v : Vote) : Prop :=
  (violation ∨ (nonperformance ∧ ¬ justified)) ∧ v.valid ∧ proposers ≤ v.total ∧
    v.total ≤ 4 * proposers ∧ majority v.yes v.total

/-- 제72조제1항. 의사정족수. -/
abbrev opening (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ total ≤ 3 * present

/-- 제73조제1항·제2항. 일반 의결정족수와 가부동수 부결. -/
abbrev ordinaryVote (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present
abbrev tied (yes no : Nat) : Prop := yes = no

/-- 제75조제1항. 비공개 회의의 요건. -/
abbrev mayClose (proposers : Nat) (v : Vote) (chairFindsPublicOrderNeed : Prop) : Prop :=
  (v.valid ∧ 3 ≤ proposers ∧ proposers ≤ v.total ∧ twoThirds v.yes v.present) ∨
    chairFindsPublicOrderNeed

/-- 제108조. 지방자치단체장의 임기와 계속 재임 한도. -/
def executiveTermYears : Nat := 4
abbrev consecutiveTerms (termsIncludingCurrent : Nat) : Prop :=
  1 ≤ termsIncludingCurrent ∧ termsIncludingCurrent ≤ 3

/-- 제142조제1항부터 제3항까지. 회계연도 시작 전 예산안 제출·의결 기한과 동의. -/
abbrev budgetLeadTimes (upperTier : Bool) (submissionDays decisionDays : Nat) : Prop :=
  (if upperTier then 50 else 40) ≤ submissionDays ∧
    (if upperTier then 15 else 10) ≤ decisionDays
abbrev budgetChange (increase newExpense executiveConsent : Prop) : Prop :=
  increase ∨ newExpense → executiveConsent

end KoreanLaw.LocalAutonomy
