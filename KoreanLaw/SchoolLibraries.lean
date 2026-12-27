import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교도서관진흥법 -/

namespace KoreanLaw.SchoolLibraries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolLibraries :=
  ⟨"학교", "제2조제1호", "\"학교\"란 「초ㆍ중등교육법」 제2조 각 호에 따른 학교를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교도서관» : LegalTerm .schoolLibraries :=
  ⟨"학교도서관", "제2조제2호", "\"학교도서관\"이란 학교에서 학생과 교원의 학습ㆍ교수활동을 지원함을 주된 목적으로 하는 도서관이나 도서실을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교도서관지원센터» : LegalTerm .schoolLibraries :=
  ⟨"학교도서관지원센터", "제2조제3호", "\"학교도서관지원센터(이하 \"지원센터\"라 한다)\"란 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육청(이하 \"시ㆍ도교육청\"이라 한다)에서 학교도서관의 업무를 효율적으로수행할 수 있도록 지원하는 조직을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사서교사» : LegalTerm .schoolLibraries :=
  ⟨"사서교사", "제2조제4호", "\"사서교사\"란 「초ㆍ중등교육법」 제21조에 따른 사서교사 자격증을 지니고 학교도서관의 업무를 담당하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«실기교사» : LegalTerm .schoolLibraries :=
  ⟨"실기교사", "제2조제5호", "\"실기교사\"란 문헌정보학 또는 도서관학을 이수하여 「초ㆍ중등교육법」제21조에 따른 실기교사 자격증을 지니고 학교도서관의 업무를 담당하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사서» : LegalTerm .schoolLibraries :=
  ⟨"사서", "제2조제6호", "\"사서\"란 「도서관법」 제43조제2항에 따른 자격요건을 갖추고 학교도서관에서 근무하는 사람을 말한다."⟩

/-- 제5조. 설치 선언. -/
def «설치».«학교도서관» : Institution .schoolLibraries :=
  ⟨"학교도서관", "제5조", .required, "특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육감(이하 \"교육감\"이라 한다)은 학교에 학교도서관을 설치하여야 한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«학교도서관진흥위원회» : Institution .schoolLibraries :=
  ⟨"학교도서관진흥위원회", "제8조제1항", .required, "학교도서관에 관한 주요 사항을 심의하기 위하여 교육부장관 소속으로 학교도서관진흥위원회(이하 \"진흥위원회\"라 한다)를 둔다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«학교도서관발전위원회» : Institution .schoolLibraries :=
  ⟨"학교도서관발전위원회", "제9조제2항", .required, "지역의 학교도서관에 관한 주요사항을 심의하기 위하여 교육감 소속으로 학교도서관발전위원회(이하 \"발전위원회\"라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«학교도서관운영위원회» : Institution .schoolLibraries :=
  ⟨"학교도서관운영위원회", "제10조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 학교에 학교도서관운영위원회를 둔다.\n1. 학교도서관운영계획\n2. 자료의 수집ㆍ제작ㆍ개발 등과 관련된 예산의 책정\n3. 자료의 폐기ㆍ제적\n4. 학교도서관의 행사와 활동\n5. 그 밖의 학교도서관 운영에 필요한 사항"⟩

/-- 제14조제2항. 설치 선언. -/
def «설치».«지원센터» : Institution .schoolLibraries :=
  ⟨"지원센터", "제14조제2항", .optional, "교육감은 학교도서관의 효율적인 운영과 상호 협력을 지원하기 위하여 시ㆍ도교육청에 지원센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 학교도서관의 인력 배치. -/
abbrev staffing (teacherLibrarian practicalInstructor librarian : Prop) : Prop :=
  teacherLibrarian ∨ practicalInstructor ∨ librarian

/-- 제12조제3항. 사서교사 등의 정원ㆍ배치기준ㆍ업무범위를 정할 때 고려할 요소. -/
abbrev staffingCriteria (schoolSize qualifications : Prop) : Prop :=
  schoolSize ∧ qualifications

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 학교도서관진흥기본계획 중 ‘5년마다’. -/
abbrev cycle7p2 (years : Nat) : Prop :=
  years = 5

/-- 제8조제3항. 학교도서관진흥위원회 중 ‘9인 이상 11인 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 11

/-- 제16조제2항. 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.SchoolLibraries
