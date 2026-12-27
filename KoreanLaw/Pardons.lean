import KoreanLaw.Core

/-! 사면법 -/

namespace KoreanLaw.Pardons

/-- 제3조제3호. 형의 선고로 자격이 상실 또는 정지된 복권 대상. -/
abbrev restoration (lostBySentence suspendedBySentence : Prop) : Prop :=
  lostBySentence ∨ suspendedBySentence

/-- 제5조제2항. 사면ㆍ감형ㆍ복권에 따른 기성 효과 보존. -/
abbrev priorEffects (pardoned commuted restored changed : Prop) : Prop :=
  pardoned ∨ commuted ∨ restored → ¬changed

/-- 제8조. 일반사면은 대통령령으로 죄의 종류를 정한다. -/
abbrev generalPardon (general decree offenseSpecified : Prop) : Prop :=
  general → decree ∧ offenseSpecified

/-- 제10조제2항. 특정인에 대한 상신 전 사면심사위원회의 심사. -/
abbrev review (specialPardon individualCommutation individualRestoration reviewed : Prop) : Prop :=
  specialPardon ∨ individualCommutation ∨ individualRestoration → reviewed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조의2제3항. 사면심사위원회 중 ‘4명 이상’. -/
abbrev bound10s2p3 (people : Nat) : Prop :=
  people ≥ 4

end KoreanLaw.Pardons
