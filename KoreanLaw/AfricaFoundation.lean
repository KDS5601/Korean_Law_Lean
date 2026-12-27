import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한ㆍ아프리카재단법 -/

namespace KoreanLaw.AfricaFoundation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«아프리카국가» : LegalTerm .africaFoundation :=
  ⟨"아프리카국가", "제2조", "이 법에서 “아프리카국가”란 아프리카 대륙에 위치하는 국가로서 대한민국 정부가 승인한 국가를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제22조. 재단 이외의 자가 한ㆍ아프리카재단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제24조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
재단의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제8조제4항. 임원 중 ‘1명 이상’. -/
abbrev bound8p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.AfricaFoundation
