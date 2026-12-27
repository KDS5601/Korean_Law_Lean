import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국산업안전보건공단법 -/

namespace KoreanLaw.SafetyAgency

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제25조제1항. 설치 선언. -/
def «설치».«산업안전보건협의회» : Institution .safetyAgency :=
  ⟨"산업안전보건협의회", "제25조제1항", .required, "산업안전보건사업의 진흥 및 관련 단체와의 유기적인 업무협조를 위하여 공단에 산업안전보건협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 공단 이외의 자가 한국산업안전보건공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항제3호. 임원 중 ‘11명 이내’. -/
abbrev bound7p1i3 (people : Nat) : Prop :=
  people ≤ 11

/-- 제7조제4항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제17조제2항. 예산의 편성 등 중 ‘2개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제18조. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound18 (months : Nat) : Prop :=
  months ≤ 2

/-- 제27조. 벌칙 중 ‘2년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SafetyAgency
