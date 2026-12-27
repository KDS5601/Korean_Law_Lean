import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국산업은행법 -/

namespace KoreanLaw.DevelopmentBank

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제29조제1항. 설치 선언. -/
def «설치».«기금운용심의회» : Institution .developmentBank :=
  ⟨"기금운용심의회", "제29조제1항", .required, "금융안정기금에 관한 다음 각 호의 사항을 심의하기 위하여 한국산업은행에 기금운용심의회를 둔다.\n1. 금융안정기금의 관리ㆍ운용에 관한 기본정책\n2. 「금융산업의 구조개선에 관한 법률」 제23조의6제2항에 따른 자금지원에 관한 사항\n3. 그 밖에 금융위원회가 필요하다고 인정하는 사항"⟩

/-- 제29조의6제1항. 설치 선언. -/
def «설치».«기간산업안정기금운용심의회» : Institution .developmentBank :=
  ⟨"기간산업안정기금운용심의회", "제29조의6제1항", .required, "기간산업안정기금에 관한 다음 각 호의 사항을 심의하기 위하여 한국산업은행에 기간산업안정기금운용심의회를 둔다.\n1. 기간산업안정기금의 관리ㆍ운용에 관한 기본정책\n2. 자금지원에 관한 사항\n3. 그 밖에 기간산업안정기금운용심의회가 필요하다고 인정하는 사항"⟩

/-- 제29조의11제1항. 설치 선언. -/
def «설치».«첨단전략산업기금운용심의회» : Institution .developmentBank :=
  ⟨"첨단전략산업기금운용심의회", "제29조의11제1항", .required, "첨단전략산업기금에 관한 다음 각 호의 사항을 심의하기 위하여 한국산업은행에 첨단전략산업기금운용심의회를 둔다.\n1. 첨단전략산업기금의 관리ㆍ운용에 관한 기본정책\n2. 자금지원에 관한 사항\n3. 그 밖에 첨단전략산업기금운용심의회가 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제38조제1항. 특별법인이 정부의 절반 이상 출자 또는 발행주식 보유를 요하는 경우 한국산업은행의 출자·보유 허용. -/
abbrev investment (specialAct requiresHalfCapital requiresHalfShares mayInvest mayHold : Prop) :
    Prop :=
  specialAct ∧ (requiresHalfCapital ∨ requiresHalfShares) → mayInvest ∧ mayHold

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 자본금 중 ‘100분의 51 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 51 * base

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제10조제3항. 임원 중 ‘3명 이상’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제14조제1항. 임원의 임기 중 ‘3년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 정부자금에 의한 장기융자 중 ‘1년 이상’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의6제2항. 기간산업안정기금운용심의회의 설치 등 중 ‘7명 이내’. -/
abbrev bound29s6p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제29조의11제2항. 첨단전략산업기금운용심의회의 설치 등 중 ‘9명 이내’. -/
abbrev bound29s11p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제30조제3항. 회계연도ㆍ예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound30p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제1항제1호. 이익금의 처리 중 ‘100분의 40 이상’. -/
abbrev ratio31p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제34조제2항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 임원의 해임사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 특별법에 따른 출자에 대한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio38p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제38조제1항. 특별법에 따른 출자에 대한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio38p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제39조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DevelopmentBank
