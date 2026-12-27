import KoreanLaw.Core

/-! 공증인법 -/

namespace KoreanLaw.Notaries

/-- 제5조. 직무상 비밀 누설 금지와 법률상 특별 규정ㆍ촉탁인 동의의 예외. -/
abbrev confidentiality (specialLaw clientConsent divulged : Prop) : Prop :=
  ¬specialLaw ∧ ¬clientConsent → ¬divulged

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조. 임명공증인의 자격 중 ‘10년 이상’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조. 임명공증인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제14조제1항. 임명공증인의 면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 임기와 당연퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의2제1항. 공증인가 중 각 호의 결합(모두). -/
abbrev allItems15s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조의2제1항제2호. 공증인가 중 ‘2명 이상’. -/
abbrev bound15s2p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조의3제1항. 공증담당변호사의 지정 등 중 ‘2명 이상’. -/
abbrev bound15s3p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조의3제2항. 공증담당변호사의 지정 등 중 ‘3개월 이내’. -/
abbrev bound15s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조의4제2항. 공증담당변호사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의7제1항. 공증인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의10제1항. 공증인의 직무교육 중 ‘3개월 이내’. -/
abbrev bound15s10p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항. 신원보증금의 납부 중 ‘15일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조제3항. 신원보증금의 납부 중 ‘30일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 신원보증금의 환급 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조. 공증인의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조. 증서를 작성할 수 없는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 촉탁인의 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제3항. 촉탁인의 확인 중 ‘3일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제33조제3항. 통역인ㆍ참여인의 선정과 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조의3제1항. 건물ㆍ토지ㆍ특정동산의 인도 등에 관한 법률행위의 공증 등 중 ‘6개월 이내’. -/
abbrev bound56s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조의2제1항제1호. 법인의사록의 인증 중 ‘10억원 미만’(원 단위). -/
abbrev amount66s2p1i1 (won : Nat) : Prop :=
  won < 1000000000

/-- 제66조의2제3항. 법인의사록의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조의4제1항. 지정공증인의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조의5제1항. 전자문서의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조의8제3항. 회원 연수 등 중 ‘매년’의 주기. -/
abbrev annual77s8p3 (years : Nat) : Prop :=
  years = 1

/-- 제82조제1항. 징계사유 및 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제7항. 징계위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조의4제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조의4제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound86s4p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제86조의4제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount86s4p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제86조의4제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조의4제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound86s4p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제86조의4제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount86s4p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제87조. 벌칙 중 ‘3년 이하’. -/
abbrev bound87 (years : Nat) : Prop :=
  years ≤ 3

/-- 제87조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제88조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제89조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare89 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제90조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Notaries
