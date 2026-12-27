import KoreanLaw.Core

/-! 체외진단의료기기법 -/

namespace KoreanLaw.InVitroDiagnostics

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 제조업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제5조제9항. 제조업의 허가 등 중 ‘25일 이내’. -/
abbrev bound5p9 (days : Nat) : Prop :=
  days ≤ 25

/-- 제10조제3항. 변경허가 등 중 ‘15일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제6항. 임상검사실의 체외진단검사 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 첨부문서의 기재사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2. 개수명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 허가 등의 취소와 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11

/-- 제18조제1항제1호. 허가 등의 취소와 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound18p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항. 지정의 취소 등 중 ‘3년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제20조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 체외진단의료기기 전문가위원회 중 ‘10명 이상 20명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.InVitroDiagnostics
