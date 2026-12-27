import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국군간호사관학교 설치법 -/

namespace KoreanLaw.NursingAcademy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조. 설치 선언. -/
def «설치».«국군간호사관학교» : Institution .nursingAcademy :=
  ⟨"국군간호사관학교", "제1조", .required, "군(軍)의 간호장교가 될 사람에게 필요한 교육을 하기 위하여 국방부장관 소속으로 국군간호사관학교를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 국군간호사관학교의 수업연한. -/
abbrev course (years : Nat) : Prop :=
  years = 4

/-- 제8조제2항. 제1항 소위 미임용자의 군적 제적. -/
abbrev serviceRecord (appointedSecondLieutenant removed : Prop) : Prop :=
  ¬appointedSecondLieutenant → removed

end KoreanLaw.NursingAcademy
