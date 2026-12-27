import KoreanLaw.Core

/-! 수입인지에 관한 법률 -/

namespace KoreanLaw.RevenueStamps

/-- 제4조제1항. 우체국·금융회사등 외 판매자의 재정경제부장관과의 수입인지 판매계약. -/
abbrev seller (intendsSale postOffice financialCompany contracted : Prop) : Prop :=
  intendsSale ∧ ¬postOffice ∧ ¬financialCompany → contracted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle10 (years : Nat) : Prop :=
  years = 3

end KoreanLaw.RevenueStamps
