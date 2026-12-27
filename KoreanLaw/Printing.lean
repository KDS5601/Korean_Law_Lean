import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인쇄문화산업 진흥법 -/

namespace KoreanLaw.Printing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인쇄» : LegalTerm .printing :=
  ⟨"인쇄", "제2조제1호", "“인쇄”는 인쇄기 또는 컴퓨터 등 전자장치를 이용하여 문자ㆍ사진ㆍ그림 등의 정보를 종이ㆍ천ㆍ합성수지 또는 전자적 매체(유형물인 매체에 한한다) 등에 실어 복제ㆍ생산하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인쇄물» : LegalTerm .printing :=
  ⟨"인쇄물", "제2조제2호", "“인쇄물”은 인쇄에 의하여 보고 읽을 수 있도록 복제ㆍ생산된 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인쇄사» : LegalTerm .printing :=
  ⟨"인쇄사", "제2조제3호", "“인쇄사”는 인쇄를 업으로 하는 인적ㆍ물적 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«인쇄문화산업» : LegalTerm .printing :=
  ⟨"인쇄문화산업", "제2조제4호", "“인쇄문화산업”은 인쇄산업 및 이와 밀접히 연관된 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«인쇄문화산업단지» : LegalTerm .printing :=
  ⟨"인쇄문화산업단지", "제2조제5호", "“인쇄문화산업단지”는 인쇄사, 대학, 연구소, 단체, 개인 등이 공동으로 인쇄문화의 향상ㆍ발전을 위하여 인쇄물의 공동제작, 정보교환, 기술훈련 및 연구개발 등을 할 수 있도록 조성한 토지ㆍ건물ㆍ시설의 집합체로서 「문화산업진흥 기본법」 제24조에 따라 조성된 문화산업단지를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 인쇄문화산업진흥계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 인쇄문화산업진흥계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 인쇄문화산업진흥계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제13조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.Printing
