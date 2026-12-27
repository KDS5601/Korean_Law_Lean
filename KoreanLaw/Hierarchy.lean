import KoreanLaw.Core

/-! 헌법 제75조·제95조에 따른 법령 형식과 상위법 위반의 검토 방향.
같은 단계에서는 해당 사안에 적용할 특칙의 근거가 있는지 따로 확인한다. -/

namespace KoreanLaw

inductive Instrument where
  | constitution | statute | presidentialDecree | primeMinisterRule | ministerialRule
  deriving Repr, BEq, DecidableEq, Inhabited

def Instrument.label : Instrument → String
  | .constitution => "헌법"
  | .statute => "법률"
  | .presidentialDecree => "대통령령"
  | .primeMinisterRule => "총리령"
  | .ministerialRule => "부령"

/-- 총리령과 부령 사이에는 우선순위를 부여하지 않는다. -/
def Instrument.rank : Instrument → Nat
  | .constitution => 3
  | .statute => 2
  | .presidentialDecree => 1
  | .primeMinisterRule | .ministerialRule => 0

/-- 효력의 상하관계와 같은 단계의 적용 순서를 구분한다. -/
inductive Resolution where
  | reviewFirst | reviewSecond
  | preferFirst | preferSecond
  | unresolved
  deriving Repr, BEq, Inhabited

/-- 동일 사안에서 양립할 수 없는 두 규정의 처리.
특칙의 적용 범위가 확인된 쪽만 우선한다. 양쪽 근거가 겹치면 결론을 보류한다. -/
def resolve (first second : Instrument) (firstSpecial secondSpecial : Bool) : Resolution :=
  if first.rank < second.rank then .reviewFirst
  else if second.rank < first.rank then .reviewSecond
  else if firstSpecial && !secondSpecial then .preferFirst
  else if secondSpecial && !firstSpecial then .preferSecond
  else .unresolved

theorem reviewFirst_iff (a b : Instrument) (x y : Bool) :
    resolve a b x y = .reviewFirst ↔ a.rank < b.rank := by
  by_cases h : a.rank < b.rank
  · simp [resolve, h]
  by_cases g : b.rank < a.rank <;> cases x <;> cases y <;> simp [resolve, h, g]

theorem lowerOnly (a b : Instrument) (h : a.rank < b.rank) (x y : Bool) :
    resolve a b x y = .reviewFirst ∧ resolve b a y x = .reviewSecond := by
  simp [resolve, h, Nat.not_lt_of_ge (Nat.le_of_lt h)]

/-- 명령을 수록할 때 확인된 법령 형식과 소관 법률을 함께 등록한다.
제명에 '특별법' 또는 '시행법'이 있는지는 형식이나 우선순위의 근거가 아니다. -/
def regulations : List (Code × Instrument × Code) := []

def Code.regulation? (c : Code) : Option (Instrument × Code) :=
  (regulations.find? (·.1 == c)).map Prod.snd

def Code.instrument (c : Code) : Instrument :=
  if c == .constitution then .constitution
  else (c.regulation?.map Prod.fst).getD .statute

/-- 모법 연결은 탐색용이다. 개별 조문의 위임을 의미하지 않는다. -/
def Code.governingAct? (c : Code) : Option Code :=
  c.regulation?.map Prod.snd

def Code.subordinateTo (a b : Code) : Bool :=
  a.instrument.rank < b.instrument.rank

theorem Code.subordinateTo_asymm (a b : Code) (h : a.subordinateTo b = true) :
    b.subordinateTo a = false := by
  simp only [subordinateTo, decide_eq_true_eq, decide_eq_false_iff_not] at *
  exact Nat.not_lt_of_ge (Nat.le_of_lt h)

end KoreanLaw
