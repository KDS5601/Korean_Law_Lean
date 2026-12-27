import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도물류산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.RailLogistics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도물류» : LegalTerm .railLogistics :=
  ⟨"철도물류", "제2조제1호", "“철도물류”란 철도차량을 이용한 화물의 운송과 이와 관련하여 이루어지는 「물류정책기본법」 제2조에 따른 물류를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«철도물류시설» : LegalTerm .railLogistics :=
  ⟨"철도물류시설", "제2조제2호", "“철도물류시설”이란 다음 각 목의 어느 하나에 해당하는 시설로서 철도물류와 관련된 시설을 말한다.\n가. 「철도산업발전기본법」 제3조제2호에 따른 철도시설\n나. 「물류정책기본법」 제2조제1항제4호가목부터 다목까지에 따른 물류시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«철도물류산업» : LegalTerm .railLogistics :=
  ⟨"철도물류산업", "제2조제3호", "“철도물류산업”이란 「철도산업발전기본법」 제3조제8호에 따른 철도산업 중 철도물류와 관련된 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«철도물류사업» : LegalTerm .railLogistics :=
  ⟨"철도물류사업", "제2조제4호", "“철도물류사업”이란 화주(貨主)의 수요에 따라 유상(有償)으로 물류활동을 수행하는 다음 각 목의 사업을 말한다.\n가. 철도화물운송업: 철도차량으로 화물을 운송하는 사업\n나. 철도물류시설운영업: 물류터미널ㆍ창고 등 철도물류시설을 운영하는 사업\n다. 철도물류서비스업: 철도화물 운송의 주선(周旋), 철도물류에 필요한 장비의 임대, 철도물류 관련 정보의 처리 또는 철도물류에 관한 컨설팅 등 철도물류와 관련된 각종 서비스를 제공하는 사업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«철도물류사업자» : LegalTerm .railLogistics :=
  ⟨"철도물류사업자", "제2조제5호", "“철도물류사업자”란 철도물류사업을 영위하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국제철도물류» : LegalTerm .railLogistics :=
  ⟨"국제철도물류", "제2조제6호", "“국제철도물류”란 둘 이상의 국가 간에 이루어지는 철도물류를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 철도물류산업 육성계획. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 철도물류산업 육성계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 철도물류산업 육성계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제3항. 수립절차 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 철도화물운송의 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 국제철도화물운송사업자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제3항제2호. 국제철도화물운송사업자의 지정 중 ‘90일 이내’. -/
abbrev bound18p3i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제21조. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RailLogistics
