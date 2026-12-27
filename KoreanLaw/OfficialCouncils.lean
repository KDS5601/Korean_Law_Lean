import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원직장협의회의 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.OfficialCouncils

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«직장협의회» : Institution .officialCouncils :=
  ⟨"직장협의회", "제2조제1항", .optional, "국가기관, 지방자치단체 및 그 하부기관에 근무하는 공무원은 직장협의회(이하 \"협의회\"라 한다)를 설립할 수 있다."⟩

/-- 제2조의2제1항. 설치 선언. -/
def «설치».«연합협의회» : Institution .officialCouncils :=
  ⟨"연합협의회", "제2조의2제1항", .optional, "협의회는 다음 각 호의 국가기관 또는 지방자치단체 내에 설립된 협의회를 대표하는 하나의 연합협의회를 설립할 수 있다.\n1. 국회ㆍ법원ㆍ헌법재판소ㆍ선거관리위원회\n2. 「정부조직법」 제2조에 따른 중앙행정기관과 감사원 및 그 밖에 대통령령으로 정하는 기관\n3. 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도 및 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육청"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 협의회 조직 및 운영과 관련하여 기관장이 소속 공무원에게 하는 불리한 조치 금지. -/
abbrev retaliationBar (councilRelated adverseMeasure : Prop) : Prop :=
  councilRelated → ¬adverseMeasure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 가입 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

end KoreanLaw.OfficialCouncils
