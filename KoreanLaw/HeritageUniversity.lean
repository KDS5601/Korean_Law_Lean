import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국전통문화대학교 설치법 -/

namespace KoreanLaw.HeritageUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제14조제1항. 설치 선언. -/
def «설치».«전통문화교육원» : Institution .heritageUniversity :=
  ⟨"전통문화교육원", "제14조제1항", .required, "전통문화 및 국가유산 관련 분야 종사자와 국민의 교육을 위하여 한국전통문화대학교에 전통문화교육원을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조. 전통문화대학교 이외의 자가 한국전통문화대학교 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 수업연한 중 ‘2년 이상’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HeritageUniversity
