import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국교육학술정보원법 -/

namespace KoreanLaw.EducationInformation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«교육정보제공체제» : LegalTerm .educationInformation :=
  ⟨"교육정보제공체제", "제2조", "이 법에서 “교육정보제공체제”란 국내외 각종 교육 및 학술 관련 정보를 수집ㆍ가공ㆍ축적하여 수요자에게 제공하기 위한 체제로서 한국교육학술정보원(이하 “교육정보원”이라 한다)이 구축ㆍ운영하는 체제를 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«지역교육정보센터» : Institution .educationInformation :=
  ⟨"지역교육정보센터", "제11조제1항", .optional, "교육정보원은 제6조에 따른 사업을 수행하기 위하여 필요한 곳에 지역교육정보센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 교육정보원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제21조. 교육정보원 이외의 자가 한국교육학술정보원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제22조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
교육정보원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 임원 등 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제7조제3항. 임원 등 중 ‘2분의 1 미만’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제8조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 사업계획서 등의 제출 중 ‘2개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조제2항. 검사 및 시정요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EducationInformation
