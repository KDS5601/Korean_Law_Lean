import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소비자생활협동조합법 -/

namespace KoreanLaw.ConsumerCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .consumerCooperatives :=
  ⟨"조합", "제2조제1호", "\"조합\"이란 제1조의 목적을 달성하기 위하여 이 법에 따라 설립된 소비자생활협동조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연합회» : LegalTerm .consumerCooperatives :=
  ⟨"연합회", "제2조제2호", "\"연합회\"란 조합의 공동이익을 도모하기 위하여 이 법에 따라 설립된 소비자생활협동조합 연합회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전국연합회» : LegalTerm .consumerCooperatives :=
  ⟨"전국연합회", "제2조제3호", "\"전국연합회\"란 조합과 연합회의 공동이익을 도모하기 위하여 이 법에 따라 설립된 소비자생활협동조합 전국연합회를 말한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .consumerCooperatives :=
  ⟨"선거관리위원회", "제34조제1항", .optional, "조합은 임원 및 대의원선거를 공정하게 관리하기 위하여 선거관리위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 기본원칙 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제9조의2. 조합에 관한 정책 수립 중 ‘3년마다’. -/
abbrev cycle9s2 (years : Nat) : Prop :=
  years = 3

/-- 제18조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 설립인가 등 중 ‘30인 이상’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≥ 30

/-- 제21조제2항. 설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio21p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제1항. 설립등기 중 ‘3개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제4항. 총회 중 ‘매년’의 주기. -/
abbrev annual25p4 (years : Nat) : Prop :=
  years = 1

/-- 제27조제2항. 총회의 의사정족수ㆍ의결정족수 및 의결권의 행사 중 ‘3분의 2 이상’. -/
abbrev ratio27p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제2항. 총회의 의사정족수ㆍ의결정족수 및 의결권의 행사 중 ‘3분의 2 이상’. -/
abbrev ratio27p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제28조. 총회의 특별 의결사항 중 ‘3분의 2 이상’. -/
abbrev ratio28 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제29조. 총회의 의사록 중 ‘3인 이상’. -/
abbrev bound29 (people : Nat) : Prop :=
  people ≥ 3

/-- 제31조제1항. 임원 중 ‘7명 이상 20명 이하’. -/
abbrev bound31p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 20

/-- 제33조제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제6항. 임원의 책임 등 중 ‘5분의 1 이상’. -/
abbrev ratio35p6 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제37조제1항. 감사의 직무 중 ‘1회 이상’. -/
abbrev bound37p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제39조제1항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio39p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제39조제3항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio39p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제40조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제40조제1항제8호. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount40p1i8 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제48조제1항. 사업계획ㆍ예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound48p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조의2제1항. 보건ㆍ의료조합의 경영공시 중 ‘4개월 이내’. -/
abbrev bound48s2p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제49조제1항. 적립금 중 ‘100분의 10 이상’. -/
abbrev ratio49p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제50조제2항제1호. 손실금의 보전과 잉여금의 배당 중 ‘100분의 50 이상’. -/
abbrev ratio50p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제53조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제2항. 해산 중 ‘2주 이내’. -/
abbrev bound53p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제54조제1항. 해산의 등기 중 ‘1개월 이내’. -/
abbrev bound54p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제55조제4항. 청산인 중 ‘2회 이상’. -/
abbrev bound55p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제55조제4항. 청산인 중 ‘3분의 2 이상’. -/
abbrev ratio55p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio60p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제62조제3항. 총회 중 ‘1인 이상’. -/
abbrev bound62p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제63조제1항. 임원 중 ‘7명 이상 30명 이하’. -/
abbrev bound63p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 30

/-- 제63조제1항. 임원 중 ‘2명 이상’. -/
abbrev bound63p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제63조제2항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제2항제2호. 임원 중 ‘5분의 1 이하’. -/
abbrev ratio63p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제63조제2항제2호. 임원 중 ‘2분의 1 이하’. -/
abbrev ratio63p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제72조제2항. 설립인가 등 중 ‘2분의 1 이상’. -/
abbrev ratio72p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제72조제3항. 설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio72p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제74조제3항. 총회 중 ‘1인 이상’. -/
abbrev bound74p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제75조제1항. 임원 중 ‘7명 이상 30명 이하’. -/
abbrev bound75p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 30

/-- 제75조제1항. 임원 중 ‘2명 이상’. -/
abbrev bound75p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제75조제2항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제2항제3호. 임원 중 ‘5분의 1 이하’. -/
abbrev ratio75p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제75조제2항제3호. 임원 중 ‘2분의 1 이하’. -/
abbrev ratio75p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제81조제3항. 감독 및 권한 등의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제1항. 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제82조제1항제4호. 설립인가의 취소 중 ‘1년 이내’. -/
abbrev bound82p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제82조제1항제4호. 설립인가의 취소 중 ‘1년 이상’. -/
abbrev bound82p1i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제85조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound85p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제85조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount85p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제85조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제85조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound85p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount85p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제86조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound86p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제86조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제86조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound86p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제86조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조제3항. 벌칙 중 ‘300만원 이상’(원 단위). -/
abbrev amount86p3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제86조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount86p3n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제87조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare87 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제88조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount88p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제88조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount88p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제88조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p3 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제88조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount88p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ConsumerCooperatives
