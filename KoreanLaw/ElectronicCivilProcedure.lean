import KoreanLaw.Core

/-! 민사소송 등에서의 전자문서 이용 등에 관한 법률 -/

namespace KoreanLaw.ElectronicCivilProcedure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 사용자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의2제1항. 행정기관 등이 보유하는 행정정보의 제출 중 각 호의 결합(모두). -/
abbrev allItems8s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제1항. 전자적 송달 또는 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제4항. 전자적 송달 또는 통지 중 ‘1주 이내’. -/
abbrev bound11p4 (weeks : Nat) : Prop :=
  weeks ≤ 1

/-- 제12조제1항. 전자문서를 출력한 서면에 의한 송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.ElectronicCivilProcedure
