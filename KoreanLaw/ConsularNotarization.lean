import KoreanLaw.Core

/-! 재외공관 공증법 -/

namespace KoreanLaw.ConsularNotarization

/-- 제5조. 공증담당영사의 촉탁사건 누설 금지와 법률 특칙·촉탁인 동의 예외. -/
abbrev confidentiality (specialLaw consent disclosed : Prop) : Prop :=
  ¬specialLaw ∧ ¬consent → ¬disclosed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 직무를 집행할 수 없는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 촉탁 인수 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조의2제1항. 이의신청 중 ‘1개월 이내’. -/
abbrev bound9s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제2항. 촉탁인의 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 통역인과 참여인의 선정 및 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 인증방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제1항. 행정기관 제출용 문서의 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ConsularNotarization
