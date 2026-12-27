import KoreanLaw.Core

/-! 가족친화 사회환경의 조성 촉진에 관한 법률 -/

namespace KoreanLaw.FamilyFriendly

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 가족친화 사회환경 조성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 가족친화 사회환경 조성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 계획수립의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 가족친화 인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 가족친화 인증기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 인증의 유효기간 중 ‘2년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조의2. 인증의 사후관리 중 ‘1회 이상’. -/
abbrev bound17s2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제18조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4항. 가족친화지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항제2호. 가족친화지원센터의 지정 등 중 ‘3개월 이상’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FamilyFriendly
