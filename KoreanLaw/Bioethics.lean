import KoreanLaw.Core

/-! 생명윤리 및 안전에 관한 법률 -/

namespace KoreanLaw.Bioethics

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 적용 범위 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4p1 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제7조제2항. 국가생명윤리심의위원회의 설치 및 기능 중 ‘3분의 1 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제8조제1항. 국가위원회의 구성 중 ‘16명 이상 20명 이하’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≥ 16 ∧ people ≤ 20

/-- 제8조제3항제2호. 국가위원회의 구성 중 ‘7명 이내’. -/
abbrev bound8p3i2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제8조제3항제3호. 국가위원회의 구성 중 ‘7명 이내’. -/
abbrev bound8p3i3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘5명 이상’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘1명 이상’. -/
abbrev bound11p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제11조제1항. 기관위원회의 구성 및 운영 등 중 ‘1명 이상’. -/
abbrev bound11p1n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조제4항. 기관위원회의 평가 및 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 인간대상연구의 동의 중 각 호의 결합(모두). -/
abbrev allItems16p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제2항. 배아의 생성에 관한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 배아의 보존 및 폐기 중 ‘5년 미만’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years < 5

/-- 제25조제2항. 배아의 보존 및 폐기 중 ‘5년 이상’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조제1항. 유전자치료 및 연구 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조의2제4항. 유전자검사기관의 평가 및 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제5항. 유전자검사의 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 등록 등의 취소와 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 등록 등의 취소와 업무의 정지 중 ‘1년 이내’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제61조제2항. 위임 및 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제65조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제67조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제68조. 벌칙 중 ‘1년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제69조제1항. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제69조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare69p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare69p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item7 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item10 ∨ item11

/-- 제70조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제70조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제70조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Bioethics
