import KoreanLaw.Core

/-! 공무원직장협의회의 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.OfficialCouncils

/-- 제6조제3항. 협의회 조직 및 운영과 관련하여 기관장이 소속 공무원에게 하는 불리한 조치 금지. -/
abbrev retaliationBar (councilRelated adverseMeasure : Prop) : Prop :=
  councilRelated → ¬adverseMeasure

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 가입 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

end KoreanLaw.OfficialCouncils
