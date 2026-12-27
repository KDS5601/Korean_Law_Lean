import KoreanLaw.Core

/-! 대한민국헌정회 육성법 -/

namespace KoreanLaw.FormerLawmakers

/-- 제6조. 헌정회 이외의 자가 사단법인 대한민국헌정회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 보조금의 교부 중 ‘65세 이상’. -/
abbrev bound2p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제2조의2제1항제2호. 연로회원지원금 중 ‘1년 미만’. -/
abbrev bound2s2p1i2 (years : Nat) : Prop :=
  years < 1

/-- 제2조의2제4항. 연로회원지원금 중 ‘1회 이상’. -/
abbrev bound2s2p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제2조의2제4항. 연로회원지원금 중 ‘매년’의 주기. -/
abbrev annual2s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount8 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FormerLawmakers
