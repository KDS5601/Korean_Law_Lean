import KoreanLaw.Statutes
import Lean.Elab.Term

/-! 한 본문이나 항의 문장을 실제로 컴파일한 정의의 최상위 논리곱에 연결한다.
어떤 문장이 어느 명제에 해당하는지는 번역자가 원문과 대조해 지정한다. -/

namespace KoreanLaw

structure MappedSentence where
  text : String
  propositions : Array String
  deriving Repr, Inhabited

structure SentenceMap where
  law : Code
  seq : Nat
  citation : String
  definition : String
  sentences : Array MappedSentence
  deriving Repr, Inhabited

namespace SentenceMap
open Lean Meta Elab

/-- 함의의 전제나 결론 안에 있는 논리곱은 나누지 않는다. -/
private partial def parts (e : Expr) : Array Expr :=
  if e.isAppOfArity ``And 2 then parts e.appFn!.appArg! ++ parts e.appArg! else #[e]

syntax sentenceEntry := str " => " num
syntax "sentences% " ident num " [" sentenceEntry,+ "]" : term

elab_rules : term
  | `(sentences% $id:ident $seq:num [$rows:sentenceEntry,*]) => do
    let name ← realizeGlobalConstNoOverloadWithInfo id
    let .defnInfo d ← getConstInfo name | throwErrorAt id "개별 정의가 필요합니다."
    let code := Name.str ``Code name.getPrefix.getString!.decapitalize
    let env ← getEnv
    unless name.getPrefix.getPrefix == `KoreanLaw && env.contains code do
      throwErrorAt id "법령별 모듈의 정의가 필요합니다."
    let some doc ← findSimpleDocString? env name false | throwErrorAt id "근거 조항이 없습니다."
    let citation := (doc.trimAscii.toString.splitOn ".").headD ""
    let ps ← lambdaTelescope d.value fun _ body => do
      unless ← isProp body do throwErrorAt id "명제를 반환하는 정의가 필요합니다."
      (parts body).mapM fun p => do return (← ppExpr p).pretty 200
    let mut sentences := #[]
    let mut i := 0
    for row in rows.getElems do
      let `(sentenceEntry| $s:str => $k:num) := row | throwUnsupportedSyntax
      let j := i + k.getNat
      unless i < j && j ≤ ps.size && s.getString.endsWith "." do
        throwErrorAt row "문장마다 대응하는 명제 수와 원문을 확인하세요."
      sentences := sentences.push (mkApp2 (mkConst ``MappedSentence.mk)
        (toExpr s.getString) (toExpr (ps.extract i j)))
      i := j
    unless sentences.size ≥ 2 && i == ps.size do
      throwErrorAt id "모든 명제를 두 문장 이상에 순서대로 대응시켜야 합니다."
    return mkApp5 (mkConst ``SentenceMap.mk) (mkConst code) (toExpr seq.getNat)
      (toExpr citation) (toExpr name.getString!)
      (← mkArrayLit (mkConst ``MappedSentence) sentences.toList)

/-- 시행본 번호, 문장 원문과 대응하는 명제 수. 근거 조항은 정의의 문서 주석에서 읽는다. -/
def reviewed : Array SentenceMap := #[
  sentences% Constitution.dignity 61603 [
    "모든 국민은 인간으로서의 존엄과 가치를 가지며, 행복을 추구할 권리를 가진다." => 2,
    "국가는 개인이 가지는 불가침의 기본적 인권을 확인하고 이를 보장할 의무를 진다." => 2],
  sentences% Constitution.equality 61603 [
    "모든 국민은 법 앞에 평등하다." => 1,
    "누구든지 성별ㆍ종교 또는 사회적 신분에 의하여 정치적ㆍ경제적ㆍ사회적ㆍ문화적 생활의 모든 영역에 있어서 차별을 받지 아니한다." => 1],
  sentences% Constitution.liberty 61603 [
    "모든 국민은 신체의 자유를 가진다." => 1,
    "누구든지 법률에 의하지 아니하고는 체포ㆍ구속ㆍ압수ㆍ수색 또는 심문을 받지 아니하며, 법률과 적법한 절차에 의하지 아니하고는 처벌ㆍ보안처분 또는 강제노역을 받지 아니한다." => 2],
  sentences% Constitution.home 61603 [
    "모든 국민은 주거의 자유를 침해받지 아니한다." => 1,
    "주거에 대한 압수나 수색을 할 때에는 검사의 신청에 의하여 법관이 발부한 영장을 제시하여야 한다." => 1],
  sentences% InjuryPrevention.plan 259319 [
    "질병관리청장은 제7조에 따른 국가손상관리위원회의 심의를 거쳐 손상관리에 관한 종합계획(이하 “종합계획”이라 한다)을 5년마다 수립하여야 한다." => 2,
    "종합계획 중 대통령령으로 정하는 중요한 사항을 변경하는 경우에도 또한 같다." => 1]
]

/-- 개정되었거나 같은 조의 다른 항이면 자동 분석 결과를 유지한다. -/
def find? (e : Edition) (citation text : String) : Option SentenceMap :=
  reviewed.find? fun m => m.law == e.code && m.seq == e.seq && m.citation == citation &&
    String.intercalate " " (m.sentences.toList.map (·.text)) == text

end SentenceMap
end KoreanLaw
