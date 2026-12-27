import KoreanLaw.Core

/-! 개별소비세법 -/

namespace KoreanLaw.ExciseTax

/-- 제9조제4항. 입장 분기 다음 달 신고기한의 일자와 기재사항. -/
abbrev admissionReturn (quarterly byVenueAndRate statesCount statesReceipts : Prop) (dueDay : Nat) :
    Prop :=
  dueDay = 25 ∧ quarterly ∧ byVenueAndRate ∧ statesCount ∧ statesReceipts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제5조. 제조로 보는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 반출 등으로 보는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제6항. 과세표준의 신고 중 ‘매년’의 주기. -/
abbrev annual9p6 (years : Nat) : Prop :=
  years = 1

/-- 제9조제7항. 과세표준의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 미납세반출 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항. 수출 및 군납 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 외교관 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 조건부면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item13

/-- 제19조. 무조건 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제19조의2. 입장행위의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 세액의 공제와 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제20조제2항. 세액의 공제와 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의2제4항. 가정용부탄 등에 대한 개별소비세 환급 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 명령 사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 영업정지 및 허가취소의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항제2호. 영업정지 및 허가취소의 요구 중 ‘3회 이상’. -/
abbrev bound27p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제29조제1항. 과태료 중 ‘3배 이하’. -/
abbrev bound29p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제29조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.ExciseTax
