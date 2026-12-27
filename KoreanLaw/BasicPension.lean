import KoreanLaw.Core

/-! 기초연금법 -/

namespace KoreanLaw.BasicPension

/-- 제3조제1항. 기초연금의 기본 연령과 소득인정액 요건. 직역연금 등 별도 제외 사유는 별개. -/
abbrev basicCriteria (age recognizedIncome threshold : Nat) : Prop :=
  65 ≤ age ∧ recognizedIncome ≤ threshold

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 기초연금 수급권자의 범위 등 중 ‘65세 이상’. -/
abbrev bound3p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제3조제2항. 기초연금 수급권자의 범위 등 중 ‘65세 이상’. -/
abbrev bound3p2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제3조제3항. 기초연금 수급권자의 범위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제3항제4호. 기초연금 수급권자의 범위 등 중 ‘10년 이상’. -/
abbrev bound3p3i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항. 기초연금액의 산정 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항제2호. 기초연금액의 산정 중 ‘매년’의 주기. -/
abbrev annual5p5i2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 기초연금액의 산정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제1항. 저소득 기초연금 수급권자에 대한 기초연금액 산정의 특례 중 ‘65세 이상’. -/
abbrev bound5s2p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제5조의2제1항. 저소득 기초연금 수급권자에 대한 기초연금액 산정의 특례 중 ‘100분의 40 이하’. -/
abbrev ratio5s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제6조제1항. 국민연금 급여액등에 따른 기초연금액 산정의 특례 중 ‘100분의 150 이하’. -/
abbrev ratio6p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 150 * base

/-- 제6조제2항. 국민연금 급여액등에 따른 기초연금액 산정의 특례 중 ‘100분의 150 초과’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part > 150 * base

/-- 제6조제2항. 국민연금 급여액등에 따른 기초연금액 산정의 특례 중 ‘100분의 200 이하’. -/
abbrev ratio6p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 200 * base

/-- 제9조제1항. 기초연금액의 적정성 평가 등 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조의2제1항. 기초연금 관련 정보의 제공 중 ‘65세 이상’. -/
abbrev bound10s2p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제11조제2항. 조사ㆍ질문 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 기초연금 지급의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항제3호. 기초연금 지급의 정지 중 ‘60일 이상’. -/
abbrev bound16p1i3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제17조. 기초연금 수급권의 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 신고 중 ‘30일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 기초연금액의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제22조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound22p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제24조. 끝수의 처리 중 ‘10원 미만’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won < 10

/-- 제25조제1항. 비용의 분담 중 ‘100분의 40 이상’. -/
abbrev ratio25p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제25조제1항. 비용의 분담 중 ‘100분의 90 이하’. -/
abbrev ratio25p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 90 * base

/-- 제29조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제31조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.BasicPension
