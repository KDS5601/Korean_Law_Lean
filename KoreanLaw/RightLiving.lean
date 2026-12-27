import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 바르게살기운동조직 육성법 -/

namespace KoreanLaw.RightLiving

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«바르게살기운동조직» : LegalTerm .rightLiving :=
  ⟨"바르게살기운동조직", "제2조", "이 법에서 “바르게살기운동조직”이란 바르게살기운동중앙협의회와 그 하부조직을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조. 회계연도 종료 후 보조사업 제출자료ㆍ제출처와 기한. -/
abbrev performance (subsidizedProject results proof toMinister toLocalHead : Prop) (months : Nat) :
    Prop :=
  subsidizedProject → results ∧ proof ∧ (toMinister ∨ toLocalHead) ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 보조사업의 실적보고서 제출 중 ‘3개월 이내’. -/
abbrev bound8 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.RightLiving
