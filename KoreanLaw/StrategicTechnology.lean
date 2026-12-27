import KoreanLaw.Core

/-! 국가전략기술 육성에 관한 특별법 -/

namespace KoreanLaw.StrategicTechnology

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 국가전략기술 육성 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 국가전략기술의 선정ㆍ관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 국가전략기술 정책지원기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제8항. 국가전략기술 연구개발성과의 확산 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 국가전략기술 관련 현황의 조사ㆍ분석 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제4항. 국가전략기술 특화연구소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제7항. 국가전략기술 분야 인력양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제7항제3호. 국가전략기술 분야 인력양성 중 ‘1년 이상’. -/
abbrev bound23p7i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제4항. 국가전략기술 특화교육기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제4항제2호. 국가전략기술 특화교육기관 중 ‘3개월 이상’. -/
abbrev bound25p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제25조제4항제3호. 국가전략기술 특화교육기관 중 ‘1년 이상’. -/
abbrev bound25p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제2항. 해외 우수 인력의 유치 등 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.StrategicTechnology
