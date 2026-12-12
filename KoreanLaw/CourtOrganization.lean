import KoreanLaw.Core

/-! 법원조직법 -/

namespace KoreanLaw.CourtOrganization

/-- 제2조제1항. 헌법상 예외를 제외한 법률상 쟁송의 심판. -/
abbrev jurisdiction (dispute constitutionalException courtAdjudicates : Prop) :=
  dispute ∧ ¬ constitutionalException → courtAdjudicates

/-- 제3조제1항. 법원의 일곱 종류. -/
inductive Court where
  | supreme | high | patent | district | family | administrative | bankruptcy
  deriving Repr, DecidableEq

/-- 제4조제2항. 대법원장 포함 대법관 수. -/
def justicesIncludingChief : Nat := 14

/-- 제7조제1항 본문. 대법원 합의체의 구성 인원 기준. -/
abbrev fullBench (participating total : Nat) :=
  0 < total ∧ participating ≤ total ∧ twoThirds participating total

/-- 제8조. 해당 사건에서 상급심 판단의 기속력. -/
abbrev binding (higherCourtRuling sameCase bindsLowerCourt : Prop) :=
  higherCourtRuling ∧ sameCase → bindsLowerCourt

/-- 제11조. 최고법원. -/
def highestCourt : Court := .supreme

/-- 제12조. 대법원 소재지. -/
def seat : String := "서울특별시"

/-- 제16조제2항. 대법관회의 개의 및 의결의 인원 요건. -/
abbrev resolution (v : Vote) := v.valid ∧ twoThirds v.present v.total ∧ majority v.yes v.present

/-- 제41조제1항·제2항. 대법원장과 대법관의 임명 절차. -/
abbrev chiefAppointment (assemblyConsent presidentAppoints : Prop) :=
  assemblyConsent ∧ presidentAppoints
abbrev justiceAppointment (chiefRecommends assemblyConsent presidentAppoints : Prop) :=
  chiefRecommends ∧ assemblyConsent ∧ presidentAppoints

/-- 제45조제1항·제2항. 대법원장의 중임 금지와 대법관의 연임 가능. -/
abbrev chiefTerm (years : Nat) (secondTerm : Prop) := years = 6 ∧ ¬ secondTerm
abbrev justiceTerm (years : Nat) (mayRenew : Prop) := years = 6 ∧ mayRenew

/-- 제57조제1항. 심리 비공개 결정의 사유. -/
abbrev closedHearingGround (riskSecurity riskOrder riskMorals : Prop) :=
  riskSecurity ∨ riskOrder ∨ riskMorals

end KoreanLaw.CourtOrganization
