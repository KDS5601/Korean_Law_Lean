import KoreanLaw.Core

/-! 사법경찰관리의 직무를 수행할 자와 그 직무범위에 관한 법률 -/

namespace KoreanLaw.JudicialPolice

/-- 제7조의3제2항. 금융위원회 위원장의 추천 시 금융감독원장 의견 청취. -/
abbrev opinion (recommendation supervisoryGovernorHeard : Prop) : Prop :=
  recommendation → supervisoryGovernorHeard

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3호. 직무범위와 수사 관할 중 ‘72시간 이내’. -/
abbrev bound6i3 (hours : Nat) : Prop :=
  hours ≤ 72

end KoreanLaw.JudicialPolice
