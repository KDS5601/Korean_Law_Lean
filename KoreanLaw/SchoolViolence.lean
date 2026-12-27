import KoreanLaw.Core

/-! 학교폭력예방 및 대책에 관한 법률 -/

namespace KoreanLaw.SchoolViolence

/-- 제2조제1호의2. 특정 학생 또는 학생 집단에 대한 따돌림의 요건. -/
abbrev bullying (students : Nat) (targeted continuous repeated physical psychological suffering : Prop) : Prop :=
  2 ≤ students ∧ targeted ∧ (continuous ∨ repeated) ∧ (physical ∨ psychological) ∧ suffering

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호의2. ‘따돌림’의 정의 중 ‘2명 이상’. -/
abbrev bound2i1s2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제2항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 대책위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제3항제6호. 대책위원회의 구성 중 ‘5년 이상’. -/
abbrev bound8p3i6 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제3항. 학교폭력대책지역위원회의 설치 중 ‘11인 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 11

/-- 제10조제1항. 학교폭력대책지역위원회의 기능 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 학교폭력대책지역위원회의 기능 등 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제8항. 교육감의 임무 중 ‘2회 이상’. -/
abbrev bound11p8 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조제8항. 교육감의 임무 중 ‘120일 이내’. -/
abbrev bound11p8n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제11조제13항. 교육감의 임무 중 ‘1회 이상’. -/
abbrev bound11p13 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제13항. 교육감의 임무 중 ‘매년’의 주기. -/
abbrev annual11p13 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제6항. 학교폭력 조사ㆍ상담 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제8항. 학교폭력 조사ㆍ상담 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 심의위원회의 구성ㆍ운영 중 ‘10명 이상 50명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 50

/-- 제13조제1항. 심의위원회의 구성ㆍ운영 중 ‘3분의 1 이상’. -/
abbrev ratio13p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제13조제2항. 심의위원회의 구성ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제2항제1호. 심의위원회의 구성ㆍ운영 중 ‘4분의 1 이상’. -/
abbrev ratio13p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제14조제3항. 전문상담교사 배치 및 전담기구 구성 중 ‘3분의 1 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조제1항. 학교폭력 예방교육 등 중 ‘1회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제2항. 학교폭력 예방교육 등 중 ‘1회 이상’. -/
abbrev bound15p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조의2제1항. 학교폭력예방의 날 지정ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual15s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 피해학생의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제16조제3항. 피해학생의 보호 중 ‘7일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제1항. 가해학생에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제9항. 가해학생에 대한 조치 중 ‘14일 이내’. -/
abbrev bound17p9 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조의5. 재판기간에 관한 규정 중 ‘90일 이내’. -/
abbrev bound17s5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조의5. 재판기간에 관한 규정 중 ‘60일 이내’. -/
abbrev bound17s5n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조의4제2항. 정보통신망의 이용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의5제2항. 학생보호인력의 배치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SchoolViolence
