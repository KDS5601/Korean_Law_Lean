import KoreanLaw.Source.Constitution
import KoreanLaw.Source.Civil
import KoreanLaw.Source.Criminal
import KoreanLaw.Source.Commercial
import KoreanLaw.Source.CivilProcedure
import KoreanLaw.Source.CriminalProcedure
import KoreanLaw.Source.Administrative

namespace KoreanLaw

def edition : Code → Edition
  | .constitution => Source.Constitution.edition
  | .civil => Source.Civil.edition
  | .criminal => Source.Criminal.edition
  | .commercial => Source.Commercial.edition
  | .civilProcedure => Source.CivilProcedure.edition
  | .criminalProcedure => Source.CriminalProcedure.edition
  | .administrative => Source.Administrative.edition

def article? (code : Code) (main : Nat) (sub : Nat := 0) : Option Article :=
  (edition code).find? main sub

def Code.ofString? (s : String) : Option Code :=
  if s == "헌법" then some .constitution else Code.all.find? (·.title == s)

def Number.parse? (s : String) : Option Number := do
  let parsePositive := fun (str : String) => do
    let n ← str.toNat?
    guard (n > 0)
    return n
  let raw := if s.startsWith "제" then
      if s.endsWith "조" then ((s.drop 1).dropEnd 1).toString
      else (s.drop 1).toString.replace "조의" "-"
    else s
  match raw.splitOn "-" with
  | [n] => return ⟨← parsePositive n, 0⟩
  | [n, sub] => return ⟨← parsePositive n, ← parsePositive sub⟩
  | _ => none

end KoreanLaw
