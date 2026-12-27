import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시형캠퍼스 설립ㆍ운영에 관한 특별법 -/

namespace KoreanLaw.UrbanCampus

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공립학교» : LegalTerm .urbanCampus :=
  ⟨"공립학교", "제2조제1호", "\"공립학교\"란 「초ㆍ중등교육법」 제3조제2호에 따른 공립학교를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시형캠퍼스» : LegalTerm .urbanCampus :=
  ⟨"도시형캠퍼스", "제2조제2호", "\"도시형캠퍼스\"란 「지방자치법」에 따른 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시 및 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시가 아닌 인구 20만 이상의 도시 지역의 통학환경과 학령인구 변화에 적절히 대응하기 위하여 설립된 공립학교의 분교(分校)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«본교» : LegalTerm .urbanCampus :=
  ⟨"본교", "제2조제3호", "\"본교\"란 도시형캠퍼스를 운영ㆍ관리하는 공립학교를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«분교» : LegalTerm .urbanCampus :=
  ⟨"분교", "제2조제4호", "\"분교\"란 본교와 분리된 학교시설에서 본교의 장의 지도와 감독을 받으며 본교에서 행하는 교육의 일부 또는 전부를 담당하는 학교를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«도시형캠퍼스» : Institution .urbanCampus :=
  ⟨"도시형캠퍼스", "제4조제1항", .optional, "특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)의 교육감(이하 \"교육감\"이라 한다)은 원거리 통학 또는 과밀 학급의 해소 등을 위하여 필요한 경우 해당 도시 내에서 도시형캠퍼스를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 학교운영위원회의 본교 통합 운영과 도시형캠퍼스 학부모 또는 교원 최소 참여 인원. -/
abbrev schoolCouncil (integrated : Prop) (campusParentsOrTeachers : Nat) : Prop :=
  integrated ∧ campusParentsOrTeachers ≥ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 학교운영위원회 중 ‘1명 이상’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≥ 1

end KoreanLaw.UrbanCampus
