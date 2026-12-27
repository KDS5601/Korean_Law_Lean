import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어가목돈마련저축에 관한 법률 -/

namespace KoreanLaw.RuralSavings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«저축기관» : LegalTerm .ruralSavings :=
  ⟨"저축기관", "제2조제1호", "“저축기관”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「농업협동조합법」에 따라 설립된 지역농업협동조합, 지역축산업협동조합 및 품목별ㆍ업종별 협동조합\n나. 「수산업협동조합법」에 따라 설립된 지구별 수산업협동조합 및 업종별 수산업협동조합\n다. 「산림조합법」에 따라 설립된 지역산림조합 및 품목별ㆍ업종별 산림조합"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어민» : LegalTerm .ruralSavings :=
  ⟨"농어민", "제2조제2호", "“농어민”이란 다음 각 목의 사람으로서 대통령령으로 정하는 사람을 말한다.\n가. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인\n나. 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인\n다. 삭제"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어가목돈마련저축» : LegalTerm .ruralSavings :=
  ⟨"농어가목돈마련저축", "제2조제3호", "“농어가목돈마련저축”이란 농어민이 일정 기간 저축을 한 후 현금으로 저축 원리금과 저축 장려금을 받는 것을 목적으로 하는 저축을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 일시 차입금 차입일부터 상환 기한. -/
abbrev shortLoan (borrowed repaid : Prop) (monthsFromBorrowing : Nat) : Prop :=
  borrowed → repaid ∧ monthsFromBorrowing ≤ 12

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 농어가목돈마련저축장려기금 중 ‘2분의 1 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제7조제3항. 농어가목돈마련저축장려기금 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 농어가목돈마련저축장려기금 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 일시 차입 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조. 저축기관에 대한 손실 보전 중 ‘매년’의 주기. -/
abbrev annual13 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 저축장려금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 벌칙 중 ‘1년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RuralSavings
