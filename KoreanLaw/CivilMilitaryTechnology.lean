import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민ㆍ군기술협력사업 촉진법 -/

namespace KoreanLaw.CivilMilitaryTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민ㆍ군기술협력사업» : LegalTerm .civilMilitaryTechnology :=
  ⟨"민ㆍ군기술협력사업", "제2조제1호", "“민ㆍ군기술협력사업”이란 군사 부문(이하 “군”이라 한다)과 비군사 부문(이하 “민”이라 한다)에서 공통으로 활용되는 기술의 개발ㆍ이전, 규격 표준화 및 기술정보 교류 등을 효율적으로 수행하기 위하여 정부가 제3조제1항에 따라 추진하는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«민수규격» : LegalTerm .civilMilitaryTechnology :=
  ⟨"민수규격", "제2조제2호", "“민수규격”(民需規格)이란 다음 각 목의 규격이나 표준을 말한다.\n가. 「산업표준화법」 제12조에 따른 한국산업표준\n나. 「정보통신산업 진흥법」 제13조에 따른 정보통신표준\n다. 「물품관리법」 제6조에 따른 표준\n라. 그 밖에 관계 법령에 따라 국방부장관을 제외한 중앙행정기관의 장이 정한 규격 또는 표준"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국방규격» : LegalTerm .civilMilitaryTechnology :=
  ⟨"국방규격", "제2조제3호", "“국방규격”(國防規格)이란 「방위사업법」에 따라 방위사업청장이 정한 군수품에 관한 규격을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관계중앙행정기관» : LegalTerm .civilMilitaryTechnology :=
  ⟨"관계중앙행정기관", "제2조제4호", "“관계중앙행정기관”이란 국방부ㆍ산업통상부ㆍ방위사업청 및 대통령령으로 정하는 중앙행정기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 국방규격 결정 시 민수규격 적용. -/
abbrev standards (settingDefenseStandards specialReason civilianStandardsApplied : Prop) : Prop :=
  settingDefenseStandards ∧ ¬specialReason → civilianStandardsApplied

/-- 제25조의2. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제1항. 시행계획의 수립 및 보고 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 시행계획의 수립 및 보고 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 시행계획의 수립 및 보고 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 민ㆍ군기술개발사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제1항. 지식재산권 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.CivilMilitaryTechnology
