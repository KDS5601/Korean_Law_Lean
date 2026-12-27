import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신원보증법 -/

namespace KoreanLaw.FidelityGuarantee

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«신원보증계약» : LegalTerm .fidelityGuarantee :=
  ⟨"신원보증계약", "제2조", "이 법에서 \"신원보증계약\"이란 피용자(被傭者)가 업무를 수행하는 과정에서 그에게 책임 있는 사유로 사용자(使用者)에게 손해를 입힌 경우에 그 손해를 배상할 채무를 부담할 것을 약정하는 계약을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항ㆍ제2항. 최초 신원보증계약의 유효기간(개월). 미약정이면 2년, 초과하면 2년으로 단축한다. -/
def termMonths (agreed : Option Nat) : Nat :=
  min (agreed.getD 24) 24

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 사용자의 통지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 신원보증인의 계약해지권 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 신원보증인의 책임 중 ‘2명 이상’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.FidelityGuarantee
