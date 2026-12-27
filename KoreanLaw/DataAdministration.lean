import KoreanLaw.Core

/-! 인공지능 및 데이터 기반 행정 활성화에 관한 법률 -/

namespace KoreanLaw.DataAdministration

/-- 제15조제2항. 공공기관이 제공받은 데이터가 불필요해졌을 때 지체 없는 파기 및 복구ㆍ재생 방지. -/
abbrev disposal (noLongerNeeded destroyedPromptly recoveryPrevented reproductionPrevented : Prop) :
    Prop :=
  noLongerNeeded → destroyedPromptly ∧ recoveryPrevented ∧ reproductionPrevented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 데이터기반행정 활성화 기본계획 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제3항. 데이터기반행정 활성화 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제1항. 인공지능 및 데이터 기반 행정 활성화 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 인공지능 및 데이터 기반 행정 활성화 시행계획 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제20조제2항. 인공지능데이터분석센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 인공지능 및 데이터 기반 행정 전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 인공지능 및 데이터 기반 행정 전문기관 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제2항. 공공 인공지능ㆍ데이터협회의 설립 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 인공지능 활용 서비스 목록 관리 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.DataAdministration
