import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비영리민간단체 지원법 -/

namespace KoreanLaw.NonprofitGroups

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«비영리민간단체» : LegalTerm .nonprofitGroups :=
  ⟨"비영리민간단체", "제2조", "이 법에 있어서 “비영리민간단체”라 함은 영리가 아닌 공익활동을 수행하는 것을 주된 목적으로 하는 민간단체로서 다음 각호의 요건을 갖춘 단체를 말한다.\n1. 사업의 직접 수혜자가 불특정 다수일 것\n2. 구성원 상호간에 이익분배를 하지 아니할 것\n3. 사실상 특정정당 또는 선출직 후보를 지지ㆍ지원 또는 반대할 것을 주된 목적으로 하거나, 특정 종교의 교리전파를 주된 목적으로 설립ㆍ운영되지 아니할 것\n4. 상시 구성원수가 100인 이상일 것\n5. 최근 1년 이상 공익활동실적이 있을 것\n6. 법인이 아닌 단체일 경우에는 대표자 또는 관리인이 있을 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제4항. 행정안전부장관의 연례 선정기준 마련 및 공고 또는 등록단체 통지. -/
abbrev selectionNotice (criteriaPrepared announcedByJan31 notifiedByJan31 : Prop) : Prop :=
  criteriaPrepared ∧ (announcedByJan31 ∨ notifiedByJan31)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. 정의 중 ‘100인 이상’. -/
abbrev bound2i4 (people : Nat) : Prop :=
  people ≥ 100

/-- 제2조제5호. 정의 중 ‘1년 이상’. -/
abbrev bound2i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제1항. 지원사업의 선정등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 지원사업의 선정등 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제13조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.NonprofitGroups
