import KoreanLaw.Core

/-! 정의규정과 기관 설치규정은 다른 조문이 참조하는 선언이다.
용어를 선언하는 것만으로 어떤 대상이 그 정의에 해당한다는 사실을 가정하지 않는다. -/

namespace KoreanLaw

/-- 같은 이름이라도 다른 법의 용어를 잘못 넘길 수 없도록 법령을 타입의 인자로 둔다.
wording에는 단서와 열거된 호·목을 포함한다. -/
structure LegalTerm (law : Code) where
  name : String
  citation : String
  wording : String
  deriving Repr, DecidableEq

/-- 법에서 선언한 개념과 개별 대상에 대한 사실 판단을 구분한다. -/
def LegalTerm.applies {law : Code} {α : Type} (term : LegalTerm law)
    (interpret : LegalTerm law → α → Prop) (subject : α) : Prop :=
  interpret term subject

/-- 설치 문언. 원칙과 재량이 병기되거나 예외가 붙으면 원문 조건을 따로 검토한다.
jurisdiction은 설치청과 심판 관할을 함께 정한 경우이다. -/
inductive Establishment where
  | required | optional | qualified | jurisdiction
  deriving Repr, DecidableEq

/-- 기관의 이름만으로 동일성을 판단하지 않는다. 설치 근거와 설치 문언을 보존한다. -/
structure Institution (law : Code) where
  name : String
  citation : String
  mode : Establishment
  wording : String
  deriving Repr, DecidableEq

end KoreanLaw
