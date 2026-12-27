import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국국제협력단법 -/

namespace KoreanLaw.Koica

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«개발도상국가» : LegalTerm .koica :=
  ⟨"개발도상국가", "제2조", "이 법에서 “개발도상국가”란 「국제개발협력기본법」 제2조제2호의 국가를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 협력단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제27조. 협력단 이외의 자가 한국국제협력단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제22조의2제2항. 공모 등에 의한 사업추진 중 각 호의 결합(모두). -/
abbrev allItems22s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제30조. 벌칙 중 ‘2년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Koica
