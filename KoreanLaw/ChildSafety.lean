import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어린이안전관리에 관한 법률 -/

namespace KoreanLaw.ChildSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«어린이» : LegalTerm .childSafety :=
  ⟨"어린이", "제3조제1호", "“어린이”는 13세 미만의 사람을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .childSafety :=
  ⟨"보호자", "제3조제2호", "“보호자”란 친권자, 후견인, 그 밖에 어린이를 보호ㆍ양육ㆍ교육하거나 그러한 의무가 있는 사람 또는 업무ㆍ고용 등의 관계로 사실상 어린이를 보호ㆍ감독하는 사람을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«어린이이용시설» : LegalTerm .childSafety :=
  ⟨"어린이이용시설", "제3조제3호", "“어린이이용시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 「영유아보육법」에 따른 어린이집\n나. 「유아교육법」에 따른 유치원\n다. 「초ㆍ중등교육법」에 따른 초등학교 및 특수학교\n라. 「학원의 설립ㆍ운영 및 과외교습에 관한 법률」에 따른 학원\n마. 「아동복지법」에 따른 아동복지시설\n바. 「실종아동등의 보호 및 지원에 관한 법률」 제9조의4제2항의 적용을 받는 시설ㆍ장소 중 대규모점포, 테마파크, 전문체육시설, 공연장, 박물관 및 미술관\n사. 그 밖에 영업의 통상적인 방법에 의하여 어린이가 빈번하게 왕래하는 시설로서 대통령령으로 정하는 시설"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«어린이이용시설 관리주체» : LegalTerm .childSafety :=
  ⟨"어린이이용시설 관리주체", "제3조제4호", "“어린이이용시설 관리주체”란 어린이이용시설의 소유자ㆍ점유자 또는 관리자 등 관리책임이 있는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1호. ‘어린이’의 정의 중 ‘13세 미만’. -/
abbrev bound3i1 (age : Nat) : Prop :=
  age < 13

/-- 제7조제1항. 어린이안전 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 어린이안전 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 업무의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 안전사고 예방을 위한 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제2항. 어린이안전교육관리시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildSafety
