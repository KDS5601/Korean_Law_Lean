import KoreanLaw.Core

/-! 제품안전기본법 -/

namespace KoreanLaw.ProductSafety

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state localGov safetyPolicyAdopted implemented : Prop) : Prop :=
  (state ∨ localGov) → safetyPolicyAdopted ∧ implemented

/-- 제5조. 국민의 권리. -/
abbrev rights (citizen policyParticipationRight safeProductUseRight : Prop) : Prop :=
  citizen → policyParticipationRight ∧ safeProductUseRight

/-- 제7조제1항. 제품안전관리에 관한 종합계획의 수립 등 중 수치 기준 ‘3년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 3

/-- 제7조제2항. 제품안전관리에 관한 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제9조제1항. 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의2제1항. 소비자의 안전성조사 요청 중 각 호의 결합(어느 하나). -/
abbrev items9s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항. 소비자의 안전성조사 요청 중 수치 기준 ‘120일 이내’. -/
abbrev bound9s2p2 (days : Nat) : Prop := days ≤ 120

/-- 제9조의3제4항. 수입제품의 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev items9s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제1항. 직접구매 해외제품 정보 등의 삭제등의 권고 등 중 각 호의 결합(어느 하나). -/
abbrev items10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 제품의 수거등의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 권고 등의 해제 신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제2항. 권고 등의 해제 신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop := days ≤ 30

/-- 제13조제3항. 사업자의 제품 수거등의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev items13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 사업자의 보고의무 중 각 호의 결합(어느 하나). -/
abbrev items13s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제2항. 사업자의 사고조사 중 수치 기준 ‘7일 이내’. -/
abbrev bound13s3p2 (days : Nat) : Prop := days ≤ 7

/-- 제23조제1항. 비밀유지의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev items23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3. 규제의 재검토 중 수치 기준 ‘3년마다’. -/
abbrev bound25s3 (years : Nat) : Prop := years = 3

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound26p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제26조제1항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound26p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound26p2_1 (years : Nat) : Prop := years ≤ 2

/-- 제26조제2항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound26p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제26조제3항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound26p3_1 (years : Nat) : Prop := years ≤ 1

/-- 제26조제3항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound26p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 과태료 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound27p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items27p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제27조제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound27p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

end KoreanLaw.ProductSafety
