import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교시설사업 촉진법 -/

namespace KoreanLaw.SchoolFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교시설» : LegalTerm .schoolFacilities :=
  ⟨"학교시설", "제2조제1호", "“학교시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 교사대지(校舍垈地)ㆍ체육장 및 실습지\n나. 교사ㆍ체육관ㆍ기숙사 및 급식시설\n다. 그 밖에 학습 지원을 주된 목적으로 하는 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교시설사업» : LegalTerm .schoolFacilities :=
  ⟨"학교시설사업", "제2조제2호", "“학교시설사업”이란 학교시설을 설치ㆍ이전하거나 확장하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 국토의 계획 및 이용에 관한 법률 제130조 준용. -/
abbrev application (paragraphOneCase nationalPlanningArticleOneThirtyApplies : Prop) : Prop :=
  paragraphOneCase → nationalPlanningArticleOneThirtyApplies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 학교시설 안에서의 행위에 관한 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조. 시행계획 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.SchoolFacilities
