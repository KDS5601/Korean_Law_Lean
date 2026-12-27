import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업 스마트제조혁신 촉진에 관한 법률 -/

namespace KoreanLaw.SmartManufacturing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .smartManufacturing :=
  ⟨"중소기업", "제2조제1호", "“중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«스마트제조혁신» : LegalTerm .smartManufacturing :=
  ⟨"스마트제조혁신", "제2조제2호", "“스마트제조혁신”이란 중소기업의 제조경쟁력 향상을 위하여 정보통신기술, 인공지능 등을 융합하여 제품개발, 제조공정, 유통관리, 기업경영방식 등을 개선하는 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제조데이터» : LegalTerm .smartManufacturing :=
  ⟨"제조데이터", "제2조제3호", "“제조데이터”란 제품의 기획ㆍ설계ㆍ제조 등 제조과정과 제품의 유통, 마케팅, 유지ㆍ관리 등의 과정에서 기업이 생산, 보유, 활용하는 데이터를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«스마트공장» : LegalTerm .smartManufacturing :=
  ⟨"스마트공장", "제2조제4호", "“스마트공장”이란 제조데이터에 기반하여 제품의 제조과정을 제어하고 개선하여 나가는 지능형 공장 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제조데이터 플랫폼» : LegalTerm .smartManufacturing :=
  ⟨"제조데이터 플랫폼", "제2조제5호", "“제조데이터 플랫폼”이란 제조데이터의 생산ㆍ수집, 가공ㆍ분석, 공유ㆍ유통 등의 업무를 수행하기 위한 데이터베이스 및 시스템을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«디지털 클러스터» : LegalTerm .smartManufacturing :=
  ⟨"디지털 클러스터", "제2조제6호", "“디지털 클러스터”란 가치사슬이 밀접하거나 공통의 목적 또는 이해관계를 갖는 기업 등이 상호연계와 협력을 위하여 업종과 지역의 구분 없이 디지털 기술을 활용하여 형성한 협업체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«스마트공장 설비등의 공급기업» : LegalTerm .smartManufacturing :=
  ⟨"스마트공장 설비등의 공급기업", "제2조제7호", "“스마트공장 설비등의 공급기업”이란 스마트공장의 구축 및 운영에 필요한 설비, 소프트웨어 및 서비스 등을 공급하는 기업(이하 “공급기업”이라 한다)을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .smartManufacturing :=
  ⟨"공공기관", "제2조제8호", "“공공기관”이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n나. 「지방공기업법」에 따른 지방공사 및 지방공단\n다. 특별법에 따라 설립된 특수법인\n라. 그 밖에 대통령령으로 정하는 법인ㆍ기관 및 단체"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제2항. 검사 일시·목적·내용의 사전 고지 및 예외. -/
abbrev inspection (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ leadDays ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제4항. 추진기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제4항. 추진기관 지정 등 중 ‘6개월 이내’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제4항. 전문기관 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제4항. 전문기관 지정 중 ‘6개월 이내’. -/
abbrev bound14p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제2항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제30조. 자료요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 지원사업 참여 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 지원사업 참여 제한 중 ‘5년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SmartManufacturing
