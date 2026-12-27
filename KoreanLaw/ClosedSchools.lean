import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 폐교재산의 활용촉진을 위한 특별법 -/

namespace KoreanLaw.ClosedSchools

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐교» : LegalTerm .closedSchools :=
  ⟨"폐교", "제2조제1호", "“폐교”란 「초ㆍ중등교육법」 제2조에 따른 학교로서 학생 수의 감소, 학교의 통폐합 등의 사유로 폐지된 공립학교를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«폐교재산» : LegalTerm .closedSchools :=
  ⟨"폐교재산", "제2조제2호", "“폐교재산”이란 폐교되기 전에 직접 또는 간접으로 그 학교의 교육활동에 사용되던 시설과 그 밖의 재산 중 공유재산을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교육용시설» : LegalTerm .closedSchools :=
  ⟨"교육용시설", "제2조제3호", "“교육용시설”이란 유아, 청소년, 학생 및 주민 등의 학습을 주된 목적으로 하여 자연학습시설, 청소년수련시설, 도서관, 박물관, 야영장 등의 용도로 제공되는 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사회복지시설» : LegalTerm .closedSchools :=
  ⟨"사회복지시설", "제2조제4호", "“사회복지시설”이란 「사회복지사업법」 제2조에 따른 사회복지사업을 위한 용도로 제공되는 공간 및 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«문화시설» : LegalTerm .closedSchools :=
  ⟨"문화시설", "제2조제5호", "“문화시설”이란 「문화예술진흥법」 제2조제1항제3호에 따른 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공체육시설» : LegalTerm .closedSchools :=
  ⟨"공공체육시설", "제2조제6호", "“공공체육시설”이란 「체육시설의 설치ㆍ이용에 관한 법률」 제5조부터 제7조까지의 규정에 따른 시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소득증대시설» : LegalTerm .closedSchools :=
  ⟨"소득증대시설", "제2조제7호", "“소득증대시설”이란 「농어촌정비법」 제2조제6호 또는 같은 조 제16호가목부터 다목까지의 규정에 따른 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«귀농어ㆍ귀촌 지원시설» : LegalTerm .closedSchools :=
  ⟨"귀농어ㆍ귀촌 지원시설", "제2조제8호", "“귀농어ㆍ귀촌 지원시설”이란 「귀농어ㆍ귀촌 활성화 및 지원에 관한 법률」 제10조제4항제1호 또는 제2호의 사업을 위한 용도로 제공되는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 폐교재산에 관해 다른 법률보다 우선 적용. -/
abbrev priority (closedSchoolProperty otherStatuteGovernsSameMatter thisActAppliesFirst : Prop) :
    Prop :=
  closedSchoolProperty ∧ otherStatuteGovernsSameMatter → thisActAppliesFirst

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 대부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항. 대부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제4항. 대부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제4항제2호. 대부 등에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio5p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제5조제5항. 대부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제5항제1호. 대부 등에 관한 특례 중 ‘5년 이상’. -/
abbrev bound5p5i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제5항제1호. 대부 등에 관한 특례 중 ‘3회 이상’. -/
abbrev bound5p5i1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 국유재산에 대한 특례 중 ‘10년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 10

end KoreanLaw.ClosedSchools
