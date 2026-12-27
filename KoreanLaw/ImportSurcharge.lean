import KoreanLaw.Core

/-! 임시수입부가세법 -/

namespace KoreanLaw.ImportSurcharge

/-- 제4조제2항. 부가세의 동일세율 원칙과 위임 상한. 정수 퍼센트인 경우. -/
abbrev rate (uniformAcrossTaxableGoods byDecree : Prop) (percent : Nat) : Prop :=
  uniformAcrossTaxableGoods ∧ byDecree ∧ percent ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 임시수입부가세의 부과 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ImportSurcharge
