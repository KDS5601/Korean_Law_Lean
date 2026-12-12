import KoreanLaw.Core

namespace KoreanLaw

/-- 본문의 순서를 유지한다. 항 번호가 없는 조의 본문에는 가상의 제1항을 붙이지 않는다. -/
inductive Part where
  | body
  | paragraph (number : Nat)
  | item (number : Number)
  | subitem (letter : String)
  | detail (number : Nat)
  | note
  deriving Repr, DecidableEq, Inhabited

structure Line where
  part : Part
  text : String
  deriving Repr, Inhabited

/-- 국가법령정보센터 본문에 표시된 하나의 조. 삭제 표시는 시행 여부의 일반 판정이 아니다. -/
structure Article where
  number : Number
  deleted : Bool
  path : String
  heading : String
  lines : Array Line
  deriving Repr, Inhabited

def Article.text (a : Article) : String :=
  a.heading ++ " " ++ String.intercalate "\n" (a.lines.toList.map (·.text))

/-- 특정 시행본의 텍스트 자료. 부칙의 조 번호는 본문의 조 번호와 섞지 않는다. -/
structure Edition where
  code : Code
  seq : Nat
  effective : String
  description : String
  preamble : String
  articles : Array Article
  addenda : Array String

def Edition.url (e : Edition) : String :=
  s!"https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq={e.seq}&efYd={e.effective}"

/-- 본문에서 조와 가지번호가 *모두* 일치하는 항목을 찾는다. 삭제 조문도 반환한다. -/
def Edition.find? (e : Edition) (main : Nat) (sub : Nat := 0) : Option Article :=
  e.articles.find? fun a => a.number == ⟨main, sub⟩

end KoreanLaw
