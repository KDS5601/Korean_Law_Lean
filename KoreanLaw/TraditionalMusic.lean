import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국악진흥법 -/

namespace KoreanLaw.TraditionalMusic

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국악» : LegalTerm .traditionalMusic :=
  ⟨"국악", "제2조제1호", "“국악”이란 우리 민족의 고유한 예술적 표현 활동인 전통음악, 전통무용, 전통연희(演戱) 등과 이를 재해석ㆍ재창작한 공연예술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국악문화산업» : LegalTerm .traditionalMusic :=
  ⟨"국악문화산업", "제2조제2호", "“국악문화산업”이란 국악과 관련 있는 문화상품(국악을 이용하여 경제적 부가가치를 창출하는 유ㆍ무형의 재화ㆍ서비스 및 그의 복합체를 말한다)의 기획ㆍ개발ㆍ제작ㆍ생산ㆍ유통ㆍ소비 등과 이에 관련된 서비스를 하는 산업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획 및 시행계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 및 시행계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 및 시행계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제3항. 기본계획 및 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 기본계획 및 시행계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제3항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound11p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제3항. 지원기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.TraditionalMusic
