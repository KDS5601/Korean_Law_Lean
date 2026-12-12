import KoreanLaw.Core

/-! 사회보장기본법 -/

namespace KoreanLaw.SocialSecurity

/-- 제5조제1항. 국가와 지방자치단체의 책임 범위. -/
abbrev socialProtection (maintainLivingStandards improveLivingStandards : Prop) : Prop :=
  maintainLivingStandards ∧ improveLivingStandards

/-- 제6조제1항. 가정에 대한 노력. -/
abbrev familySupport (healthyFamilyMaintenance familyFunctionImprovement : Prop) : Prop :=
  healthyFamilyMaintenance ∧ familyFunctionImprovement

/-- 제9조. 법령에 따른 국민의 사회보장수급권. -/
abbrev entitlement (citizen rightToBenefitsUnderLaw : Prop) : Prop :=
  citizen → rightToBenefitsUnderLaw

/-- 제11조제1항. 사회보장급여 신청 원칙. -/
abbrev application (wantsBenefits statutoryException filedWithState filedWithLocalAuthority : Prop) : Prop :=
  wantsBenefits ∧ ¬ statutoryException → filedWithState ∨ filedWithLocalAuthority

/-- 제12조. 사회보장수급권의 보호. -/
abbrev protection (assigned pledged seized : Prop) : Prop := ¬ assigned ∧ ¬ pledged ∧ ¬ seized

/-- 제13조제1항. 사회보장수급권의 제한과 정지. -/
abbrev restriction (restricted suspended statutoryException : Prop) : Prop :=
  restricted ∨ suspended → statutoryException

/-- 제14조제1항. 수급권 포기의 통지. -/
abbrev waiver (authorizedAgency writtenNotice : Prop) : Prop :=
  authorizedAgency ∧ writtenNotice

/-- 제14조제2항. 수급권 포기의 취소 가능성. -/
def waiverRevocable : Bool := true

/-- 제16조제1항. 사회보장 기본계획 수립. -/
abbrev plan (consulted : Prop) (intervalYears : Nat) : Prop := consulted ∧ intervalYears = 5

/-- 제16조제2항. 사회보장 기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems16p2
    (item1 : Prop) -- 국내외 사회보장환경의 변화와 전망
    (item2 : Prop) -- 사회보장의 기본목표 및 중장기 추진방향
    (item3 : Prop) -- 주요 추진과제 및 추진방법
    (item4 : Prop) -- 필요한 재원의 규모와 조달방안
    (item5 : Prop) -- 사회보장 관련 기금 운용방안
    (item6 : Prop) -- 사회보장 전달체계
    (item7 : Prop) -- 그 밖에 사회보장정책의 추진에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제18조제1항. 연간 시행계획. -/
abbrev implementation (basedOnPlan formulatedAnnually implementedAnnually : Prop) : Prop :=
  basedOnPlan ∧ formulatedAnnually ∧ implementedAnnually

/-- 제21조제1항. 위원회의 구성 등의 수치 요건 ‘30명 이내’. -/
abbrev bound21p1 (persons : Nat) : Prop := persons ≤ 30

/-- 제21조제3항. 위원회의 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem21p3
    (item1 : Prop) -- 대통령령으로 정하는 관계 중앙행정기관의 장
    (item2 : Prop) -- 다음 각 목의 사람 중에서 대통령이 위촉하는 사람
    : Prop :=
  item1 ∨ item2

/-- 제21조제4항. 위원회의 구성 등의 임기 연수. -/
def termYears21p4 : Nat := 2

/-- 제30조의3제1항. 중장기 사회보장 재정추계의 주기 중 ‘3년마다’. -/
def intervalYears30a3p1 : Nat := 3

end KoreanLaw.SocialSecurity
