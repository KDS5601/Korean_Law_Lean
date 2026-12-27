import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 오존층 보호 등을 위한 특정물질의 관리에 관한 법률 -/

namespace KoreanLaw.Ozone

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정물질» : LegalTerm .ozone :=
  ⟨"특정물질", "제2조제1호", "“특정물질”이란 「오존층 파괴물질에 관한 몬트리올 의정서」(이하 “의정서”라 한다)에 따른 다음 각 목의 물질 중 대통령령으로 정하는 것을 말한다.\n가. 제1종 특정물질: 오존층 파괴물질\n나. 제2종 특정물질: 수소불화탄소(HFCs)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대체물질» : LegalTerm .ozone :=
  ⟨"대체물질", "제2조제2호", "“대체물질”이란 특정물질을 대체하는 물질 및 혼합물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생산량» : LegalTerm .ozone :=
  ⟨"생산량", "제2조제3호", "“생산량”이란 특정물질의 제조 수량에서 다음 각 목의 수량을 모두 뺀 수량을 말한다.\n가. 제12조제1항에 따른 파괴확인을 받은 수량\n나. 화학물질을 제조하는 데에 원료물질로 사용된 수량"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소비량» : LegalTerm .ozone :=
  ⟨"소비량", "제2조제4호", "“소비량”이란 특정물질의 생산량 및 수입량(제3호나목의 수량을 뺀 수량을 말한다. 이하 제11조제2항에서 같다)에서 수출량을 뺀 수량을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산정치» : LegalTerm .ozone :=
  ⟨"산정치", "제2조제5호", "“산정치”란 특정물질의 종류별 수량에 의정서에 따른 특정물질의 종류별 오존파괴지수 또는 지구온난화지수를 곱하여 얻은 각각의 수량을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«특정물질의 사용합리화» : LegalTerm .ozone :=
  ⟨"특정물질의 사용합리화", "제2조제6호", "“특정물질의 사용합리화”란 특정물질을 회수하여 다시 이용하거나 사용량의 절감 및 대체물질의 사용으로 특정물질의 이용효율을 높이는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조제3항. 검사계획의 사전 통지와 긴급성·목적 달성 불가 예외. -/
abbrev inspection (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ leadDays ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 기준한도의 공고 등 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 제조업의 허가 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조. 제조업 허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 제조업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 제조업자의 지위 승계 중 ‘6개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조제3항. 제조업자의 지위 승계 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조. 제조업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조. 제조업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제1호. 제조업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound7i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3호. 제조업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound7i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3호. 제조업 허가의 취소 등 중 ‘6개월 이상’. -/
abbrev bound7i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제8조. 제조업의 휴업ㆍ재개업 및 폐업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의3제1항. 부담금의 면제ㆍ환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의3제2항. 부담금의 면제ㆍ환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의3제3항. 부담금의 면제ㆍ환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의5제3항. 부담금의 징수 방법 등 중 ‘10일 이내’. -/
abbrev bound24s5p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의5제3항. 부담금의 징수 방법 등 중 ‘10일 이내’. -/
abbrev bound24s5p3n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의5제4항. 부담금의 징수 방법 등 중 ‘100분의 3 이내’. -/
abbrev ratio24s5p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제25조제2항. 보고ㆍ검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제32조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Ozone
