import KoreanLaw.Core

/-! 예비군법 -/

namespace KoreanLaw.Reserves

/-- 제10조의4제4항. 시정요구 이행 기한과 국방부 결과 제출. -/
abbrev correction (demandReceived complied resultToDefenseMinistry : Prop) (days : Nat) : Prop :=
  demandReceived → complied ∧ days ≤ 30 ∧ resultToDefenseMinistry

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 동원 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제2항. 동원 등 보류원서의 제출 등 중 ‘14일 이내’. -/
abbrev bound6s3p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제10조의4제2항. 불이익처우의 시정 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의4제4항. 불이익처우의 시정 중 ‘30일 이내’. -/
abbrev bound10s4p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 정치운동 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p4n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p5 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제6항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount15p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제15조제7항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제7항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p7n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제8항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제8항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount15p8 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제15조제9항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제9항. 벌칙 중 ‘1년 이하’. -/
abbrev bound15p9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제10항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound15p10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제10항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount15p10 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제15조제11항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제11항. 벌칙 중 ‘3개월 이하’. -/
abbrev bound15p11 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제11항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount15p11 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제15조제12항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount15p12 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제15조의2제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount15s2p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제15조의2제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount15s2p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Reserves
