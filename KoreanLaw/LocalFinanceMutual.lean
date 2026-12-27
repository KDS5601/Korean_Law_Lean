import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국지방재정공제회법 -/

namespace KoreanLaw.LocalFinanceMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .localFinanceMutual :=
  ⟨"운영위원회", "제8조제1항", .required, "공제회는 의결기관으로 총회와 운영위원회를 두고, 집행기관으로 이사장과 이사를 두며, 감사기관으로 감사(監事)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제2항. 공제회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제5조의2. 공제회 이외의 자가 한국지방재정공제회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제6조. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 총회 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 총회 중 ‘14일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제5항제1호. 총회 중 ‘3분의 1 이상’. -/
abbrev ratio9p5i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제10조제1항제2호. 운영위원회 중 ‘20명 이내’. -/
abbrev bound10p1i2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제19조제3항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocalFinanceMutual
