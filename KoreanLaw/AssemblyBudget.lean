import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국회예산정책처법 -/

namespace KoreanLaw.AssemblyBudget

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«국회예산정책처» : Institution .assemblyBudget :=
  ⟨"국회예산정책처", "제2조제1항", .required, "국회예산정책처(이하 “예산정책처”라 한다)는 국회의장(이하 “의장”이라 한다) 소속하에 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 5급 이상은 국회의장, 그 밖의 공무원 또는 적법하게 위임한 임용권은 처장이 행사. -/
abbrev directorAuthority (grade : Nat) (delegatedUnderRules : Prop) : Prop :=
  5 < grade ∨ (1 ≤ grade ∧ grade ≤ 5 ∧ delegatedUnderRules)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.AssemblyBudget
