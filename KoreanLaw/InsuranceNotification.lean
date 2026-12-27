import KoreanLaw.Core

/-! 고용보험ㆍ산업재해보상보험의 보험관계 성립신고 등의 촉진을 위한 특별조치법 -/

namespace KoreanLaw.InsuranceNotification

/-- 제4조. 특별신고기간의 최종 한도. 유효한 연월일을 YYYYMMDD로 입력한다. -/
abbrev specialNotice (periodSet published : Prop) (endDate : Nat) : Prop :=
  periodSet ∧ published ∧ endDate ≤ 20090731

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 적용범위 중 ‘9명 이하’. -/
abbrev bound2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제7조. 보험료의 신고ㆍ납부에 대한 특례 중 ‘30일 이내’. -/
abbrev bound7 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.InsuranceNotification
