import KoreanLaw.Core

/-! 청소년 보호법 -/

namespace KoreanLaw.YouthProtection

/-- 제2조제1호. 19세가 되는 해의 1월 1일부터 제외한다. -/
abbrev youth (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  age < 19 ∧ ¬ reachedYearOfNineteenthBirthday

/-- 제6조. 다른 법률과의 관계. -/
abbrev priority (criminalPunishmentForHarmfulEnvironment thisActFirst : Prop) : Prop :=
  criminalPunishmentForHarmfulEnvironment → thisActFirst

/-- 제7조제3항. 청소년유해매체물의 심의ㆍ결정 중 각 호의 결합(어느 하나). -/
abbrev items7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제5항. 청소년유해매체물의 심의ㆍ결정 중 각 호의 결합(어느 하나). -/
abbrev items7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 청소년유해매체물의 심의 기준 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제3항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p3_1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제3항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p3_2 (days : Nat) : Prop := days ≤ 30

/-- 제14조제1항. 포장 의무. -/
abbrev packaging (harmfulMedium canPackage packaged equivalentMeasuresPrepared implemented : Prop) : Prop :=
  harmfulMedium → ((canPackage → packaged) ∧ (¬ canPackage → equivalentMeasuresPrepared ∧ implemented))

/-- 제17조제2항. 구분ㆍ격리 등 중 각 호의 결합(어느 하나). -/
abbrev items17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 광고선전 제한 중 각 호의 결합(어느 하나). -/
abbrev items19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 정보통신망을 통한 청소년유해매체물 제공자 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev items23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 인터넷게임 이용자의 친권자등의 동의 중 수치 기준 ‘16세 미만’. -/
abbrev bound24p1 (age : Nat) : Prop := age < 16

/-- 제25조제1항. 인터넷게임 제공자의 고지 의무 중 수치 기준 ‘16세 미만’. -/
abbrev bound25p1 (age : Nat) : Prop := age < 16

/-- 제28조제5항. 청소년유해약물등의 판매ㆍ대여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev items28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제7항. 청소년유해약물등의 판매ㆍ대여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev items28p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 청소년유해행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev items30 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제33조제1항. 청소년보호종합대책의 수립 등 중 수치 기준 ‘3년마다’. -/
abbrev bound33p1 (years : Nat) : Prop := years = 3

/-- 제34조의2제2항. 환각물질 중독치료 등 중 수치 기준 ‘1개월 이내’. -/
abbrev bound34s2p2 (months : Nat) : Prop := months ≤ 1

/-- 제34조의2제3항. 환각물질 중독치료 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound34s2p3 (months : Nat) : Prop := months ≤ 6

/-- 제37조제1항. 위원회의 구성 중 수치 기준 ‘11명 이내’. -/
abbrev bound37p1 (people : Nat) : Prop := people ≤ 11

/-- 제37조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev items37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘30일 이내’. -/
abbrev bound39p2_1 (days : Nat) : Prop := days ≤ 30

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘3개월 미만’. -/
abbrev bound39p2_2 (months : Nat) : Prop := months < 3

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘8명 이상’. -/
abbrev bound39p2_3 (people : Nat) : Prop := 8 ≤ people

/-- 제40조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 수거ㆍ파기 중 각 호의 결합(어느 하나). -/
abbrev items44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev items45p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제49조제1항. 신고 중 각 호의 결합(어느 하나). -/
abbrev items49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과징금 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound54p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제54조제2항. 과징금 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound54p2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제55조. 벌칙 중 수치 기준 ‘1년 이상’. -/
abbrev bound55_1 (years : Nat) : Prop := 1 ≤ years

/-- 제55조. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound55_2 (years : Nat) : Prop := years ≤ 10

/-- 제56조. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound56 (years : Nat) : Prop := years ≤ 10

/-- 제57조. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound57 (years : Nat) : Prop := years ≤ 5

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items58 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound58_1 (years : Nat) : Prop := years ≤ 3

/-- 제58조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound58_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제59조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound59_1 (years : Nat) : Prop := years ≤ 2

/-- 제59조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound59_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제60조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound60 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제61조제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound61p1_1 (years : Nat) : Prop := years ≤ 2

/-- 제61조제1항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound61p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제61조제2항. 벌칙 중 수치 기준 ‘300만원 이하’. -/
abbrev bound61p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제62조. 양벌규정 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound62 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제64조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound64p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items64p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제2항. 과태료 중 수치 기준 ‘100만원 이하’. -/
abbrev bound64p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 100

end KoreanLaw.YouthProtection
