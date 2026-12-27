import KoreanLaw.Core

/-! 부동산 실권리자명의 등기에 관한 법률 -/

namespace KoreanLaw.RealEstateNames

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제1항. 과징금 납부기한의 연장 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의2제2항. 과징금 납부기한의 연장 및 분할 납부 중 ‘30일 이내’. -/
abbrev bound5s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의2제3항. 과징금 납부기한의 연장 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제7조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount7p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제8조. 종중, 배우자 및 종교단체에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 장기미등기자에 대한 벌칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 장기미등기자에 대한 벌칙 등 중 ‘3년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제5항. 장기미등기자에 대한 벌칙 등 중 ‘5년 이하’. -/
abbrev bound10p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제5항. 장기미등기자에 대한 벌칙 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount10p5 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제11조제2항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 ‘1년 이내’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제4항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 ‘1년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제3항. 실명등기의무 위반의 효력 등 중 ‘5년 이하’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제12조제3항. 실명등기의무 위반의 효력 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount12p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제12조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare12s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제13조제1항. 실명등기에 대한 조세부과의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 실명등기에 대한 조세부과의 특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조제1항. 기존 양도담보권자의 서면 제출 의무 등 중 ‘1년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.RealEstateNames
