import KoreanLaw.Core

/-! 전기통신금융사기 피해 방지 및 피해자산 환급에 관한 특별법 -/

namespace KoreanLaw.VoicePhishing

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의4제1항. 금융회사등의 피해 방지 책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조의5제1항. 이용자계좌등에 대한 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조의6제1항. 금융거래의 목적 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의2제1항. 지급정지 이후 압류 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제1항제6호. 채권소멸절차의 개시 공고 중 ‘30일 이내’. -/
abbrev bound5p1i6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조제1항제6호. 채권소멸절차의 개시 공고 중 ‘3만원 이하’(원 단위). -/
abbrev amount5p1i6 (won : Nat) : Prop :=
  won ≤ 30000

/-- 제6조제1항. 채권소멸절차 개시 이후의 피해구제 중 ‘2개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제2항. 채권소멸절차 개시 이후의 피해구제 중 ‘2개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제3항. 채권소멸절차 개시 이후의 피해구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 지급정지 등에 대한 이의제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 지급정지 등의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제2항. 지급정지 등의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제10조제1항. 피해환급자산의 결정ㆍ지급 중 ‘14일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조. 피해환급자산을 지급받을 수 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 소멸채권 환급 청구 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제13조의4제2항. 전기통신금융사기 정보의 공유 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound15s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조의2제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound15s2p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 벌칙 중 ‘3년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조의2. 형벌의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.VoicePhishing
