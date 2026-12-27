import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전쟁기념사업회법 -/

namespace KoreanLaw.WarMemorial

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제2항. 정의 선언. -/
def «정의».«기념관 자료» : LegalTerm .warMemorial :=
  ⟨"기념관 자료", "제5조제2항", "제1항제2호 및 제3호에서 \"기념관 자료\"란 전쟁의 실상을 실증하기 위하여 기념사업회가 수집ㆍ보존ㆍ관리 및 전시하는 자료로서 실증적ㆍ역사적 가치가 있는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 기념사업회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제9조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제5항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio10p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제17조제2항. 사업계획 집행 실적 및 결산의 보고 중 ‘60일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 60

end KoreanLaw.WarMemorial
