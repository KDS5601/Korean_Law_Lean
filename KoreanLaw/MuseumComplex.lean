import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정중심복합도시 국립박물관단지 운영 및 지원에 관한 법률 -/

namespace KoreanLaw.MuseumComplex

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국립박물관단지» : LegalTerm .museumComplex :=
  ⟨"국립박물관단지", "제2조제1호", "“국립박물관단지”란 「신행정수도 후속대책을 위한 연기ㆍ공주지역 행정중심복합도시 건설을 위한 특별법」 제20조 및 제39조에 따라 행정중심복합도시건설청장(이하 “건설청장”이라 한다)이 수립한 개발계획에 따라 행정중심복합도시에 집적되어 건립되는 다수의 국립박물관 및 연계시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통합운영지원센터» : LegalTerm .museumComplex :=
  ⟨"통합운영지원센터", "제2조제2호", "“통합운영지원센터”란 국립박물관단지 내 박물관 및 연계시설의 운영 및 관리를 지원하기 위한 조직을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연계시설» : LegalTerm .museumComplex :=
  ⟨"연계시설", "제2조제3호", "“연계시설”이란 수장고, 어린이체험관 및 주차장을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수장고» : LegalTerm .museumComplex :=
  ⟨"수장고", "제2조제4호", "“수장고”란 국립박물관단지의 각종 자료의 전시 및 교육프로그램 운영을 위한 관련 자료의 수집ㆍ보존ㆍ관리ㆍ조사ㆍ연구를 위한 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«어린이체험관» : LegalTerm .museumComplex :=
  ⟨"어린이체험관", "제2조제5호", "“어린이체험관”이란 행정중심복합도시 국립박물관단지에 건립되는 다른 박물관과 연계하여 어린이를 위한 전시기획 및 교육프로그램을 운영하기 위한 시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조. 국립박물관단지 지원센터 이외의 자가 국립박물관단지 지원센터 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제24조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
지원센터의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제5조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제1항. 임직원 중 ‘7명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제10조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조제5항. 이사회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes12p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제14조제3항. 사업연도와 사업계획서 등 중 ‘2개월 이내’. -/
abbrev bound14p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제18조. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MuseumComplex
