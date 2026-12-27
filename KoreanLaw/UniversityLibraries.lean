import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대학도서관진흥법 -/

namespace KoreanLaw.UniversityLibraries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«대학» : LegalTerm .universityLibraries :=
  ⟨"대학", "제2조제1항제1호", "\"대학\"이란 「고등교육법」 제2조 각 호에 따른 학교 및 다른 법률에 따라 설립된 대학교육과정 이상의 교육기관을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«대학도서관» : LegalTerm .universityLibraries :=
  ⟨"대학도서관", "제2조제1항제2호", "\"대학도서관\"이란 대학에서 교수, 학생 및 직원에게 도서관서비스를 제공하는 것을 주된 목적으로 하는 도서관을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«사서» : LegalTerm .universityLibraries :=
  ⟨"사서", "제2조제1항제3호", "\"사서\"란 「도서관법」 제43조제2항에 따른 자격요건을 갖추고 대학도서관에서 근무하는 사람을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«대학도서관» : Institution .universityLibraries :=
  ⟨"대학도서관", "제6조제1항", .required, "대학의 설립자ㆍ경영자는 대학에 대학도서관을 설치하여야 한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«대학도서관운영위원회» : Institution .universityLibraries :=
  ⟨"대학도서관운영위원회", "제10조제1항", .required, "대학의 장은 대학도서관의 운영에 관한 주요 사항을 심의하기 위하여 해당 대학의 장 소속으로 대학도서관운영위원회를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 교육부장관의 종합계획 수립 주기와 관계 중앙행정기관장 사전 협의. -/
abbrev plan (years : Nat) (consultedInAdvance : Prop) : Prop :=
  years = 5 ∧ consultedInAdvance

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 대학도서관진흥종합계획 수립 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 대학도서관진흥종합계획 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제3항. 대학도서관진흥종합계획 수립 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 대학도서관진흥종합계획 수립 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.UniversityLibraries
