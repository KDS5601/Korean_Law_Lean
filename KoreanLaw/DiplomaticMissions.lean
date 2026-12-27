import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국 재외공관 설치법 -/

namespace KoreanLaw.DiplomaticMissions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조. 설치 선언. -/
def «설치».«대한민국 재외공관» : Institution .diplomaticMissions :=
  ⟨"대한민국 재외공관", "제1조", .required, "외교부 소관의 외교 및 영사 사무를 외국에서 분장(分掌)하게 하기 위하여 외교부장관 소속으로 대한민국 재외공관을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 명예총영사 또는 명예영사를 둘 수 있는 경우. -/
abbrev honoraryConsul (ministerFindsNeed hasConsulateGeneral : Prop) : Prop :=
  ministerFindsNeed ∧ ¬hasConsulateGeneral

end KoreanLaw.DiplomaticMissions
