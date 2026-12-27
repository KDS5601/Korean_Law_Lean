import KoreanLaw.Core

/-! 성별영향평가법 -/

namespace KoreanLaw.GenderAssessment

/-- 제7조. 대상 정책 관련 소관 법령 제정ㆍ개정 시 법제처 심사 전 평가. -/
abbrev assessmentBeforeReview (enacted amended assessedBeforeReview : Prop) : Prop :=
  enacted ∨ amended → assessedBeforeReview

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 성별영향평가서의 작성 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 성별영향평가결과의 반영 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 특정성별영향평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 지방자치단체의 특정성별영향평가 중 ‘매년’의 주기. -/
abbrev annual10s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 정책 등 개선 권고 및 의견 표명 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제3항. 정책 등 개선 권고 및 의견 표명 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 종합분석보고서의 작성과 제출 등 중 ‘1회 이상’. -/
abbrev bound12p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제17조제1항. 성별영향평가기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.GenderAssessment
