import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도서ㆍ벽지 교육진흥법 -/

namespace KoreanLaw.IsolatedSchools

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«도서·벽지» : LegalTerm .isolatedSchools :=
  ⟨"도서·벽지", "제2조", "이 법에서 “도서·벽지”란 지리적·경제적·문화적·사회적 혜택을 받지 못하는 다음 각 호의 지역으로서 교육부령으로 정하는 지역을 말한다.\n1. 산간지역\n2. 낙도(落島)\n3. 수복지구(收復地區)\n4. 접적지구(接敵地區)\n5. 광산지구(鑛山地區)"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 도서·벽지학교 근무 교원에 대한 급지별 수당 지급. -/
abbrev allowance (teacher assigned gradeBasedPaid : Prop) : Prop :=
  teacher ∧ assigned → gradeBasedPaid

end KoreanLaw.IsolatedSchools
