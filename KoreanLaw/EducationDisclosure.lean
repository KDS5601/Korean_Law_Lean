import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육관련기관의 정보공개에 관한 특례법 -/

namespace KoreanLaw.EducationDisclosure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보» : LegalTerm .educationDisclosure :=
  ⟨"정보", "제2조제1호", "\"정보\"란 교육관련기관이 학교교육과 관련하여 직무상 작성 또는 취득하여 관리하고 있는 문서(전자문서를 포함한다)ㆍ도면ㆍ사진ㆍ필름ㆍ테이프ㆍ슬라이드, 그 밖에 이에 준하는 매체 등에 기록된 사항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공개» : LegalTerm .educationDisclosure :=
  ⟨"공개", "제2조제2호", "\"공개\"란 교육관련기관이 이 법에 따라 정보를 열람하게 하거나 그 사본ㆍ복제물을 교부하는 것 또는 「전자정부법」 제2조제10호에 따른 정보통신망(이하 \"정보통신망\"이라 한다)을 통하여 정보를 공시하거나 제공하는 것 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공시» : LegalTerm .educationDisclosure :=
  ⟨"공시", "제2조제3호", "\"공시\"란 교육관련기관이 그 보유ㆍ관리하는 정보를 국민의 정보공개에 대한 열람ㆍ교부 및 청구와 관계없이 미리 정보통신망 등 다른 법령으로 정하는 방법으로 적극적으로 알리거나 제공하는 공개의 한 방법을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교육관련기관» : LegalTerm .educationDisclosure :=
  ⟨"교육관련기관", "제2조제4호", "\"교육관련기관\"이란 학교ㆍ교육행정기관 및 교육연구기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«학교» : LegalTerm .educationDisclosure :=
  ⟨"학교", "제2조제5호", "\"학교\"란 「유아교육법」 제8조에 따라 설립된 유치원 및 「초ㆍ중등교육법」 제4조ㆍ「고등교육법」 제4조에 따라 설립된 각급학교, 그 밖에 다른 법률에 따라 설치된 각급학교(국방ㆍ치안 등의 사유로 정보공시가 어렵다고 대통령령으로 정하는 학교는 제외한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교육행정기관» : LegalTerm .educationDisclosure :=
  ⟨"교육행정기관", "제2조제6호", "\"교육행정기관\"이란 「교육공무원법」 제2조제4항에 따른 기관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«교육연구기관» : LegalTerm .educationDisclosure :=
  ⟨"교육연구기관", "제2조제7호", "\"교육연구기관\"이란 「교육공무원법」 제2조제5항에 따른 기관, 그 밖에 다른 법률에 따라 교육에 관하여 전문적으로 연구ㆍ조사를 하기 위하여 설치된 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 공시ㆍ제공 정보에 학생과 교원의 개인정보 포함 금지. -/
abbrev privacy (studentData teacherData : Prop) : Prop :=
  ¬studentData ∧ ¬teacherData

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 초ㆍ중등학교의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조제1항. 초ㆍ중등학교의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제1항. 유치원의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound5s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조의2제1항. 유치원의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 고등교육기관의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound6p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조제1항. 고등교육기관의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제6항. 공개ㆍ공시 정보의 활용에 대한 시정 또는 변경 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조. 벌칙 중 ‘1년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.EducationDisclosure
