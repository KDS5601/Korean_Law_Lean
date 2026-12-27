import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국회입법조사처법 -/

namespace KoreanLaw.LegislativeResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«국회입법조사처» : Institution .legislativeResearch :=
  ⟨"국회입법조사처", "제2조제1항", .required, "국회입법조사처(이하 “입법조사처”라 한다)는 국회의장(이하 “의장”이라 한다) 소속하에 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 5급 이상 공무원에 대한 국회의장의 임면권 중 처장에게 위임하지 않은 범위. -/
abbrev speakerAuthority (grade : Nat) (delegatedUnderRules : Prop) : Prop :=
  1 ≤ grade ∧ grade ≤ 5 ∧ ¬delegatedUnderRules

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.LegislativeResearch
