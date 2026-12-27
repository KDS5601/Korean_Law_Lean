import KoreanLaw.Core

/-! 가족돌봄 등 위기아동ㆍ청년 지원에 관한 법률 -/

namespace KoreanLaw.YouthCarers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘위기아동ㆍ청년’의 정의 중 ‘34세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≤ 34

/-- 제6조제1항. 위기아동ㆍ청년 지원 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조. 계획수립 및 실태조사 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 도움필요 아동ㆍ청년의 발굴 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 상담 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제24조제1항. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항제2호. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 ‘19세 이상 34세 이하’. -/
abbrev bound24p1i2 (age : Nat) : Prop :=
  age ≥ 19 ∧ age ≤ 34

/-- 제24조제3항. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 인증의 유효기간ㆍ취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.YouthCarers
