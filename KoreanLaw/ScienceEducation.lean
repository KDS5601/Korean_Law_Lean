import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학ㆍ수학ㆍ정보 교육 진흥법 -/

namespace KoreanLaw.ScienceEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«과학ㆍ수학ㆍ정보 교육» : LegalTerm .scienceEducation :=
  ⟨"과학ㆍ수학ㆍ정보 교육", "제2조제1호", "“과학ㆍ수학ㆍ정보 교육”이란 교육기관에서 실시하는 과학ㆍ수학ㆍ정보에 관한 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교육기관» : LegalTerm .scienceEducation :=
  ⟨"교육기관", "제2조제2호", "“교육기관”이란 다음 각 목의 어느 하나에 해당하는 학교 또는 기관을 말한다.\n가. 「초ㆍ중등교육법」 제2조에 따른 학교\n나. 「고등교육법」 제2조에 따른 학교 중에서 고등학교 이하 각급 학교의 교원을 양성하는 학교\n다. 교육 관계 법령 또는 조례에 따라 설치되는 교육연수기관, 학생수련기관 및 교육연구기관 등"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«과학ㆍ수학ㆍ정보 교원» : LegalTerm .scienceEducation :=
  ⟨"과학ㆍ수학ㆍ정보 교원", "제2조제3호", "“과학ㆍ수학ㆍ정보 교원”이란 교육기관에서 과학ㆍ수학ㆍ정보 교육을 담당하는 교원 및 「교육공무원법」 제2조제2항에 따른 교육전문직원을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«과학ㆍ수학ㆍ정보 교육융합위원회» : Institution .scienceEducation :=
  ⟨"과학ㆍ수학ㆍ정보 교육융합위원회", "제7조제1항", .required, "과학ㆍ수학ㆍ정보 교육 진흥에 관한 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 과학ㆍ수학ㆍ정보 교육융합위원회(이하 “융합위원회”라 한다)를 둔다.\n1. 과학ㆍ수학ㆍ정보 교육 진흥에 관한 기본정책에 관한 사항\n2. 과학ㆍ수학ㆍ정보 교육 진흥에 관한 종합계획의 수립 및 조정ㆍ융합에 관한 사항\n3. 제1호 및 제2호에 따른 기본정책과 종합계획에 대한 이행 점검 및 평가에 관한 사항\n4. 그 밖에 과학ㆍ수학ㆍ정보 교육 진흥에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 제1항 시설이용 요구를 받은 기관·단체장의 적극적 협조. -/
abbrev facilityUse (requested specialReason cooperated : Prop) : Prop :=
  requested ∧ ¬specialReason → cooperated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 관계 행정기관 등의 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.ScienceEducation
