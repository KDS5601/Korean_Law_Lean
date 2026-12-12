import KoreanLaw.Core

/-! 노인복지법 -/

namespace KoreanLaw.OlderPersons

/-- 제2조제1항. 기본이념. -/
abbrev dignity (olderPerson respected healthyLifeGuaranteed stableLifeGuaranteed : Prop) : Prop :=
  olderPerson → respected ∧ healthyLifeGuaranteed ∧ stableLifeGuaranteed

/-- 제3조. 가족제도의 유지ㆍ발전. -/
abbrev family (state citizen preservationEffort developmentEffort : Prop) : Prop :=
  (state ∨ citizen) → preservationEffort ∧ developmentEffort

/-- 제5조제1항. 노인실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 3

/-- 제6조의3제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev items6s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제4항. 인권교육 중 수치 기준 ‘6개월 이내’. -/
abbrev bound6s3p4 (months : Nat) : Prop := months ≤ 6

/-- 제25조제1항. 생업지원 중 수치 기준 ‘65세 이상’. -/
abbrev bound25p1 (age : Nat) : Prop := 65 ≤ age

/-- 제25조제2항. 생업지원 중 수치 기준 ‘65세 이상’. -/
abbrev bound25p2 (age : Nat) : Prop := 65 ≤ age

/-- 제26조제1항. 경로우대 중 수치 기준 ‘65세 이상’. -/
abbrev bound26p1 (age : Nat) : Prop := 65 ≤ age

/-- 제26조제2항. 경로우대 중 수치 기준 ‘65세 이상’. -/
abbrev bound26p2 (age : Nat) : Prop := 65 ≤ age

/-- 제27조제1항. 건강진단 등 중 수치 기준 ‘65세 이상’. -/
abbrev bound27p1 (age : Nat) : Prop := 65 ≤ age

/-- 제28조제2항. 상담ㆍ입소 등의 조치 중 수치 기준 ‘65세 미만’. -/
abbrev bound28p2 (age : Nat) : Prop := age < 65

/-- 제33조의2제1항. 노인복지주택의 입소자격 등 중 각 호의 결합(어느 하나). -/
abbrev items33s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제1항. 노인복지주택의 입소자격 등 중 수치 기준 ‘60세 이상’. -/
abbrev bound33s2p1 (age : Nat) : Prop := 60 ≤ age

/-- 제38조제1항. 재가노인복지시설 중 각 호의 결합(어느 하나). -/
abbrev items38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의3제2항. 요양보호사교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items39s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의6제2항. 노인학대 신고의무와 절차 등 중 각 호의 결합(어느 하나). -/
abbrev items39s6p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제39조의6제2항. 노인학대 신고의무와 절차 등 중 수치 기준 ‘65세 이상’. -/
abbrev bound39s6p2 (age : Nat) : Prop := 65 ≤ age

/-- 제39조의9. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev items39s9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조의9. 금지행위 중 수치 기준 ‘65세 이상’. -/
abbrev bound39s9 (age : Nat) : Prop := 65 ≤ age

/-- 제39조의13. 요양보호사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev items39s13 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제39조의14제1항. 요양보호사 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev items39s14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의17제6항. 노인관련기관의 취업제한 등 중 수치 기준 ‘1회 이상’. -/
abbrev bound39s17p6 (times : Nat) : Prop := 1 ≤ times

/-- 제39조의17제10항. 노인관련기관의 취업제한 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound39s17p10 (months : Nat) : Prop := months ≤ 3

/-- 제43조제1항. 사업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제2항. 사업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items43p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제2항. 상속인 없는 재산의 처리 중 수치 기준 ‘3개월 이상’. -/
abbrev bound48p2 (months : Nat) : Prop := 3 ≤ months

/-- 제50조제2항. 이의신청 등 중 수치 기준 ‘90일 이내’. -/
abbrev bound50p2_1 (days : Nat) : Prop := days ≤ 90

/-- 제50조제2항. 이의신청 등 중 수치 기준 ‘60일 이내’. -/
abbrev bound50p2_2 (days : Nat) : Prop := days ≤ 60

/-- 제50조제3항. 이의신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop := days ≤ 30

/-- 제50조제4항. 이의신청 등 중 수치 기준 ‘90일 이내’. -/
abbrev bound50p4 (days : Nat) : Prop := days ≤ 90

/-- 제55조의2. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound55s2_1 (years : Nat) : Prop := years ≤ 7

/-- 제55조의2. 벌칙 중 수치 기준 ‘7천만원 이하’. -/
abbrev bound55s2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 7

/-- 제55조의3제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items55s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조의3제1항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound55s3p1_1 (years : Nat) : Prop := years ≤ 5

/-- 제55조의3제1항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound55s3p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제55조의3제3항. 벌칙 중 수치 기준 ‘3년 이상’. -/
abbrev bound55s3p3_1 (years : Nat) : Prop := 3 ≤ years

/-- 제55조의3제3항. 벌칙 중 수치 기준 ‘5년 이상’. -/
abbrev bound55s3p3_2 (years : Nat) : Prop := 5 ≤ years

/-- 제55조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items55s4 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제55조의4. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound55s4_1 (years : Nat) : Prop := years ≤ 3

/-- 제55조의4. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound55s4_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제56조제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop := years ≤ 2

/-- 제57조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound57_1 (years : Nat) : Prop := years ≤ 1

/-- 제57조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound57_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제59조. 벌칙 중 수치 기준 ‘50만원 이하’. -/
abbrev bound59 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 50

/-- 제61조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound61s2p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제61조의2제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조의2제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound61s2p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제61조의2제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제3항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound61s2p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제61조의2제4항. 과태료 중 수치 기준 ‘200만원 이하’. -/
abbrev bound61s2p4 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 200

end KoreanLaw.OlderPersons
