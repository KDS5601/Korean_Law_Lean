import KoreanLaw.Core

/-! 보건의료인력지원법 -/

namespace KoreanLaw.HealthWorkforce

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 보건의료인력 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 보건의료인력 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제3항. 보건의료인력정책심의위원회 중 ‘25명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제4항. 보건의료인력의 수급관리 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 보건의료인력의 수급관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 통합정보시스템 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 보건의료인력지원전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제4항. 보건의료인력지원전문기관 중 ‘1년 이내’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.HealthWorkforce
