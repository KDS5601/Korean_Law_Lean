import KoreanLaw.Core

/-! 공직자의 이해충돌 방지법 -/

namespace KoreanLaw.ConflictOfInterest

/-- 제6조제3항. 부동산 보유 사실을 안 날 또는 매수 후 등기 완료일부터 해당 신고일까지의 기간. -/
abbrev disclosure (held purchased : Prop) (daysSinceKnowledge daysSinceRegistration : Nat) : Prop :=
  (held → daysSinceKnowledge ≤ 14) ∧ (purchased → daysSinceRegistration ≤ 14)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제5조제1항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 ‘14일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제5조제3항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 ‘14일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제3항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 ‘14일 이내’. -/
abbrev bound6p3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제1항. 사적이해관계자의 신고 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 사적이해관계자의 신고 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 ‘3년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제1항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 ‘30일 이내’. -/
abbrev bound8p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제2항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조제1항. 직무관련자와의 거래 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 직무관련자와의 거래 신고 중 ‘14일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제2항. 직무관련자와의 거래 신고 중 ‘14일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제1항. 가족 채용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 가족 채용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 수의계약 체결 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제1항. 공무수행사인의 공무수행과 관련된 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 위반행위 신고의 처리 중 ‘10일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제7항. 위반행위 신고의 처리 중 ‘30일 이내’. -/
abbrev bound19p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제8항. 위반행위 신고의 처리 중 ‘7일 이내’. -/
abbrev bound19p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 신고자 등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제7항. 신고자 등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 비밀누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 교육 및 홍보 등 중 ‘1회 이상’. -/
abbrev bound24p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제24조제1항. 교육 및 홍보 등 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제27조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ConflictOfInterest
