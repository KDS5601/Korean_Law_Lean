import KoreanLaw.Priority

/-! 사적 자치와 관련해 효력을 확인한 법령별 조항과 적용 범위. -/

namespace KoreanLaw.Review

open Consistency

private def atLaw (code : Code) (n : Nat) (p := 0) : Ref := ⟨code, ⟨n, 0⟩, p⟩

/-- 사적 자치에 관한 약정의 효력과 공법상 위임의 문제를 분리한다.
조문 중 검토한 효과만 표시한다. 미분류에서 약정의 허용이나 무효를 추론하지 않는다. -/
inductive Force where
  | unclassified | defaultRule | mandatory | protective
  deriving BEq, Inhabited, Repr

def Force.label : Force → String
  | .unclassified => "미분류"
  | .defaultRule => "임의규정"
  | .mandatory => "강행규정"
  | .protective => "편면적 강행규정"

structure Effect where
  basis : Ref
  force : Force
  scope : String

def reviewed : List Effect := [
  ⟨atLaw .civil 379, .defaultRule, "이자 있는 채권의 법정이율. 다른 법률이나 약정이 없을 때 연 5%를 적용합니다."⟩,
  ⟨atLaw .civil 103, .mandatory, "선량한 풍속이나 사회질서에 위반한 내용은 합의가 있어도 무효입니다."⟩,
  ⟨atLaw .housingLease 10, .protective, "이 법에 위반되고 임차인에게 불리한 약정의 효력을 배제합니다."⟩,
  ⟨atLaw .commercialLease 15, .protective, "적용 범위를 먼저 확인합니다. 위반 약정이 임차인에게 불리한 경우에 한합니다."⟩,
  ⟨atLaw .laborStandards 15 1, .protective, "법정 기준에 못 미치는 부분만 무효입니다. 제2항에 따라 그 부분에는 법정 기준을 적용합니다."⟩
]

def forceAt (r : Ref) : Force :=
  ((reviewed.find? (·.basis == r)).map (·.force)).getD .unclassified

end KoreanLaw.Review
