import KoreanLaw.Core

/-! 어린이놀이시설 안전관리법 -/

namespace KoreanLaw.Playgrounds

/-- 제12조제2항. 설치검사를 받은 어린이놀이시설의 2년간 정기시설검사 최소 횟수. -/
abbrev periodicChecks (installationChecked : Prop) (inspectionsInTwoYears : Nat) : Prop :=
  installationChecked → 1 ≤ inspectionsInTwoYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 안전검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제5조제1항. 안전검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제5조제1항. 안전검사기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제2항. 어린이놀이시설의 설치검사 등 중 ‘1회 이상’. -/
abbrev bound12p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제1항. 검사 불합격 시설 등의 이용금지 및 개선 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 검사 불합격 시설 등의 이용금지 및 개선 중 ‘2개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제2항. 검사 불합격 시설 등의 이용금지 및 개선 중 ‘2개월 이내’. -/
abbrev bound13p2n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제15조제3항. 안전점검 실시 중 ‘1개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조의2제1항. 어린이놀이시설의 지도ㆍ감독 등 중 ‘매년’의 주기. -/
abbrev annual17s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조의3제1항. 어린이놀이시설에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 안전교육 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조의2제2항. 사고기록대장의 작성ㆍ배부 등 중 ‘매년’의 주기. -/
abbrev annual22s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제31조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Playgrounds
