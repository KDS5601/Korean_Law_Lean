import KoreanLaw.Core

/-! 한국환경산업기술원법 -/

namespace KoreanLaw.EnvironmentalTechnologyAgency

/-- 제30조. 기술원 이외의 자가 한국환경산업기술원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제32조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기술원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원의 구성 등 중 ‘12명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 12

/-- 제10조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 결산서 등의 제출 중 ‘2개월 이내’. -/
abbrev bound23 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조. 벌칙 중 ‘2년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EnvironmentalTechnologyAgency
