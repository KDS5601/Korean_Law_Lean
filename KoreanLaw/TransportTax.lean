import KoreanLaw.Core

/-! 교통ㆍ에너지ㆍ환경세법 -/

namespace KoreanLaw.TransportTax

/-- 제2조제1항. 휘발유ㆍ경유와 각 대체유류의 리터당 기본세액. 제3항 조정 전 기준. -/
abbrev perLitre (gasoline gasolineSubstitute diesel dieselSubstitute : Prop) (won : Nat) : Prop :=
  ((gasoline ∨ gasolineSubstitute) → won = 475) ∧ ((diesel ∨ dieselSubstitute) → won = 340)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 가짜석유제품 등의 판매자등에 대한 과세 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 미납세반출 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 수출 및 군납면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 조건부면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 무조건면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제2항. 세액의 공제와 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 세액의 공제와 환급 중 ‘5일이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제25조제1항. 과태료 중 ‘3배 이하’. -/
abbrev bound25p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제25조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.TransportTax
