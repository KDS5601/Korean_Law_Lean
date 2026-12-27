import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가배상법 -/

namespace KoreanLaw.StateCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제1항. 설치 선언. -/
def «설치».«본부심의회» : Institution .stateCompensation :=
  ⟨"본부심의회", "제10조제1항", .qualified, "국가나 지방자치단체에 대한 배상신청사건을 심의하기 위하여 법무부에 본부심의회를 둔다. 다만, 군인이나 군무원이 타인에게 입힌 손해에 대한 배상신청사건을 심의하기 위하여 국방부에 특별심의회를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«특별심의회» : Institution .stateCompensation :=
  ⟨"특별심의회", "제10조제1항", .qualified, "국가나 지방자치단체에 대한 배상신청사건을 심의하기 위하여 법무부에 본부심의회를 둔다. 다만, 군인이나 군무원이 타인에게 입힌 손해에 대한 배상신청사건을 심의하기 위하여 국방부에 특별심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 국가 또는 지방자치단체의 배상책임 본문 중 손해 발생 사유. -/
abbrev liabilityGround (officialDuty intent negligence unlawful causedDamage vehicleLiability : Prop) : Prop :=
  (officialDuty ∧ (intent ∨ negligence) ∧ unlawful ∧ causedDamage) ∨ vehicleLiability

/-- 제2조제2항. 공무원에 대한 구상. -/
abbrev recourse (liabilityUnderMainClause intent grossNegligence : Prop) : Prop :=
  liabilityUnderMainClause ∧ (intent ∨ grossNegligence)

/-- 제4조. 생명·신체 침해에 대한 배상청구권의 양도·압류 금지. -/
abbrev personalInjuryClaim (lifeOrBodyInjury assigned attached : Prop) : Prop :=
  lifeOrBodyInjury → ¬ assigned ∧ ¬ attached

/-- 제5조제1항. 영조물 하자로 인한 배상 사유. -/
abbrev facilityDamage (installationDefect managementDefect resultingDamage : Prop) : Prop :=
  (installationDefect ∨ managementDefect) ∧ resultingDamage

/-- 제7조. 외국인 피해자에 대한 적용 조건. -/
abbrev reciprocity (foreignVictim actApplies mutualGuarantee : Prop) : Prop :=
  foreignVictim ∧ actApplies → mutualGuarantee

/-- 제9조. 배상청구 소송의 선행 배상신청 필요 여부. -/
def priorApplicationRequired : Bool := false

/-- 제13조제1항. 지구심의회의 결정 종류. -/
inductive Decision where
  | award | rejection | dismissal
  deriving Repr, DecidableEq
abbrev decisionPeriod (weeks : Nat) : Prop := weeks ≤ 4

/-- 제13조제6항. 심의와 결정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p6
    (item1 : Prop) -- 배상금의 개산액(槪算額)이 대통령령으로 정하는 금액 이상인 사건
    (item2 : Prop) -- 그 밖에 대통령령으로 본부심의회나 특별심의회에서 심의ㆍ결정하도록 한 사건
    : Prop :=
  item1 ∨ item2

/-- 제13조제7항. 심의와 결정의 수치 요건 ‘4주일 이내’. -/
abbrev bound13p7 (weeks : Nat) : Prop := weeks ≤ 4

/-- 제13조제8항. 심의와 결정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p8
    (item1 : Prop) -- 신청인이 이전에 동일한 신청원인으로 배상신청을 하여 배상금 지급(賠償金 支給) 또는 기각(棄却)의 결정을 받은 경우. 다만, 기각결정을 받은 신청인이 중요한 증거가 새로 발견되었음을 소명(疏明)하는 경우에는 그러하지 아니하다.
    (item2 : Prop) -- 신청인이 이전에 동일한 청구원인으로 이 법에 따른 손해배상의 소송을 제기하여 배상금지급 또는 기각의 확정판결을 받은 경우
    (item3 : Prop) -- 그 밖에 배상신청이 부적법하고 그 잘못된 부분을 보정할 수 없거나 제12조제3항에 따른 보정 요구에 응하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 결정정본의 송달 기간. -/
abbrev service (weeksFromDecision : Nat) : Prop := weeksFromDecision ≤ 1

/-- 제15조의2제1항. 재심신청의 수치 요건 ‘2주일 이내’. -/
abbrev bound15a2p1 (weeks : Nat) : Prop := weeks ≤ 2

/-- 제15조의2제2항. 재심신청의 수치 요건 ‘1주일 이내’. -/
abbrev bound15a2p2 (weeks : Nat) : Prop := weeks ≤ 1

/-- 제15조의2제3항. 재심신청의 수치 요건 ‘4주일 이내’. -/
abbrev bound15a2p3 (weeks : Nat) : Prop := weeks ≤ 4

end KoreanLaw.StateCompensation
