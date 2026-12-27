import KoreanLaw.Core

/-! 형사사법절차에서의 전자문서 이용 등에 관한 법률 -/

namespace KoreanLaw.ElectronicCriminalProcedure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 사용자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항. 전자적 송달 또는 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 전자문서를 출력한 서면에 의한 송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicCriminalProcedure
