import KoreanLaw.Core

/-! 형사소송비용 등에 관한 법률 -/

namespace KoreanLaw.CriminalCosts

/-- 제12조제1항. 수명법관 또는 수탁판사가 비용에 관한 사항을 정하는 경우. -/
abbrev judgeDetermines (commissioned entrusted performed inappropriate : Prop) : Prop :=
  (commissioned ∨ entrusted) ∧ performed ∧ ¬inappropriate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 형사소송비용의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.CriminalCosts
