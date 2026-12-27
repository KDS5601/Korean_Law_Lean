import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국석유공사법 -/

namespace KoreanLaw.OilCorporation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조의2제3항. 설치 선언. -/
def «설치».«평가위원회» : Institution .oilCorporation :=
  ⟨"평가위원회", "제10조의2제3항", .required, "공사의 사업 추진 및 변경, 자산변동으로 인한 재무건전성 및 경제적 효과 등을 공정하고 객관적으로 심의하기 위하여 공사에 평가위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제6조. 공사 이외의 자가 한국석유공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조의2제2항. 주요사업 및 자산변동 등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio11p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제11조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio11p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.OilCorporation
