import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자조달의 이용 및 촉진에 관한 법률 -/

namespace KoreanLaw.ElectronicProcurement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수요기관» : LegalTerm .electronicProcurement :=
  ⟨"수요기관", "제2조제1호", "“수요기관”이란 국가기관ㆍ지방자치단체 및 대통령령으로 정하는 공공단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«계약담당자» : LegalTerm .electronicProcurement :=
  ⟨"계약담당자", "제2조제2호", "“계약담당자”란 관계 법령에 따라 수요기관의 계약사무 처리를 위임 또는 위탁받은 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조달업무» : LegalTerm .electronicProcurement :=
  ⟨"조달업무", "제2조제3호", "“조달업무”란 수요기관의 장에게 필요한 물자 또는 용역의 구매ㆍ공급에 관한 업무 및 시설공사 계약에 관한 업무를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가종합전자조달시스템» : LegalTerm .electronicProcurement :=
  ⟨"국가종합전자조달시스템", "제2조제4호", "“국가종합전자조달시스템”이란 제12조에 따라 조달청장이 조달업무를 전자적으로 처리하기 위하여 구축ㆍ운용하는 정보시스템을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전자조달» : LegalTerm .electronicProcurement :=
  ⟨"전자조달", "제2조제5호", "“전자조달”이란 국가종합전자조달시스템을 이용 또는 활용하여 조달업무를 전자적으로 처리하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전자조달이용자» : LegalTerm .electronicProcurement :=
  ⟨"전자조달이용자", "제2조제6호", "“전자조달이용자”란 제17조에 따라 국가종합전자조달시스템에 이용자등록을 한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 전자조달시스템의 구축ㆍ운용 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 수요기관 외의 자의 전자조달시스템 이용 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 지원센터의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 지원센터의 지정 취소 중 ‘6개월 이내’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2호. 지원센터의 지정 취소 중 ‘2년 이상’. -/
abbrev bound24i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조제1항. 전자조달시스템의 이용수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제27조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ElectronicProcurement
