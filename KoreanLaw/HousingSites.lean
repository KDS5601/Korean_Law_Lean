import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 택지개발촉진법 -/

namespace KoreanLaw.HousingSites

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«택지» : LegalTerm .housingSites :=
  ⟨"택지", "제2조제1호", "“택지”란 이 법에서 정하는 바에 따라 개발ㆍ공급되는 주택건설용지 및 공공시설용지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공시설용지» : LegalTerm .housingSites :=
  ⟨"공공시설용지", "제2조제2호", "“공공시설용지”란 「국토의 계획 및 이용에 관한 법률」 제2조제6호에서 정하는 기반시설과 대통령령으로 정하는 시설을 설치하기 위한 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«택지개발지구» : LegalTerm .housingSites :=
  ⟨"택지개발지구", "제2조제3호", "“택지개발지구”란 택지개발사업을 시행하기 위하여 「국토의 계획 및 이용에 관한 법률」에 따른 도시지역과 그 주변지역 중 제3조에 따라 국토교통부장관 또는 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “지정권자”라 한다)가 지정ㆍ고시하는 지구를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«택지개발사업» : LegalTerm .housingSites :=
  ⟨"택지개발사업", "제2조제4호", "“택지개발사업”이란 일단(一團)의 토지를 활용하여 주택건설 및 주거생활이 가능한 택지를 조성하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«간선시설» : LegalTerm .housingSites :=
  ⟨"간선시설", "제2조제5호", "“간선시설”(幹線施設)이란 「주택법」 제2조제17호에서 정하는 시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제3항. 시행자에 대한 조사계획 사전 통지와 긴급성·조사목적 달성 불가 예외. -/
abbrev notice (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ 7 ≤ leadDays

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 택지개발지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제5항. 택지개발지구의 지정 등 중 ‘3년 이내’. -/
abbrev bound3p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항제5호. 택지개발사업의 시행자 등 중 ‘100분의 50 미만’. -/
abbrev ratio7p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제12조제5항. 토지수용 중 ‘100분의 30 이상’. -/
abbrev ratio12p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제12조제5항. 토지수용 중 ‘100분의 80 미만’. -/
abbrev ratio12p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 80 * base

/-- 제13조제1항. 환매권 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제3항. 국유지ㆍ공유지의 처분 제한 등 중 ‘60일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조. 행정심판 중 ‘1개월 이내’. -/
abbrev bound27 (months : Nat) : Prop :=
  months ≤ 1

/-- 제27조. 행정심판 중 ‘3개월 이내’. -/
abbrev bound27n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound31s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount31s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 중 ‘1년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HousingSites
