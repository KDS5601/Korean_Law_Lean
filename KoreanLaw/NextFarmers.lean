import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 후계농어업인 및 청년농어업인 육성ㆍ지원에 관한 법률 -/

namespace KoreanLaw.NextFarmers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«후계농어업인» : LegalTerm .nextFarmers :=
  ⟨"후계농어업인", "제2조제1호", "“후계농어업인”이란 농업 또는 어업(양식업을 포함한다. 이하 같다)의 계승ㆍ발전을 위하여 농업 또는 어업을 경영하거나 경영할 의사가 있는 사람으로서 나이, 영농ㆍ영어 기간 등 대통령령으로 정하는 요건에 해당하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«청년농어업인» : LegalTerm .nextFarmers :=
  ⟨"청년농어업인", "제2조제2호", "“청년농어업인”이란 농업 또는 어업 분야에 종사하고 있거나 창업 또는 취업할 의사가 있는 사람으로서 나이, 거주요건 등 대통령령으로 정하는 요건에 해당하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어업경영체» : LegalTerm .nextFarmers :=
  ⟨"농어업경영체", "제2조제3호", "“농어업경영체”란 「농어업경영체 육성 및 지원에 관한 법률」 제2조제7호에 따른 농어업경영체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«후계농어업인단체» : LegalTerm .nextFarmers :=
  ⟨"후계농어업인단체", "제2조제4호", "“후계농어업인단체”란 후계농어업인이 미래 농업 및 어업 생산력의 제고와 후계농어업인의 권익 보호, 지위 향상 및 복지 증진 등을 주된 목적으로 설립한 법인이나 대통령령으로 정하는 단체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조. 자료요청 및 지원정보의 확인 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.NextFarmers
