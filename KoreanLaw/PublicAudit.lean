import KoreanLaw.Core

/-! 공공감사에 관한 법률 -/

namespace KoreanLaw.PublicAudit

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘공공기관’의 정의 중 ‘100명 미만’. -/
abbrev bound2i4 (people : Nat) : Prop :=
  people < 100

/-- 제6조제1항. 합의제감사기구의 운영 중 ‘3명 이상 7명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 7

/-- 제9조제1항. 감사기구의 장의 임기 중 ‘2년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제10조. 감사기구의 장의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항제1호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제2호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제3호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제4호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제5호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제20조제3항. 자료 제출 요구 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 감사결과의 통보 및 처리 중 ‘60일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제24조제1항. 징계 또는 문책사유의 시효정지 중 ‘10일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제1항. 재심의신청 등 중 ‘1개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제5항. 재심의신청 등 중 ‘2개월 이내’. -/
abbrev bound25p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제3항. 감사활동조정협의회의 설치 중 ‘20명 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PublicAudit
