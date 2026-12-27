import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 5ㆍ18민주화운동 등에 관한 특별법 -/

namespace KoreanLaw.May18Special

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1항. 정의 선언. -/
def «정의».«5ㆍ18민주화운동» : LegalTerm .may18Special :=
  ⟨"5ㆍ18민주화운동", "제1조의2제1항", "이 법에서 “5ㆍ18민주화운동”이란 1979년 12월 12일과 1980년 5월 18일을 전후하여 발생한 헌정질서 파괴범죄와 반인도적 범죄에 대항하여 시민들이 전개한 민주화운동을 말한다."⟩

/-- 제1조의2제2항. 정의 선언. -/
def «정의».«반인도적 범죄» : LegalTerm .may18Special :=
  ⟨"반인도적 범죄", "제1조의2제2항", "이 법에서 “반인도적 범죄”란 제1항에 따른 기간 동안 국가 또는 단체ㆍ기관(이에 속한 사람을 포함한다)의 민간인에 대한 살해, 상해, 감금, 고문, 강간, 강제추행, 폭행을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 재심의 원판결 법원 관할과 군형법 미적용자의 군법회의·군사법원 원판결 예외. -/
abbrev retrial (militaryLaw militaryCourt originalCourt residenceCourtSameLevel : Prop) : Prop :=
  (¬(¬militaryLaw ∧ militaryCourt) → originalCourt) ∧ (¬militaryLaw ∧ militaryCourt →
    residenceCourtSameLevel)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 5ㆍ18민주화운동에 대한 허위사실 유포 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 5ㆍ18민주화운동에 대한 허위사실 유포 금지 중 ‘5년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제8조제1항. 5ㆍ18민주화운동에 대한 허위사실 유포 금지 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.May18Special
