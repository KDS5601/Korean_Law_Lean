import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기공사공제조합법 -/

namespace KoreanLaw.ElectricalMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합원» : LegalTerm .electricalMutual :=
  ⟨"조합원", "제2조제1호", "“조합원”이란 「전기공사업법」 제2조제3호에 따른 공사업자로서 전기공사공제조합(이하 “조합”이라 한다)에 출자한 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공사» : LegalTerm .electricalMutual :=
  ⟨"공사", "제2조제2호", "“공사”(工事)란 「전기공사업법」에 따른 전기공사와 대통령령으로 정하는 공사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보증» : LegalTerm .electricalMutual :=
  ⟨"보증", "제2조제3호", "“보증”이란 조합원이 채무를 이행하지 아니하는 경우 조합원을 갈음하여 조합이 그 채무를 이행할 것을 부담하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 조합의 성립 시점. 주사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 출자 및 조합원의 책임 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제12조제1항. 조합의 지분 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 조합원의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 총회의 의결사항 및 의결정족수 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제3항. 총회의 의결사항 및 의결정족수 중 ‘3분의 2 이상’. -/
abbrev ratio18p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제21조제2항. 임원 중 ‘3명 이내’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제22조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제1항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio28p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제28조제2항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제30조제1항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제30조제3항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound30p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제34조제1항. 이익준비금 등의 적립 중 ‘100분의 10 이상’. -/
abbrev ratio34p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제51조. 벌칙 중 ‘5년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제54조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectricalMutual
