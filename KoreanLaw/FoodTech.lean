import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 푸드테크산업 육성에 관한 법률 -/

namespace KoreanLaw.FoodTech

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«푸드테크» : LegalTerm .foodTech :=
  ⟨"푸드테크", "제2조제1호", "“푸드테크”란 「식품안전기본법」 제2조제1호에 따른 식품과 관련된 제조ㆍ유통, 외식 서비스 등에 이용되는 첨단ㆍ혁신기술로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«푸드테크산업» : LegalTerm .foodTech :=
  ⟨"푸드테크산업", "제2조제2호", "“푸드테크산업”이란 푸드테크를 활용하거나 푸드테크와 관련된 소재ㆍ부품ㆍ장비ㆍ소프트웨어 등을 개발ㆍ생산 또는 유통하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«푸드테크 혁신클러스터» : LegalTerm .foodTech :=
  ⟨"푸드테크 혁신클러스터", "제2조제3호", "“푸드테크 혁신클러스터”란 지역 단위 푸드테크산업 생태계 조성을 위하여 푸드테크 기업, 대학ㆍ연구기관, 중소식품업체 등이 상호연계와 협력을 하는 협업체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획 등의 수립 및 시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제6조제3항. 실태조사 및 통계의 작성. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 등의 수립 및 시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 등의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제3항. 기본계획 등의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 기본계획 등의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 실태조사 및 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 푸드테크사업자의 신고 등 중 ‘30일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제3항. 전담기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제15조제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound15p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 규제개선 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FoodTech
