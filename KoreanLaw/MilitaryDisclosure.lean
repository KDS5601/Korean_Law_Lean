import KoreanLaw.Core

/-! 공직자 등의 병역사항 신고 및 공개에 관한 법률 -/

namespace KoreanLaw.MilitaryDisclosure

/-- 제8조제4항. 병역 변동사항 중 비공개 요구 대상 정보의 공개 금지와 신고의무자 요구의 예외. -/
abbrev privacy (protectedDetail disclosureRequested published : Prop) : Prop :=
  protectedDetail ∧ ¬disclosureRequested → ¬published

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 신고의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제3조. 신고대상자와 신고할 병역사항 중 ‘18세 이상’. -/
abbrev bound3 (age : Nat) : Prop :=
  age ≥ 18

/-- 제4조제1항. 신고시기와 신고기관등 중 ‘1개월 이내’. -/
abbrev bound4p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제4조제3항. 신고시기와 신고기관등 중 ‘1개월 이내’. -/
abbrev bound4p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제4조제4항. 신고시기와 신고기관등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제1항. 변동사항의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 병역사항의 공개 및 이의신청 등 중 ‘1개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제8조제3항. 병역사항의 공개 및 이의신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 병역사항 공개의 보류 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 공직선거후보자의 병역사항 신고 및 공개 중 ‘1개월 이내’. -/
abbrev bound9p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제3항. 공직후보자의 병역사항 신고 및 공개 중 ‘1개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조제1항. 신고의무 불이행 등의 죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 신고의무 불이행 등의 죄 등 중 ‘1년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 신고의무 불이행 등의 죄 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제2항. 신고의무 불이행 등의 죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 신고의무 불이행 등의 죄 등 중 ‘6개월 이하’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 신고의무 불이행 등의 죄 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MilitaryDisclosure
