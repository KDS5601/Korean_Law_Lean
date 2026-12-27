import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정사법 -/

namespace KoreanLaw.AdministrativeAgents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«행정사자격심의위원회» : Institution .administrativeAgents :=
  ⟨"행정사자격심의위원회", "제7조제1항", .optional, "행정사 자격의 취득과 관련된 다음 각 호의 사항을 심의하기 위하여 행정안전부에 행정사자격심의위원회를 둘 수 있다.\n1. 행정사 자격시험 과목 등 시험에 관한 사항\n2. 행정사 자격시험 선발 인원의 결정에 관한 사항\n3. 행정사 자격시험의 일부면제 대상자의 요건에 관한 사항\n4. 그 밖에 행정사 자격의 취득과 관련한 중요 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제1항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제2호. 시험의 일부 면제 중 ‘5년 이상’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제1항제3호. 시험의 일부 면제 중 ‘3년 이상’. -/
abbrev bound9p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제2항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제2항제3호. 시험의 일부 면제 중 ‘7년 이상’. -/
abbrev bound9p2i3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제2항제4호. 시험의 일부 면제 중 ‘5년 이상’. -/
abbrev bound9p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제3항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 업무신고의 수리 거부 중 ‘3개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제2항. 사무소의 설치 등 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제2항. 사무소의 설치 등 중 ‘1명 이상’. -/
abbrev bound14p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조제3항. 사무소의 설치 등 중 ‘10일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제2항. 휴업신고 중 ‘15일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조의2. 행정사법인의 설립 중 ‘3명 이상’. -/
abbrev bound25s2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제25조의5제1항. 행정사법인의 사무소 등 중 ‘1명 이상’. -/
abbrev bound25s5p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제25조의6제6항. 행정사법인의 소속행정사 등 중 ‘6개월 이내’. -/
abbrev bound25s6p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조의10. 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의10제2호. 설립인가의 취소 중 ‘6개월 이내’. -/
abbrev bound25s10i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항. 행정사회의 정관 중 각 호의 결합(모두). -/
abbrev allItems27p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제30조제1항. 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조의2. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle35s2 (years : Nat) : Prop :=
  years = 2

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제3항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AdministrativeAgents
