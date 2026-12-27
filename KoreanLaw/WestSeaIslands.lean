import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 서해 5도 지원 특별법 -/

namespace KoreanLaw.WestSeaIslands

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«서해 5도» : LegalTerm .westSeaIslands :=
  ⟨"서해 5도", "제2조제1호", "“서해 5도”란 인천광역시 옹진군에 속하는 백령도ㆍ대청도ㆍ소청도ㆍ연평도ㆍ소연평도와 인근 해역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«서해 5도 종합발전계획» : LegalTerm .westSeaIslands :=
  ⟨"서해 5도 종합발전계획", "제2조제2호", "“서해 5도 종합발전계획”이란 제1조의 목적을 달성하기 위하여 제5조에 따라 수립하는 종합적이며 기본적인 계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개발사업» : LegalTerm .westSeaIslands :=
  ⟨"개발사업", "제2조제3호", "“개발사업”이란 서해 5도 종합발전계획(이하 “종합발전계획”이라 한다)에 따라 시행되는 각종 사업을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«서해 5도 지원위원회» : Institution .westSeaIslands :=
  ⟨"서해 5도 지원위원회", "제7조제1항", .required, "서해 5도의 개발 및 지원을 위한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 서해 5도 지원위원회(이하 “위원회”라 한다)를 둔다.\n1. 종합발전계획의 수립 및 변경에 관한 사항\n2. 연도별 시행계획의 수립 및 변경에 관한 사항\n3. 그 밖에 위원장이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 서해 5도 지원위원회의 위원장 포함 위원 수. -/
abbrev membership (chairs members : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 종합발전계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제2항. 서해 5도 지원위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제1항. 서해 5도 정주생활지원금 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.WestSeaIslands
