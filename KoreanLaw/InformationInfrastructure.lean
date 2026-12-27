import KoreanLaw.Core

/-! 정보통신기반 보호법 -/

namespace KoreanLaw.InformationInfrastructure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 정보통신기반보호위원회 중 ‘25인 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제2항. 취약점의 분석ㆍ평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 보호조치 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 주요정보통신기반시설 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제5항. 대책본부의 구성등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 비밀유지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제28조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘10년 이하’. -/
abbrev bound29n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제29조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InformationInfrastructure
