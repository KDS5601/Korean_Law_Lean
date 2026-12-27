import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자율관리어업 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.VoluntaryFisheries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자율관리어업» : LegalTerm .voluntaryFisheries :=
  ⟨"자율관리어업", "제2조제1호", "“자율관리어업”이란 지속가능한 어업생산기반의 구축과 어가소득증대를 위하여 어업인이 자율적으로 공동체를 결성하고 지역특성에 맞는 자체규약을 제정하여 수산자원을 보전ㆍ관리ㆍ이용하는 어업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공동체» : LegalTerm .voluntaryFisheries :=
  ⟨"공동체", "제2조제2호", "“공동체”란 자율관리어업에 참여하기 위하여 제9조의 자격을 가진 어업인이 모여 결성한 단체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어업인» : LegalTerm .voluntaryFisheries :=
  ⟨"어업인", "제2조제3호", "“어업인”이란 「수산업법」 제2조제10호에 따른 어업인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«민간단체» : LegalTerm .voluntaryFisheries :=
  ⟨"민간단체", "제2조제4호", "“민간단체”란 「수산업협동조합법」에 따른 수산업협동조합중앙회와 「민법」에 따라 설립된 한국수산회, 한국자율관리어업연합회 등 대통령령으로 정하는 법인 또는 단체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 종합계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 공동체의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 재정지원 등 중 ‘매년’의 주기. -/
abbrev annual11p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.VoluntaryFisheries
