import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공적자금상환기금법 -/

namespace KoreanLaw.PublicFundsRedemption

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«예금보험기금채권상환기금 및 부실채권정리기금 채무» : LegalTerm .publicFundsRedemption :=
  ⟨"예금보험기금채권상환기금 및 부실채권정리기금 채무", "제2조", "이 법에서 \"예금보험기금채권상환기금 및 부실채권정리기금 채무\"란 다음 각 호의 어느 하나를 말한다.\n1. 「예금자보호법」에 따른 예금보험기금채권상환기금(이하 \"예금보험기금채권상환기금\"이라 한다) 및 「한국자산관리공사 설립 등에 관한 법률」에 따른 부실채권정리기금(이하 \"부실채권정리기금\"이라 한다)의 부담으로 상환하여야 하는 채권 중 대통령령으로 정한 채권의 원리금\n2. 예금보험기금채권상환기금 및 부실채권정리기금이 「공공자금관리기금법」에 따른 공공자금관리기금(이하 \"공공자금관리기금\"이라 한다)의 융자계정으로부터 지원받은 융자금"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«기금운용심의회» : Institution .publicFundsRedemption :=
  ⟨"기금운용심의회", "제10조제1항", .required, "기금의 운용ㆍ관리에 관한 사항을 심의하기 위하여 기금운용심의회(이하 \"심의회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 제3항 예산 변경 특례 외 전년도 세계잉여금 대비 기금 출연 하한. -/
abbrev contribution (budgetException : Prop) (surplusWon contributionWon : Nat) : Prop :=
  ¬budgetException → 100 * contributionWon ≥ 30 * surplusWon

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제5항. 기금의 운용ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 기금에의 출연 중 ‘100분의 30 이상’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제5조제4항. 기금에의 출연 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 기금에의 출연 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 예산에의 반영 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조. 공적자금 원리금 상환계획의 국회 제출 중 ‘매년’의 주기. -/
abbrev annual8 (years : Nat) : Prop :=
  years = 1

/-- 제9조. 자금의 일시차입 중 ‘1년 이내’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.PublicFundsRedemption
