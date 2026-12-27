import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가덕도신공항 건설을 위한 특별법 -/

namespace KoreanLaw.GadeokAirport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가덕도신공항» : LegalTerm .gadeokAirport :=
  ⟨"가덕도신공항", "제2조제1호", "“가덕도신공항”이란 부산광역시 강서구 가덕도 일원에 건설되는 「공항시설법」 제2조제3호에 따른 공항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신공항건설사업» : LegalTerm .gadeokAirport :=
  ⟨"신공항건설사업", "제2조제2호", "“신공항건설사업”이란 가덕도신공항 건설을 위한 다음 각 목의 사업을 말한다.\n가. 「공항시설법」 제2조제7호에 따른 공항시설의 건설에 관한 사업\n나. 공항개발에 따라 필요한 접근교통수단 및 항만시설 등 기반시설의 건설에 관한 사업\n다. 항공 관련 업무 종사자와 신공항 건설사업에 따라 주거지를 상실하는 자 등을 위한 주거시설, 생활편익시설 및 이와 관련된 부대시설의 건설에 관한 사업\n라. 신공항건설예정지역의 조성을 위한 공유수면의 매립\n마. 그 밖에 신공항 건설과 관련한 시설의 조성 등 대통령령으로 정하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신공항건설예정지역» : LegalTerm .gadeokAirport :=
  ⟨"신공항건설예정지역", "제2조제3호", "“신공항건설예정지역”이란 제8조에 따라 국토교통부장관이 가덕도신공항 건설에 관한 기본계획으로 고시한 지역을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제7항. 고시한 기본계획의 관계 광역시장·도지사 송부 및 일반 공람기간. -/
abbrev publicReview (announced forwarded publicAccess : Prop) (days : Nat) : Prop :=
  announced → forwarded ∧ publicAccess ∧ days ≥ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 가덕도신공항 건설에 관한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제7항. 가덕도신공항 건설에 관한 기본계획의 수립 중 ‘14일 이상’. -/
abbrev bound8p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제2항. 실시계획의 수립ㆍ승인 등 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제17조제2항. 민간자본유치사업의 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1호. 시정명령 등 중 ‘1년 이내’. -/
abbrev bound22i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 허가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제26조. 명령 등의 위반 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 명령 등의 위반 죄 중 ‘1년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조. 명령 등의 위반 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 신공항건설사업에 따른 시설의 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 신공항건설사업에 따른 시설의 불법 사용 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조. 업무방해 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제29조. 제지ㆍ퇴거명령에 대한 불이행의 죄 중 ‘20만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.GadeokAirport
