import KoreanLaw.Core

/-! 국가기술자격법 -/

namespace KoreanLaw.TechnicalQualifications

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가기술자격제도발전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국가기술자격제도발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조의2제1항. 국가기술자격의 운영분야 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의3제2항. 과정이수 및 평가를 통한 국가기술자격 취득종목의 관리 중 각 호의 결합(모두). -/
abbrev allItems10s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조의3제4항. 과정이수 및 평가를 통한 국가기술자격 취득종목의 관리 중 ‘매년’의 주기. -/
abbrev annual10s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 응시의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2호. 응시의 제한 중 ‘3년 이내’. -/
abbrev bound11i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조의2. 지정교육ㆍ훈련과정 이수자의 자격취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 국가기술자격 검정 과목의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제1항. 국가기술자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제1항. 수탁기관에 대한 위탁 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의5제1항. 지정교육ㆍ훈련과정 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TechnicalQualifications
