import KoreanLaw.Core

/-! 고위공직자범죄수사처 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.CorruptionInvestigation

/-- 제8조제1항. 수사처검사의 임명에 필요한 변호사 자격 기간과 인사위원회 추천. -/
abbrev appointment (qualifiedYears : Nat) (recommended appointedByPresident : Prop) : Prop :=
  5 ≤ qualifiedYears ∧ recommended ∧ appointedByPresident

/-- 제8조제2항. 처장과 차장을 포함한 정원 상한 및 제1항 후단의 검사 경력자 비율. -/
abbrev staffing (authorizedPosts formerProsecutors : Nat) : Prop :=
  2 ≤ authorizedPosts ∧ authorizedPosts ≤ 25 ∧ 2 * formerProsecutors ≤ authorizedPosts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 처장의 자격과 임명 중 ‘15년 이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제5조제4항. 처장의 자격과 임명 중 ‘60일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제5항. 고위공직자범죄수사처장후보추천위원회 중 ‘10일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조제7항. 고위공직자범죄수사처장후보추천위원회 중 ‘3분의 1 이상’. -/
abbrev ratio6p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제6조제7항. 고위공직자범죄수사처장후보추천위원회 중 ‘3분의 2 이상’. -/
abbrev ratio6p7n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제1항. 차장 중 ‘10년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항. 수사처검사 중 ‘5년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제2항. 수사처검사 중 ‘25명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제1항. 수사처수사관 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항제3호. 수사처수사관 중 ‘5년 이상’. -/
abbrev bound10p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제10조제2항. 수사처수사관 중 ‘40명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≤ 40

/-- 제11조제2항. 그 밖의 직원 중 ‘20명 이내’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 공직임용 제한 등 중 ‘2년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의3제1항. 수사처검사의 구속기간 중 ‘10일 이내’. -/
abbrev bound23s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조의3제2항. 수사처검사의 구속기간 중 ‘10일 이내’. -/
abbrev bound23s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조제2항. 재정신청에 대한 특례 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제4항. 재정신청에 대한 특례 중 ‘7일 이내’. -/
abbrev bound29p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제32조. 징계사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 재징계 등의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 재징계 등의 청구 중 ‘3개월 이내’. -/
abbrev bound38p2 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.CorruptionInvestigation
