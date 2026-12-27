import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 3ㆍ15의거 참여자의 명예회복 등에 관한 법률 -/

namespace KoreanLaw.March15Restoration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«3ㆍ15의거» : LegalTerm .march15Restoration :=
  ⟨"3ㆍ15의거", "제2조", "이 법에서 \"3ㆍ15의거\"란 1960년 3월 15일부터 4월 13일까지를 전후하여 마산지역에서 1960년 3월 15일 부정선거에 항거하여 발생한 민주화운동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 진실화해위원회 결과보고서 공개와 안전보장·국민화해·민주발전상 불가피하다고 결정한 경우 일부 비공개. -/
abbrev report (unavoidableByCommission published partlyWithheld : Prop) : Prop :=
  published ∧ (partlyWithheld → unavoidableByCommission)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조. 벌칙 중 ‘3년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.March15Restoration
