import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중재산업 진흥에 관한 법률 -/

namespace KoreanLaw.ArbitrationIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중재» : LegalTerm .arbitrationIndustry :=
  ⟨"중재", "제2조제1호", "“중재”란 「중재법」 제3조제1호에 따른 중재를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중재산업» : LegalTerm .arbitrationIndustry :=
  ⟨"중재산업", "제2조제2호", "“중재산업”이란 중재의 유치 및 심리(審理) 등에 필요한 분쟁해결시설, 서비스 등과 관련된 각종 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«분쟁해결시설» : LegalTerm .arbitrationIndustry :=
  ⟨"분쟁해결시설", "제2조제3호", "“분쟁해결시설”이란 중재를 비롯하여 분쟁 해결을 위한 각종 심리의 진행, 중재 유치 및 교육 등에 필요한 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중재산업 진흥기반» : LegalTerm .arbitrationIndustry :=
  ⟨"중재산업 진흥기반", "제2조제4호", "“중재산업 진흥기반”이란 대한민국에서의 중재산업의 활성화를 지원하고 촉진하는 분쟁해결시설, 전문 인력, 법령, 제도, 연구, 홍보 등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 중재산업 진흥 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 중재산업 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제4항. 중재 전문 인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항제3호. 중재 전문 인력의 양성 중 ‘1년 이상’. -/
abbrev bound6p4i3 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.ArbitrationIndustry
