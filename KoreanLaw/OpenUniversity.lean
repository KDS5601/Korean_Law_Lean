import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국방송통신대학교 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.OpenUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«한국방송통신대학교» : Institution .openUniversity :=
  ⟨"한국방송통신대학교", "제2조제1항", .required, "교육부장관 소속으로 국립학교인 한국방송통신대학교(이하 “방송통신대학교”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조. 해당 기관 재직 학생의 출석수업 협조 의무. -/
abbrev attendance (employeeStudent interferes cooperated : Prop) : Prop :=
  employeeStudent ∧ ¬interferes → cooperated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제16조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.OpenUniversity
