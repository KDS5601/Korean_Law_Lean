import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건전가정의례의 정착 및 지원에 관한 법률 -/

namespace KoreanLaw.FamilyRites

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«가정의례» : LegalTerm .familyRites :=
  ⟨"가정의례", "제2조", "이 법에서 “가정의례”란 가정의 의례로서 행하는 성년례(成年禮), 혼례(婚禮), 상례(喪禮), 제례(祭禮), 회갑연(回甲宴) 등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 건전가정의례준칙의 제정 의무 및 의식 절차의 두 기준. -/
abbrev standards (adopted solemn simple : Prop) : Prop :=
  adopted ∧ solemn ∧ simple

end KoreanLaw.FamilyRites
