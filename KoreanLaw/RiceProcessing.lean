import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 쌀가공산업 육성 및 쌀 이용 촉진에 관한 법률 -/

namespace KoreanLaw.RiceProcessing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«쌀가공품» : LegalTerm .riceProcessing :=
  ⟨"쌀가공품", "제2조제1호", "“쌀가공품”이란 쌀(벼ㆍ현미와 그 도정과정에서 발생한 부산물을 포함한다)을 원료 또는 재료로 하여 가공한 식품 또는 제품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«쌀가공업» : LegalTerm .riceProcessing :=
  ⟨"쌀가공업", "제2조제2호", "“쌀가공업”이란 쌀가공품을 제조하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«쌀가공업자» : LegalTerm .riceProcessing :=
  ⟨"쌀가공업자", "제2조제3호", "“쌀가공업자”란 쌀가공업을 영위하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«쌀가공산업» : LegalTerm .riceProcessing :=
  ⟨"쌀가공산업", "제2조제4호", "“쌀가공산업”이란 쌀가공품을 제조, 포장, 보관, 수송 또는 판매하는 사업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«쌀가공사업자» : LegalTerm .riceProcessing :=
  ⟨"쌀가공사업자", "제2조제5호", "“쌀가공사업자”란 쌀가공산업을 영위하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제16조제3항. 통계조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.RiceProcessing
