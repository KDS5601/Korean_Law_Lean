import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 심뇌혈관질환의 예방 및 관리에 관한 법률 -/

namespace KoreanLaw.Cardiovascular

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«심뇌혈관질환» : LegalTerm .cardiovascular :=
  ⟨"심뇌혈관질환", "제2조제1호", "“심뇌혈관질환”이란 심혈관질환, 뇌혈관질환 또는 그 선행 질환으로서 다음 각 목의 어느 하나에 해당하는 질환을 말한다.\n가. 심근경색 등 심혈관질환\n나. 심장정지\n다. 뇌졸중 등 뇌혈관질환\n라. 고혈압\n마. 당뇨병\n바. 이상지질혈증\n사. 삭제"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«심뇌혈관질환관리» : LegalTerm .cardiovascular :=
  ⟨"심뇌혈관질환관리", "제2조제2호", "“심뇌혈관질환관리”란 심뇌혈관질환의 예방, 진료, 재활 및 연구 등의 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«심뇌혈관질환센터» : LegalTerm .cardiovascular :=
  ⟨"심뇌혈관질환센터", "제2조제3호", "“심뇌혈관질환센터”란 「의료법」 제3조에 따른 의료기관 중에서 이 법에 따라 지정된 중앙심뇌혈관질환센터, 권역심뇌혈관질환센터, 지역심뇌혈관질환센터를 말한다."⟩

/-- 제5조. 설치 선언. -/
def «설치».«심뇌혈관질환관리위원회» : Institution .cardiovascular :=
  ⟨"심뇌혈관질환관리위원회", "제5조", .required, "종합계획의 수립 등 심뇌혈관질환관리에 관한 중요사항을 심의하기 위하여 보건복지부장관 소속으로 심뇌혈관질환관리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .cardiovascular :=
  ⟨"전문위원회", "제6조제3항", .optional, "위원회는 위원회의 업무를 전문적으로 수행하기 위하여 필요하다고 인정하는 경우에는 심뇌혈관질환의 세부 분야별로 전문위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 심뇌혈관질환관리종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 심뇌혈관질환관리종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 심뇌혈관질환관리종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제5항. 심뇌혈관질환관리종합계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 위원회의 구성 중 ‘15인 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 심뇌혈관질환조사통계사업 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 권역심뇌혈관질환센터 및 지역심뇌혈관질환센터의 지정 등 중 ‘3년마다’. -/
abbrev cycle13p3 (years : Nat) : Prop :=
  years = 3

/-- 제13조제5항. 권역심뇌혈관질환센터 및 지역심뇌혈관질환센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조. 비용의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조. 벌칙 중 ‘3년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.Cardiovascular
