import KoreanLaw.Core

/-! 소송촉진 등에 관한 특례법 -/

namespace KoreanLaw.LitigationExpedition

/-- 제21조. 제1심은 공소제기일, 항소심ㆍ상고심은 기록 송부를 받은 날부터 선고일까지의 기간. -/
abbrev judgmentInTime (firstInstance : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ if firstInstance then 6 else 4

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 법정이율 중 ‘100분의 40 이내’. -/
abbrev ratio3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제20조의2제1항. 공시송달에 의한 지급명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제21조. 판결 선고기간 중 ‘6개월 이내’. -/
abbrev bound21 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조. 판결 선고기간 중 ‘4개월 이내’. -/
abbrev bound21n2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제22조. 약식명령기간 중 ‘14일 이내’. -/
abbrev bound22 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조의2제1항. 재심 중 ‘14일 이내’. -/
abbrev bound23s2p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조의2제1항. 재심 중 ‘14일 이내’. -/
abbrev bound23s2p1n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제25조제3항. 배상명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 배상신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.LitigationExpedition
