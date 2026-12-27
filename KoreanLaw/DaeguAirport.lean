import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대구경북통합신공항 건설을 위한 특별법 -/

namespace KoreanLaw.DaeguAirport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대구경북통합신공항» : LegalTerm .daeguAirport :=
  ⟨"대구경북통합신공항", "제2조제1호", "“대구경북통합신공항”(이하 “통합신공항”이라 한다)이란 「군 공항 이전 및 지원에 관한 특별법」 제2조제1호에 따른 대구 군 공항(이하 “군 공항”이라 한다) 및 「공항시설법」 제2조제3호에 따라 지정ㆍ고시된 대구국제공항을 이전하여 건설되는 공항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통합신공항 건설사업» : LegalTerm .daeguAirport :=
  ⟨"통합신공항 건설사업", "제2조제2호", "“통합신공항 건설사업”이란 통합신공항 건설을 위한 다음 각 목의 사업을 말한다.\n가. 「군 공항 이전 및 지원에 관한 특별법」에 따른 군 공항 이전사업(이하 “군 공항 이전사업”이라 한다) 및 「공항시설법」 제2조제7호에 따른 공항시설의 건설에 관한 사업\n나. 공항개발에 따라 필요한 접근교통수단 등 기반시설의 건설, 공항이용객 및 항공관련업무 종사자 등을 위한 편의시설ㆍ항공화물유통시설ㆍ정보통신시설 등 공항의 업무와 관련된 시설의 조성\n다. 항공 관련 업무 종사자와 통합신공항 건설에 따라 주거지를 상실하는 자 등을 위한 주거시설과 이에 수반한 생활 편익시설 등의 조성"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«종전부지» : LegalTerm .daeguAirport :=
  ⟨"종전부지", "제2조제3호", "“종전부지”란 군 공항과 대구국제공항이 설치되어 있는 기존의 부지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«종전부지 주변지역» : LegalTerm .daeguAirport :=
  ⟨"종전부지 주변지역", "제2조제4호", "“종전부지 주변지역”이란 종전부지와 맞닿은 지역으로서 종전부지 개발로 인하여 영향을 받을 수 있는 지역 중 계획적인 관리가 필요하다고 인정되어 대통령령에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«종전부지 개발사업» : LegalTerm .daeguAirport :=
  ⟨"종전부지 개발사업", "제2조제5호", "“종전부지 개발사업”이란 종전부지를 이용하여 관광시설ㆍ상업시설ㆍ첨단산업시설ㆍ주거시설 등이 복합된 도시로 개발하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종전부지 지방자치단체» : LegalTerm .daeguAirport :=
  ⟨"종전부지 지방자치단체", "제2조제6호", "“종전부지 지방자치단체”란 군 공항 및 대구국제공항이 위치한 대구광역시를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«통합신공항 이전주변지역» : LegalTerm .daeguAirport :=
  ⟨"통합신공항 이전주변지역", "제2조제7호", "“통합신공항 이전주변지역”(이하 “이전주변지역”이라 한다)이란 통합신공항이 건설되는 대구광역시 군위군 및 경상북도 의성군 지역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«이전주변지역 지원사업» : LegalTerm .daeguAirport :=
  ⟨"이전주변지역 지원사업", "제2조제8호", "“이전주변지역 지원사업”이란 「군 공항 이전 및 지원에 관한 특별법」 제11조에 따라 국방부장관과 종전부지 지방자치단체의 장이 지원계획을 수립하여 시행하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조. 제32조제1항 보고ㆍ검사 관련 벌금. -/
abbrev obstruction (coveredProcedure refusal obstructionOfInspectionOrReport falseReport evasion
    fine : Prop) (won : Nat) : Prop :=
  coveredProcedure ∧ (refusal ∨ obstructionOfInspectionOrReport ∨ falseReport ∨ evasion) → fine ∧ won ≤ 5000000

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조. 종전부지 개발사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 민간자본 유치사업의 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1호. 시정명령 등 중 ‘1년 이내’. -/
abbrev bound33i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항. 허가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제37조. 명령 등의 위반 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 명령 등의 위반 죄 중 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조. 명령 등의 위반 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 통합신공항 건설사업에 따른 시설의 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 통합신공항 건설사업에 따른 시설의 불법 사용 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조. 업무방해 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제40조. 제지ㆍ퇴거명령에 대한 불이행의 죄 중 ‘20만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.DaeguAirport
