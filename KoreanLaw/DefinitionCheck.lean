import KoreanLaw.Consistency
import Lean.Elab.Tactic.Omega

/-! 개별 정의는 실제로 컴파일된 명제에서 검사한다. 각 정의의 인자는 독립적이다.
서로 다른 정의의 지역 변수 이름이나 자연수 값만으로는 두 조문을 연결하지 않는다. -/

namespace KoreanLaw.Consistency

open Lean Meta

structure DefinitionReport where
  examined : Nat
  findings : Array Finding

namespace DefinitionCheck

private partial def conjuncts (h : Expr) : MetaM (Array Expr) := do
  let t ← inferType h
  if t.isAppOfArity ``And 2 then
    return (← conjuncts (← mkAppM ``And.left #[h])) ++ (← conjuncts (← mkAppM ``And.right #[h]))
  return #[h]

private def refutation? (h : Expr) : MetaM (Option Expr) := do
  let facts ← conjuncts h
  let types ← facts.mapM inferType
  for fact in facts, t in types do
    if t.isConstOf ``False then return some fact
    if t.isAppOfArity ``Not 1 then
      if let some i := types.idxOf? t.appArg! then return some (mkApp fact facts[i]!)
  -- 산술식이 없는 선언에서 불필요한 탐색을 하지 않는다.
  unless types.any (fun t => (t.find? fun e =>
      e.isConstOf ``Nat || e.isConstOf ``Int).isSome) do return none
  let goal ← mkFreshExprMVar (mkConst ``False)
  try
    Elab.Tactic.Omega.omega facts.toList goal.mvarId! {splitDisjunctions := false}
  catch _ =>
    return none
  return some (← instantiateMVars goal)

/-- 현재 가정 하나에서 False의 증명을 구성하고 커널로 확인한다.
증명 탐색 실패는 참 또는 모순 없음의 증거로 쓰지 않는다. -/
def impossible (p : Expr) : MetaM Bool := withNewMCtxDepth do
  withLocalDeclD `assumption p fun h => do
    let some proof ← refutation? h | return false
    if proof.hasMVar || proof.hasSorry then return false
    let .ok ty := Kernel.check (← getEnv) (← getLCtx) proof | return false
    return ← isDefEq ty (mkConst ``False)

def reason? (p : Expr) : MetaM (Option String) := do
  if p.isArrow then
    let condition := p.bindingDomain!
    unless ← isProp condition do return none
    if ← impossible condition then return some "전제 자체에서 False가 도출됩니다."
    if ← impossible (mkApp2 (mkConst ``And) condition p.bindingBody!) then
      return some "전제와 결론을 함께 가정하면 False가 도출됩니다."
  else if ← impossible p then
    return some "이 명제를 만족하는 입력이 없습니다."
  return none

/-- 조 번호와 가지번호를 문서 주석에서 읽는다. 주석의 나머지 부분은 판정에 쓰지 않는다. -/
def location? (doc : String) : Option (Nat × Nat × Nat) := do
  let text := doc.trimAscii.toString
  if text.startsWith "본문." then return (0, 0, 0)
  guard (text.startsWith "제")
  let main := (text.drop 1).takeWhile Char.isDigit
  let n ← main.toNat?
  let tail := (text.drop (main.toString.length+1)).toString
  guard (tail.startsWith "조")
  let rest := (tail.drop 1).toString
  let sub := if rest.startsWith "의" then (rest.drop 1).takeWhile Char.isDigit |>.toString else ""
  let after := if sub.isEmpty then rest else (rest.drop (sub.length+1)).toString
  let paragraph := (after.drop 1).takeWhile Char.isDigit
  let hasParagraph := after.startsWith "제" && (after.drop (1 + paragraph.toString.length)).startsWith "항"
  return (n, sub.toNat?.getD 0, if hasParagraph then paragraph.toNat?.getD 0 else 0)

end DefinitionCheck

/-- 법령 모듈의 조문 주석이 있는 Prop 정의를 빌드 때 검사한다. -/
elab "checkLawDefinitions%" : term => do
  let env ← getEnv
  let mut count := 0
  let mut found := #[]
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless mod.getPrefix == `KoreanLaw do continue
    let code := Name.str ``Code mod.getString!.decapitalize
    unless env.contains code do continue
    for ci in data.constants do
      let .defnInfo d := ci | continue
      unless d.safety == .safe && d.levelParams.isEmpty do continue
      let some doc ← findSimpleDocString? env d.name false | continue
      let some (n, sub, para) := DefinitionCheck.location? doc | continue
      let result ← lambdaTelescope d.value fun _ body => do
        unless ← isProp body do return none
        return some (← DefinitionCheck.reason? body)
      let some reason := result | continue
      count := count + 1
      let some why := reason | continue
      let number := mkApp2 (mkConst ``KoreanLaw.Number.mk) (toExpr n) (toExpr sub)
      let loc := mkApp3 (mkConst ``Ref.mk) (mkConst code) number (toExpr para)
      let msg := toExpr s!"{d.name} · {why}"
      let empty := mkApp (mkConst ``Option.none [.zero]) (mkConst ``Ref)
      found := found.push (mkApp4 (mkConst ``Finding.mk) (mkConst ``Kind.definition) loc empty msg)
  return mkApp2 (mkConst ``DefinitionReport.mk) (toExpr count) (← mkArrayLit (mkConst ``Finding) found.toList)

end KoreanLaw.Consistency
