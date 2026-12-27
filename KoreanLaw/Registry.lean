import KoreanLaw.Statutes
import Lean.Meta.Closure
import Lean.Elab.Term
import Std.Data.HashMap.Basic

/-! 각 법령 모듈에서 컴파일한 용어·기관 선언을 조문 번역과 열람에 같이 사용한다. -/

namespace KoreanLaw

structure Registered where
  law : Code
  name : String
  citation : String
  wording : String
  installation : Option Establishment
  deriving Repr, Inhabited

def LegalTerm.register {law : Code} (t : LegalTerm law) : Registered :=
  ⟨law, t.name, t.citation, t.wording, none⟩

def Institution.register {law : Code} (t : Institution law) : Registered :=
  ⟨law, t.name, t.citation, t.wording, some t.mode⟩

open Lean Meta in
elab "collectDeclarations%" : term => do
  let env ← getEnv
  let ty := mkConst ``Registered
  let mut groups := #[]
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless mod.getPrefix == `KoreanLaw do continue
    let code := Name.str ``Code mod.getString!.decapitalize
    unless env.contains code do continue
    let mut entries := #[]
    for ci in data.constants do
      let .defnInfo d := ci | continue
      let register ← if d.type.isAppOfArity ``LegalTerm 1 then pure ``LegalTerm.register
        else if d.type.isAppOfArity ``Institution 1 then pure ``Institution.register
        else continue
      unless d.type.appArg!.isConstOf code do throwError "법령 불일치: {d.name}"
      entries := entries.push (mkApp2 (mkConst register) (mkConst code) (mkConst d.name))
    if !entries.isEmpty then groups := groups.push (← mkArrayLit ty entries.toList)
  -- mkArrayLit은 List.cons를 중첩한다. 법령 수만큼 식의 깊이가 늘지 않게
  -- 64개 법령씩 별도 정의로 컴파일하고 원래 순서대로 한 번만 펼친다.
  let groupTy ← mkAppM ``Array #[ty]
  let batchTy ← mkAppM ``Array #[groupTy]
  let mut batches := #[]
  for start in [0:groups.size:64] do
    let batch ← mkArrayLit groupTy (groups.extract start (start + 64)).toList
    batches := batches.push (← mkAuxDefinition (← Elab.Term.mkAuxName `batch) batchTy batch)
  mkAppM ``Array.flatten #[← mkArrayLit batchTy batches.toList]

set_option maxRecDepth 24000 in
set_option maxHeartbeats 4000000 in
private def groups : Array (Array Registered) := collectDeclarations%

private def makeRegistry (key : Registered → String) :
    Std.HashMap (String × String) (Array Registered) := Id.run do
  let mut out := {}
  for group in groups do
    for d in group do
      let k := (d.law.title, key d)
      out := out.insert k ((out.getD k #[]).push d)
  return out

private def registry := makeRegistry (·.citation)

private def byClause := makeRegistry fun d =>
  if d.citation.contains "호" then
    String.intercalate "제" (d.citation.splitOn "제").dropLast
  else d.citation

/-- 선언을 만든 수록 시행본 안에서만 검색한다. -/
def Edition.declarationsAt (e : Edition) (citation : String) : Array Registered :=
  if e.seq == (edition e.code).seq then registry.getD (e.code.title, citation) #[] else #[]

/-- 한 본문 또는 항이 선언하는 용어와 기관. 소속 호·목도 포함한다. -/
def Edition.declarationsFor (e : Edition) (citation : String) : Array Registered :=
  if e.seq != (edition e.code).seq then #[] else
    byClause.getD (e.code.title, citation) #[]

end KoreanLaw
