import KoreanLaw.Core

/-! 자격기본법 -/

namespace KoreanLaw.Qualifications

/-- 제5조제1항. 국가직무능력표준. -/
abbrev standards (government internationalCriteriaConsidered technologyChangesConsidered developed improved : Prop) : Prop :=
  government → internationalCriteriaConsidered ∧ technologyChangesConsidered ∧ developed ∧ improved

/-- 제5조제2항. 국가직무능력표준 중 각 호의 결합(모두). -/
abbrev items5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제2항. 자격관리ㆍ운영기본계획 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제2항. 자격정책심의회 설치 등 중 수치 기준 ‘20명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 20

/-- 제11조제1항. 국가자격의 신설 등 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조. 국가자격 검정의 면제 중 각 호의 결합(어느 하나). -/
abbrev items13 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev items18 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조의3제1항. 등록의 취소 또는 자격검정등의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items18s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의4. 등록취소 등의 공고 중 수치 기준 ‘20일 이내’. -/
abbrev bound18s4 (days : Nat) : Prop := days ≤ 20

/-- 제19조제2항. 민간자격의 공인 중 각 호의 결합(어느 하나). -/
abbrev items19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 공인의 취소 또는 자격검정등의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 공인의 공고 중 각 호의 결합(어느 하나). -/
abbrev items28 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조. 공인의 공고 중 수치 기준 ‘20일 이내’. -/
abbrev bound28 (days : Nat) : Prop := days ≤ 20

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev items36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev items37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items39 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound39_1 (years : Nat) : Prop := years ≤ 3

/-- 제39조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound39_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound40_1 (years : Nat) : Prop := years ≤ 1

/-- 제40조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound40_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제41조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound41 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.Qualifications
