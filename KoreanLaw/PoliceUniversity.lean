import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경찰대학 설치법 -/

namespace KoreanLaw.PoliceUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조제1항. 설치 선언. -/
def «설치».«경찰대학» : Institution .policeUniversity :=
  ⟨"경찰대학", "제1조제1항", .required, "국가치안 부문에 종사하는 경찰간부가 될 사람에게 학술을 연마하고 심신을 단련하게 하기 위하여 경찰청장 소속으로 경찰대학을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 제8조에 따른 경찰공무원 임용자의 경찰 의무복무기간. -/
abbrev service (appointedUnderArticle8 : Prop) (years : Nat) : Prop :=
  appointedUnderArticle8 → years = 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 학위수여 등 중 ‘2년 이상’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제10조제2항. 의무복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제5항. 의무복무 중 ‘매년’의 주기. -/
abbrev annual10p5 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.PoliceUniversity
