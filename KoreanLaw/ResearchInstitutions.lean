import KoreanLaw.Core

/-! 특정연구기관 육성법 -/

namespace KoreanLaw.ResearchInstitutions

/-- 제4조제5항. 공유재산 및 물품 관리법 제37조의 특례. 특정연구기관 매입대금 분납 가능 범위. -/
abbrev installments (requiredPurchaseUnderParagraphFour localLand mayAllowInstallments : Prop)
    (years : Nat) : Prop :=
  requiredPurchaseUnderParagraphFour ∧ localLand ∧ years ≤ 20 → mayAllowInstallments

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 국유재산ㆍ공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound4p3 (years : Nat) : Prop :=
  years ≤ 20

/-- 제4조제5항. 국유재산ㆍ공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound4p5 (years : Nat) : Prop :=
  years ≤ 20

/-- 제9조. 벌칙 중 ‘3년 이하’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount9 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.ResearchInstitutions
