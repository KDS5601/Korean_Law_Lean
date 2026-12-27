import KoreanLaw.Core

/-! 실종아동등의 보호 및 지원에 관한 법률 -/

namespace KoreanLaw.MissingChildren

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 실종아동의 날과 실종아동주간 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 신고의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제2항. 수색 또는 수사의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제2항. 수색 또는 수사의 실시 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의2제1항. 실종아동등 발견을 위한 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의4제2항. 실종아동등 조기발견 지침 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제11조제1항. 유전자검사의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 검사대상물 및 유전정보의 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제1항. 연차보고 중 ‘매년’의 주기. -/
abbrev annual16s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의2제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev allItems16s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제16조의2제3항. 연차보고 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 벌칙 중 ‘5년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제18조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제18조. 벌칙 중 ‘2년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound18s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.MissingChildren
