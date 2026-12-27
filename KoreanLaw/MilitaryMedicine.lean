import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군보건의료에 관한 법률 -/

namespace KoreanLaw.MilitaryMedicine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군인등» : LegalTerm .militaryMedicine :=
  ⟨"군인등", "제2조제1호", "“군인등”이란 「군인사법」 제2조에 따른 군인 및 「군무원인사법」에 따른 군무원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군보건의료» : LegalTerm .militaryMedicine :=
  ⟨"군보건의료", "제2조제2호", "“군보건의료”란 군인등의 건강을 보호ㆍ증진하기 위하여 국가ㆍ지방자치단체ㆍ보건의료기관ㆍ군보건의료기관 또는 군보건의료인 등이 행하는 모든 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«군보건의료인» : LegalTerm .militaryMedicine :=
  ⟨"군보건의료인", "제2조제3호", "“군보건의료인”이란 관계 법령에서 정하는 바에 따라 자격ㆍ면허 등을 취득하거나 군보건의료기관에서 각종 보건의료 행위를 하도록 허용된 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«군보건의료기관» : LegalTerm .militaryMedicine :=
  ⟨"군보건의료기관", "제2조제4호", "“군보건의료기관”이란 군병원, 의무대 등 국방부 및 육군ㆍ해군ㆍ공군 소속의 보건의료기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«군감염병환자등» : LegalTerm .militaryMedicine :=
  ⟨"군감염병환자등", "제2조제5호", "“군감염병환자등”이란 「감염병의 예방 및 관리에 관한 법률」 제2조제13호부터 제15호까지에 따른 감염병환자, 감염병의사환자 또는 병원체보유자인 군인등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«군감염병의심자» : LegalTerm .militaryMedicine :=
  ⟨"군감염병의심자", "제2조제6호", "“군감염병의심자”란 「감염병의 예방 및 관리에 관한 법률」 제2조제15호의2에 따른 감염병의심자인 군인등을 말한다."⟩

/-- 제7조. 설치 선언. -/
def «설치».«군보건의료발전추진위원회» : Institution .militaryMedicine :=
  ⟨"군보건의료발전추진위원회", "제7조", .required, "군보건의료에 관하여 다음 각 호의 사항을 심의하기 위하여 국방부에 군보건의료발전추진위원회(이하 “위원회”라 한다)를 둔다.\n1. 군보건의료발전계획의 수립에 관한 사항\n2. 군보건의료 정책에 관한 사항\n3. 군보건의료 제도 개선에 관한 사항\n4. 그 밖에 위원장이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 군보건의료발전계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 군보건의료발전계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 군보건의료발전계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제4항. 군보건의료발전계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제5항. 군보건의료발전계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 위원회의 구성 중 ‘12명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 12

/-- 제8조제4항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 감염병의 예방 및 관리 중 ‘매년’의 주기. -/
abbrev annual12p3 (years : Nat) : Prop :=
  years = 1

/-- 제12조의2제2항. 군감염병관리정보시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 건강검진 중 ‘1회 이상’. -/
abbrev bound16p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제20조. 벌칙 중 ‘1년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MilitaryMedicine
