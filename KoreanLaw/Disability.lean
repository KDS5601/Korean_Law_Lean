import KoreanLaw.Core

/-! 장애인복지법 -/

namespace KoreanLaw.Disability

/-- 제2조제1항. 장애인의 정의 등. -/
abbrev disability (physicalImpairment mentalImpairment longTerm substantialDailyLimitation substantialSocialLimitation : Prop) : Prop :=
  (physicalImpairment ∨ mentalImpairment) ∧ longTerm ∧ (substantialDailyLimitation ∨ substantialSocialLimitation)

/-- 제2조제2항. 장애인의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev items2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제4항. 장애인의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev items2p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제10조의2제1항. 장애인정책종합계획 중 수치 기준 ‘5년마다’. -/
abbrev bound10s2p1 (years : Nat) : Prop := years = 5

/-- 제10조의2제2항. 장애인정책종합계획 중 각 호의 결합(모두). -/
abbrev items10s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제10조의2제3항. 장애인정책종합계획 중 주기 ‘매년’. -/
def intervalYears10s2p3 : Nat := 1

/-- 제10조의2제5항. 장애인정책종합계획 중 주기 ‘매년’. -/
def intervalYears10s2p5 : Nat := 1

/-- 제25조제2항. 사회적 인식개선 등 중 주기 ‘매년’. -/
def intervalYears25p2 : Nat := 1

/-- 제25조제3항. 사회적 인식개선 등 중 주기 ‘매년’. -/
def intervalYears25p3 : Nat := 1

/-- 제25조의2제3항. 인식개선교육의 위탁 등 중 수치 기준 ‘1명 이상’. -/
abbrev bound25s2p3 (people : Nat) : Prop := 1 ≤ people

/-- 제25조의2제4항. 인식개선교육의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev items25s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제3항. 장애인 가족 지원 중 각 호의 결합(어느 하나). -/
abbrev items30s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound31p1 (years : Nat) : Prop := years = 3

/-- 제32조의2제1항. 재외동포 및 외국인의 장애인 등록 중 각 호의 결합(어느 하나). -/
abbrev items32s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의3제1항. 장애인 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items32s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의3제2항. 장애인 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items32s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제2항. 국유ㆍ공유 재산의 우선매각이나 유상ㆍ무상 대여 중 수치 기준 ‘2년 이내’. -/
abbrev bound48p2 (years : Nat) : Prop := years ≤ 2

/-- 제51조제1항. 자녀교육비 및 장애수당등의 환수 중 각 호의 결합(어느 하나). -/
abbrev items51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조의3제6항. 장애인관련기관에의 취업제한 등 중 수치 기준 ‘1회 이상’. -/
abbrev bound59s3p6 (times : Nat) : Prop := 1 ≤ times

/-- 제59조의3제11항. 장애인관련기관에의 취업제한 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound59s3p11 (months : Nat) : Prop := months ≤ 3

/-- 제59조의4제2항. 장애인학대 및 장애인 대상 성범죄 신고의무와 절차 중 각 호의 결합(어느 하나). -/
abbrev items59s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 item25 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24 ∨ item25

/-- 제59조의7제2항. 응급조치의무 등 중 각 호의 결합(어느 하나). -/
abbrev items59s7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제59조의9. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev items59s9 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제59조의17제1항. 장애인권익옹호기관의 성과평가 등 중 수치 기준 ‘3년마다’. -/
abbrev bound59s17p1 (years : Nat) : Prop := years = 3

/-- 제60조의5제2항. 상속인 없는 재산의 처리 중 수치 기준 ‘3개월 이상’. -/
abbrev bound60s5p2 (months : Nat) : Prop := 3 ≤ months

/-- 제62조제1항. 시설의 개선, 사업의 정지, 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev items62p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조제1항. 의지ㆍ보조기제조업의 개설사실의 통보 등 중 수치 기준 ‘7일 이내’. -/
abbrev bound69p1 (days : Nat) : Prop := days ≤ 7

/-- 제69조제2항. 의지ㆍ보조기제조업의 개설사실의 통보 등 중 수치 기준 ‘1명 이상’. -/
abbrev bound69p2 (people : Nat) : Prop := 1 ≤ people

/-- 제70조제1항. 의지ㆍ보조기 제조업소의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev items70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제1항. 의지ㆍ보조기 기사자격증 교부 등 중 각 호의 결합(어느 하나). -/
abbrev items72p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제1항. 응시자격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev items74p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev items76 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제77조. 자격정지 중 각 호의 결합(어느 하나). -/
abbrev items77 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제77조. 자격정지 중 수치 기준 ‘6개월 이내’. -/
abbrev bound77 (months : Nat) : Prop := months ≤ 6

/-- 제83조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev items83s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제84조제2항. 이의신청 중 수치 기준 ‘90일 이내’. -/
abbrev bound84p2_1 (days : Nat) : Prop := days ≤ 90

/-- 제84조제2항. 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound84p2_2 (days : Nat) : Prop := days ≤ 60

/-- 제84조제3항. 이의신청 중 수치 기준 ‘30일 이내’. -/
abbrev bound84p3 (days : Nat) : Prop := days ≤ 30

/-- 제86조제1항. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound86p1_1 (years : Nat) : Prop := years ≤ 10

/-- 제86조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound86p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제86조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound86p2_1 (years : Nat) : Prop := years ≤ 7

/-- 제86조제2항. 벌칙 중 수치 기준 ‘7천만원 이하’. -/
abbrev bound86p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 7

/-- 제86조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제3항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound86p3_1 (years : Nat) : Prop := years ≤ 5

/-- 제86조제3항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound86p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제86조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제4항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound86p4_1 (years : Nat) : Prop := years ≤ 3

/-- 제86조제4항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound86p4_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제86조제5항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound86p5_1 (years : Nat) : Prop := years ≤ 1

/-- 제86조제5항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound86p5_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제86조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조의2제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound86s2p1_1 (years : Nat) : Prop := years ≤ 2

/-- 제86조의2제1항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound86s2p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제86조의2제2항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound86s2p2_1 (years : Nat) : Prop := years ≤ 1

/-- 제86조의2제2항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound86s2p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제87조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound87_1 (years : Nat) : Prop := years ≤ 1

/-- 제87조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound87_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제88조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound88 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제90조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items90p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound90p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제90조제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound90p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제90조제3항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound90p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

end KoreanLaw.Disability
