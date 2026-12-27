import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 울산과학기술원법 -/

namespace KoreanLaw.Unist

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제9조의2제1항. 설치 선언. -/
def «설치».«교원인사위원회» : Institution .unist :=
  ⟨"교원인사위원회", "제9조의2제1항", .required, "울산과기원의 교원 임용 등 인사에 관한 중요사항을 심의하기 위하여 교원인사위원회(이하 “교원인사위원회”라 한다)를 둔다. 이 경우 과학영재학교에는 과학영재학교 교원인사위원회(이하 “과학영재학교 교원인사위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 울산과기원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제28조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
울산과기원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 임원 중 ‘15인 이하’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조의2제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle8s2p2 (years : Nat) : Prop :=
  years = 3

/-- 제8조의2제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 교원의 임면 중 ‘15일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제7항. 교원의 임면 중 ‘30일 이내’. -/
abbrev bound9p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2제1항제5호. 평의원회 중 ‘3분의 1 이상’. -/
abbrev ratio16s2p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제16조의2제2항. 평의원회 중 ‘11명 이상’. -/
abbrev bound16s2p2 (people : Nat) : Prop :=
  people ≥ 11

/-- 제17조제3항. 기금의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제3항. 사업계획서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Unist
