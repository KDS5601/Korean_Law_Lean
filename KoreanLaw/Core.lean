/-! 여러 법령에서 공통으로 쓰는 조문 식별자와 정족수 계산. -/

namespace KoreanLaw

inductive Code where
  | constitution | civil | criminal | commercial
  | civilProcedure | criminalProcedure | administrative
  deriving Repr, DecidableEq, BEq, Inhabited

def Code.all : List Code :=
  [.constitution, .civil, .criminal, .commercial, .civilProcedure, .criminalProcedure, .administrative]

def Code.title : Code → String
  | .constitution => "대한민국헌법"
  | .civil => "민법"
  | .criminal => "형법"
  | .commercial => "상법"
  | .civilProcedure => "민사소송법"
  | .criminalProcedure => "형사소송법"
  | .administrative => "행정기본법"

/-- 같은 본조 아래의 가지번호를 구분한다. 제275조의2는 ⟨275, 2⟩이다. -/
structure Number where
  main : Nat
  sub : Nat := 0
  deriving Repr, DecidableEq, BEq, Inhabited

def Number.label (n : Number) : String :=
  if n.sub == 0 then s!"제{n.main}조" else s!"제{n.main}조의{n.sub}"

def Number.lt (a b : Number) : Bool :=
  a.main < b.main || (a.main == b.main && a.sub < b.sub)

/-- 정족수 계산에 넣는 재적 수, 출석 수, 찬성 수. 상법에서는 산입 제외분을 먼저 뺀다. -/
structure Vote where
  total : Nat
  present : Nat
  yes : Nat
  deriving Repr

abbrev Vote.valid (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.present ∧ v.present ≤ v.total

/-- 과반수는 정확히 절반인 경우를 포함하지 않는다. -/
abbrev majority (votes base : Nat) : Prop := base < 2 * votes

/-- '3분의 2 이상'은 등호를 포함한다. 나눗셈의 내림을 피한다. -/
abbrev twoThirds (votes base : Nat) : Prop := 2 * base ≤ 3 * votes

/-- 일 단위 기간의 초일 산입과 말일 연장. 달력 및 공휴일 데이터는 호출자가 제공한다. -/
structure DayRule where
  includeFirst : Bool
  extendClosed : Bool
  deriving DecidableEq, Repr

/-- 시작일을 0으로 센 만료일. 양의 기간에 대해 원래 말일부터 연속된 휴일 수를 입력한다. -/
def DayRule.lastOffset (rule : DayRule) (days consecutiveClosed : Nat) : Nat :=
  (if rule.includeFirst then days - 1 else days) +
    (if rule.extendClosed then consecutiveClosed else 0)

/-- 행위 후에 생긴 법령 변경의 효과를 이전 법과 비교한 결과. -/
inductive Change where
  | unchanged | heavier | lighter | abolished
  deriving Repr, DecidableEq

inductive ApplicableLaw where
  | atAct | later | special
  deriving Repr, DecidableEq

end KoreanLaw
