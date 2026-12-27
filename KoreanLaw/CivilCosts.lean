import KoreanLaw.Core

/-! 민사소송비용법 -/

namespace KoreanLaw.CivilCosts

/-- 제4조. 하루 일당과 하룻밤 숙박료의 법문상 상한. -/
abbrev dailyCaps (perDiem lodging : Nat) : Prop :=
  perDiem ≤ 70 ∧ lodging ≤ 240

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 증인, 감정인등에 대한 일당, 여비등 중 ‘70원 이내’(원 단위). -/
abbrev amount4 (won : Nat) : Prop :=
  won ≤ 70

/-- 제4조. 증인, 감정인등에 대한 일당, 여비등 중 ‘5원이내’(원 단위). -/
abbrev amount4n2 (won : Nat) : Prop :=
  won ≤ 5

/-- 제4조. 증인, 감정인등에 대한 일당, 여비등 중 ‘240원 이내’(원 단위). -/
abbrev amount4n3 (won : Nat) : Prop :=
  won ≤ 240

end KoreanLaw.CivilCosts
