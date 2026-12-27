import KoreanLaw.Core

/-! 부동산 가격공시에 관한 법률 -/

namespace KoreanLaw.RealEstatePrices

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 표준지공시지가의 조사ㆍ평가 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조. 표준지공시지가의 공시사항 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 표준지공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 표준지공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 개별공시지가의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 개별공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 개별공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 표준주택가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 표준주택가격의 조사ㆍ산정 및 공시 등 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제17조제1항. 개별주택가격의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제3항. 개별주택가격의 결정ㆍ공시 등 중 각 호의 결합(모두). -/
abbrev allItems17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제1항. 공동주택가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 비주거용 표준부동산가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 비주거용 표준부동산가격의 조사ㆍ산정 및 공시 등 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조제1항. 비주거용 개별부동산가격의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제3항. 비주거용 개별부동산가격의 결정ㆍ공시 등 중 각 호의 결합(모두). -/
abbrev allItems21p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제22조제1항. 비주거용 집합부동산가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 중앙부동산가격공시위원회 중 ‘20명 이내’. -/
abbrev bound24p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제24조제4항. 중앙부동산가격공시위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제4항. 중앙부동산가격공시위원회 중 ‘6명 이내’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≤ 6

/-- 제24조제4항제3호. 중앙부동산가격공시위원회 중 ‘10년 이상’. -/
abbrev bound24p4i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제26조제1항. 공시보고서의 제출 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.RealEstatePrices
