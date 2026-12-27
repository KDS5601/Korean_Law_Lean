import KoreanLaw.Core

/-! 소음ㆍ진동관리법 -/

namespace KoreanLaw.NoiseVibration

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의3제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle2s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의3제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems2s3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제17조. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제17조. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound17 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 특정공사의 사전신고 등 중 ‘4일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 4

/-- 제31조의2제2항. 인증시험대행기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3. 인증시험대행기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의3. 인증시험대행기관의 지정 취소 중 ‘6개월 이내’. -/
abbrev bound31s3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조의4제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31s4p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 운행차의 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 운행차의 개선명령 중 ‘10일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제42조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제43조. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound43 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제1호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound43i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제4호. 등록취소 등 중 ‘2회 이상’. -/
abbrev bound43i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제6호. 등록취소 등 중 ‘2년 이내’. -/
abbrev bound43i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제6호. 등록취소 등 중 ‘2년 이상’. -/
abbrev bound43i6n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제45조제5항. 소음도 검사기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제5항. 소음도 검사기관의 지정 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound45p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item2s2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제52조제1항. 연차 보고서의 제출 중 ‘매년’의 주기. -/
abbrev annual52p1 (years : Nat) : Prop :=
  years = 1

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 벌칙 중 ‘3년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6

/-- 제57조. 벌칙 중 ‘1년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound58 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제60조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.NoiseVibration
