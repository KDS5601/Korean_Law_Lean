import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 서예진흥에 관한 법률 -/

namespace KoreanLaw.Calligraphy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«서예» : LegalTerm .calligraphy :=
  ⟨"서예", "제2조제1호", "“서예”란 문자를 중심으로 종이와 붓, 먹 등을 이용하여 미적 아름다움을 표현하는 시각예술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«서예교육» : LegalTerm .calligraphy :=
  ⟨"서예교육", "제2조제2호", "“서예교육”이란 학교와 사회에서 서예를 가르치고, 이를 통하여 올바른 인성을 기르는 것을 목적으로 하는 교육을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조제4항. 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제4항. 서예교육 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항제2호. 서예교육 전문인력의 양성 등 중 ‘1년 이상’. -/
abbrev bound7p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제2항. 서예 진흥을 위한 법인ㆍ단체의 지원 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Calligraphy
