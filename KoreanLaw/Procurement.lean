import KoreanLaw.Core

/-! 조달사업에 관한 법률 -/

namespace KoreanLaw.Procurement

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 조달정책심의위원회 중 ‘20명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제1항. 조달의 날 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 조달통계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 제3자를 위한 단가계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 다수공급자계약 중 ‘2인 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 품질관리의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 불공정 조달행위의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제1항. 거래정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 거래정지 중 ‘2년 이내’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 수요기관 조달업무의 지원 및 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 우수조달물품등의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2제3항. 혁신제품 지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의2제3항. 혁신제품 지원센터 중 ‘6개월 이내’. -/
abbrev bound27s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제4항. 비축물자 구매 및 공급 등 중 ‘2년 이내’. -/
abbrev bound29p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제6항. 시설관리 등의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제6항. 시설관리 등의 위탁 중 ‘1개월 이상’. -/
abbrev bound33p6 (months : Nat) : Prop :=
  months ≥ 1

/-- 제33조제6항. 시설관리 등의 위탁 중 ‘1년 이하’. -/
abbrev bound33p6n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Procurement
