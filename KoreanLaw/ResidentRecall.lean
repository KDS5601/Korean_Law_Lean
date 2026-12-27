import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주민소환에 관한 법률 -/

namespace KoreanLaw.ResidentRecall

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제17조. 정의 선언. -/
def «정의».«주민소환투표운동» : LegalTerm .residentRecall :=
  ⟨"주민소환투표운동", "제17조", "이 법에서 \"주민소환투표운동\"이라 함은 주민소환투표에 부쳐지거나 부쳐질 사항에 관하여 찬성 또는 반대하는 행위를 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 행위는 주민소환투표운동으로 보지 아니한다.\n1. 주민소환투표에 부쳐지거나 부쳐질 사항에 관한 단순한 의견개진 및 의사표시\n2. 주민소환투표운동에 관한 준비행위"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 주민소환투표권 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 주민소환투표인명부의 작성 및 확정 중 ‘5일 이내’. -/
abbrev bound4p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제7조제1항제1호. 주민소환투표의 청구 중 ‘100분의 10이상’. -/
abbrev ratio7p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제7조제1항제2호. 주민소환투표의 청구 중 ‘100분의 15이상’. -/
abbrev ratio7p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제7조제1항제3호. 주민소환투표의 청구 중 ‘100분의 20이상’. -/
abbrev ratio7p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제7조제2항. 주민소환투표의 청구 중 ‘3분의 1이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제7조제2항. 주민소환투표의 청구 중 ‘100분의 1이상’. -/
abbrev ratio7p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제7조제3항. 주민소환투표의 청구 중 ‘3분의 1이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제7조제3항. 주민소환투표의 청구 중 ‘100분의 1이상’. -/
abbrev ratio7p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제7조제5항. 주민소환투표의 청구 중 ‘매년’의 주기. -/
abbrev annual7p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조. 주민소환투표의 청구제한기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2호. 주민소환투표의 청구제한기간 중 ‘1년 미만’. -/
abbrev bound8i2 (years : Nat) : Prop :=
  years < 1

/-- 제8조제3호. 주민소환투표의 청구제한기간 중 ‘1년 이내’. -/
abbrev bound8i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조. 주민소환투표청구의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 주민소환투표의 발의 중 ‘7일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제1항. 주민소환투표공보 중 ‘1회 이상’. -/
abbrev bound12s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제1항. 주민소환투표의 실시 중 ‘20일 이상 30일 이하’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≥ 20 ∧ days ≤ 30

/-- 제13조제2항. 주민소환투표의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 주민소환투표의 실시 중 ‘90일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제14조제2항. 소명기회의 보장 중 ‘20일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제15조제2항. 주민소환투표의 형식 중 ‘2인 이상’. -/
abbrev bound15p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제20조제2항. 주민소환투표운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제1항. 주민소환투표결과의 확정 중 ‘3분의 1이상’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제24조제1항. 주민소환투표소송 등 중 ‘14일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제1항. 주민소환투표소송 등 중 ‘100분의 1이상’. -/
abbrev ratio24p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제24조제2항. 주민소환투표소송 등 중 ‘10일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제2항. 주민소환투표관리경비 중 ‘5일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제1항. 벌칙 중 ‘600만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제31조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조. 벌칙 중 ‘1년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조제1항. 주민소환투표에 관한 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제35조제2항. 주민소환투표에 관한 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 주민소환투표에 관한 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제35조제3항. 주민소환투표에 관한 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제3항. 주민소환투표에 관한 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ResidentRecall
