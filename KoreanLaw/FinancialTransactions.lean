import KoreanLaw.Core

/-! 특정 금융거래정보의 보고 및 이용 등에 관한 법률 -/

namespace KoreanLaw.FinancialTransactions

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 금융정보분석원 중 ‘매년’의 주기. -/
abbrev annual3p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조제1항. 불법재산 등으로 의심되는 거래의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제1항. 금융회사등의 고액 현금거래 보고 중 ‘30일 이내’. -/
abbrev bound4s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조제3항. 금융회사등의 조치 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제5조의2제4항. 금융회사등의 고객 확인의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제7조제4항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제5항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제5항제2호. 신고 중 ‘3회 이상’. -/
abbrev bound7p5i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조제6항. 신고 중 ‘5년 이하’. -/
abbrev bound7p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제11항. 수사기관 등에 대한 정보 제공 중 ‘1년 이내’. -/
abbrev bound10p11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조의2제1항. 특정금융거래정보 제공사실의 통보 중 ‘10일 이내’. -/
abbrev bound10s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조의2제2항. 특정금융거래정보 제공사실의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 외국금융정보분석기구와의 정보 교환 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조제1항. 금융거래정보의 비밀보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제2항. 금융회사등의 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 금융회사등의 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항제2호. 금융회사등의 감독ㆍ검사 등 중 ‘3회 이상’. -/
abbrev bound15p4i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제15조의2제2항. 외국 금융감독ㆍ검사기관과의 업무협조 등 중 각 호의 결합(모두). -/
abbrev allItems15s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 벌칙 중 ‘5년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제17조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제17조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare19 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.FinancialTransactions
