import KoreanLaw.Core

/-! 국회의원의 보좌직원과 수당 등에 관한 법률 -/

namespace KoreanLaw.AssemblyAssistants

/-- 제8조. 국회의원 수당 지급일. 매월 20일이 공휴일이면 전날에 지급한다. -/
abbrev payday (holidayOnTwentieth : Bool) (day : Nat) : Prop :=
  day = (if holidayOnTwentieth then 19 else 20)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제1항제2호. 결격사유 중 ‘500만원 이상’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제4조. 당연퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제2호. 당연퇴직 중 ‘500만원 이상’(원 단위). -/
abbrev amount4i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제6조제3항. 친족 등 채용사실의 신고 및 공개 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.AssemblyAssistants
