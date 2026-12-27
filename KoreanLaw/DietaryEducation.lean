import KoreanLaw.Core

/-! 식생활교육지원법 -/

namespace KoreanLaw.DietaryEducation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조제1항. 식생활 교육 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제1항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제2항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle16p2 (years : Nat) : Prop :=
  years = 5

/-- 제17조제1항. 식생활 교육의 평가 등 중 ‘5년마다’. -/
abbrev cycle17p1 (years : Nat) : Prop :=
  years = 5

/-- 제18조제3항. 국가 식생활 교육 위원회 중 ‘25명 이내’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제19조제2항. 공공기관에 대한 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제2항. 시ㆍ도 및 시ㆍ군ㆍ구 식생활 교육 위원회 중 ‘20명 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제25조의2제5항. 식생활교육지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의2제5항제3호. 식생활교육지원센터의 지정 등 중 ‘3개월 이상’. -/
abbrev bound25s2p5i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 각 호의 결합(모두). -/
abbrev allItems26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 ‘2회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제1항. 우수체험공간 등의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항제2호. 우수체험공간 등의 지정취소 중 ‘1년 이상’. -/
abbrev bound27p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.DietaryEducation
