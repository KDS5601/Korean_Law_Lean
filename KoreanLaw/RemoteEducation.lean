import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 디지털 기반의 원격교육 활성화 기본법 -/

namespace KoreanLaw.RemoteEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교육기관» : LegalTerm .remoteEducation :=
  ⟨"교육기관", "제2조제1호", "\"교육기관\"이란 다음 각 목의 어느 하나에 해당하는 학교 등을 말한다.\n가. 「유아교육법」 제2조제2호에 따른 유치원\n나. 「초ㆍ중등교육법」 제2조에 따른 학교\n다. 「고등교육법」 제2조에 따른 학교\n라. 「평생교육법」 제31조제2항 및 제4항에 따른 학력ㆍ학위가 인정되는 평생교육시설\n마. 다른 법령에 따라 설치된 각급학교"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정보통신매체» : LegalTerm .remoteEducation :=
  ⟨"정보통신매체", "제2조제2호", "\"정보통신매체\"란 유선ㆍ무선ㆍ광선 또는 그 밖의 방식으로 정보의 검색ㆍ수집ㆍ저장ㆍ가공ㆍ처리ㆍ송신ㆍ수신 및 서비스 제공을 하기 위한 수단으로서 「전기통신사업법」 제2조제2호에 따른 전기통신설비, 「방송통신발전 기본법」 제2조제3호에 따른 방송통신설비, 컴퓨터 또는 우편물 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«원격교육» : LegalTerm .remoteEducation :=
  ⟨"원격교육", "제2조제3호", "\"원격교육\"이란 교육기관이 지능정보기술(「지능정보화 기본법」 제2조제4호에 따른 지능정보기술을 말한다)과 정보통신매체를 이용하여 시간적ㆍ공간적 제약에 구애받지 아니하고 실시하는 일체의 교육활동(다수의 교육기관이 공동으로 운영하는 것을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원격교육콘텐츠» : LegalTerm .remoteEducation :=
  ⟨"원격교육콘텐츠", "제2조제4호", "\"원격교육콘텐츠\"란 원격교육을 위하여 사용하는 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지ㆍ영상 및 그 복합체와 관련된 자료 또는 정보를 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«원격교육관리위원회» : Institution .remoteEducation :=
  ⟨"원격교육관리위원회", "제14조제1항", .required, "대학등의 장은 원격교육의 원활한 운영ㆍ관리를 위하여 교원, 학생, 전문가 등으로 구성된 원격교육관리위원회를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 기본원칙. -/
abbrev remoteClasses (institutionHead educationalNeed mayOfferRemoteClasses : Prop) : Prop :=
  institutionHead ∧ educationalNeed → mayOfferRemoteClasses

/-- 제5조. 다른 법률과의 관계. -/
abbrev legislation (enactRemoteEducationLaw amendRemoteEducationLaw conforms : Prop) : Prop :=
  (enactRemoteEducationLaw ∨ amendRemoteEducationLaw) → conforms

/-- 제6조제1항. 학교등의 원격교육 운영 기준 중 각 호의 결합(어느 하나). -/
abbrev items6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 대학등의 원격교육 운영 기준 중 각 호의 결합(어느 하나). -/
abbrev items12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 원격교육 통계조사 등 중 주기 ‘매년’. -/
def intervalYears18p1 : Nat := 1

/-- 제22조제4항. 원격교육 전문기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev items22p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.RemoteEducation
