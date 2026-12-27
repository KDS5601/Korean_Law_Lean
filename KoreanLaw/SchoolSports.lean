import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교체육 진흥법 -/

namespace KoreanLaw.SchoolSports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교체육» : LegalTerm .schoolSports :=
  ⟨"학교체육", "제2조제1호", "\"학교체육\"이란 학교에서 학생을 대상으로 이루어지는 체육활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolSports :=
  ⟨"학교", "제2조제2호", "\"학교\"란 「유아교육법」 제2조제2호에 따른 유치원 및 「초ㆍ중등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교운동부» : LegalTerm .schoolSports :=
  ⟨"학교운동부", "제2조제3호", "\"학교운동부\"란 학생선수로 구성된 학교 내 운동부를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학생선수» : LegalTerm .schoolSports :=
  ⟨"학생선수", "제2조제4호", "\"학생선수\"란 학교운동부에 소속되어 운동하는 학생이나 「국민체육진흥법」 제33조와 제34조에 따른 체육단체에 등록되어 선수로 활동하는 학생을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«학교스포츠클럽» : LegalTerm .schoolSports :=
  ⟨"학교스포츠클럽", "제2조제5호", "\"학교스포츠클럽\"이란 체육활동에 취미를 가진 같은 학교의 학생으로 구성되어 학교가 운영하는 스포츠클럽을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«학교운동부지도자» : LegalTerm .schoolSports :=
  ⟨"학교운동부지도자", "제2조제6호", "\"학교운동부지도자\"란 학교에 소속되어 학교운동부를 지도ㆍ감독하는 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«스포츠강사» : LegalTerm .schoolSports :=
  ⟨"스포츠강사", "제2조제7호", "\"스포츠강사\"란 「초ㆍ중등교육법」 제2조제2호에 따른 초등학교에서 정규 체육수업 보조 및 학교스포츠클럽을 지도하는 체육전문강사를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«학교체육진흥원» : LegalTerm .schoolSports :=
  ⟨"학교체육진흥원", "제2조제8호", "\"학교체육진흥원\"이란 학교체육 진흥을 위한 연구, 정책개발, 연수 등을 실시하는 조직을 말한다."⟩

/-- 제12조제5항. 설치 선언. -/
def «설치».«학교운동부지도자관리위원회» : Institution .schoolSports :=
  ⟨"학교운동부지도자관리위원회", "제12조제5항", .required, "교육감은 학교운동부지도자의 지도 등을 위하여 학교운동부지도자관리위원회를 설치한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«학교체육진흥원» : Institution .schoolSports :=
  ⟨"학교체육진흥원", "제17조제1항", .optional, "학교체육 진흥을 위한 다음 각 호의 사업과 활동을 위하여 교육부장관 소속으로 학교체육진흥원을 설립할 수 있다.\n1. 학교체육 진흥을 위한 정책연구\n2. 체육활동 프로그램의 개발 및 보급\n3. 학생 체력통계의 체계적 수집 및 분석\n4. 제8조에 따른 학생건강체력평가의 종목ㆍ평가기준 및 시스템 개발ㆍ운영\n5. 여학생의 체육활동 활성화 지원\n6. 그 밖에 학교체육 진흥에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 최저학력 미달 학생선수의 지정 경기대회 참가와 기초학력보장 프로그램 이수 예외. -/
abbrev competition (belowMinimum specified completedProgram permitted : Prop) : Prop :=
  belowMinimum ∧ specified → (permitted ↔ completedProgram)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본 시책의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 학생건강체력평가 실시계획의 수립 및 실시 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조의2제1항. 여학생 체육활동 활성화 지원 중 ‘매년’의 주기. -/
abbrev annual13s2p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.SchoolSports
