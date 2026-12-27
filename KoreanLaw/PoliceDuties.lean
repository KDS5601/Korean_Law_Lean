import KoreanLaw.Core

/-! 경찰관 직무집행법 -/

namespace KoreanLaw.PoliceDuties

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 불심검문 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2. 접경지역에서의 범죄의 예방과 제지 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제1항제1호. 경찰장구의 사용 중 ‘3년 이상’. -/
abbrev bound10s2p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조의5제1항. 경찰착용기록장치의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조의2제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의3제1항. 범인검거 등 공로자 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의3제3항. 범인검거 등 공로자 보상 중 ‘5명 이내’. -/
abbrev bound11s3p3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제12조. 벌칙 중 ‘1년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PoliceDuties
