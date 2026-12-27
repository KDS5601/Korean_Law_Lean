import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만기술산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.PortTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«항만장비» : LegalTerm .portTechnology :=
  ⟨"항만장비", "제2조제1항제1호", "“항만장비”란 항만 내에서 화물의 이동ㆍ보관ㆍ하역을 위하여 필요한 설비 또는 장치로서 해양수산부령으로 정하는 설비 또는 장치를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«항만기술산업» : LegalTerm .portTechnology :=
  ⟨"항만기술산업", "제2조제1항제2호", "“항만기술산업”이란 항만장비와 이를 위한 정보통신시스템의 개발ㆍ제작ㆍ생산ㆍ유통ㆍ운영ㆍ유지 및 관리 등과 관련된 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«항만기술산업사업자» : LegalTerm .portTechnology :=
  ⟨"항만기술산업사업자", "제2조제1항제3호", "“항만기술산업사업자”란 항만기술산업과 관련된 사업을 영위하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .portTechnology :=
  ⟨"사업자단체", "제16조제1항", .optional, "항만기술산업사업자는 항만기술산업의 육성을 위하여 해양수산부장관의 인가를 받아 사업자단체(이하 “사업자단체”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 항만기술산업육성계획 등의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 항만기술산업육성계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 항만기술산업육성계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 항만기술산업육성계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 실태조사 및 통계 작성ㆍ관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제4항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound9p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound9p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제4항. 항만기술산업 전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 항만기술산업 전문기관 중 ‘6개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제2항. 항만기술산업 시범사업구역의 지정 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.PortTechnology
