import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비상사태등에 대비하기 위한 해운 및 항만 기능 유지에 관한 법률 -/

namespace KoreanLaw.EmergencyShipping

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«비상사태등» : LegalTerm .emergencyShipping :=
  ⟨"비상사태등", "제2조제1호", "“비상사태등”이란 전시ㆍ사변 또는 이에 준하는 비상사태 및 해운업체의 파산 등 해운 및 항만 기능에 중대한 장애가 발생하여 수출입 화물의 수송이 정지되거나, 항만에서의 선박 입항 및 출항이 불가능하여 국민 경제에 심각한 피해가 예상되는 경우로 다음 각 목의 경우를 말한다.\n가. 「비상대비에 관한 법률」에 따른 비상사태\n나. 「항만법」 제4조에 따른 항만정책심의회가 심의하여 정한 경우\n다. 그 밖에 해운 및 항만 기능에 대통령령으로 정하는 중대한 장애가 발생한 경우"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가필수선박» : LegalTerm .emergencyShipping :=
  ⟨"국가필수선박", "제2조제2호", "“국가필수선박”이란 비상사태등이 발생하는 경우 국민경제에 긴요한 물자와 군수물자를 수송하기 위하여 제5조제1항에 따라 지정된 선박을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항만운영협약» : LegalTerm .emergencyShipping :=
  ⟨"항만운영협약", "제2조제3호", "“항만운영협약”이란 비상사태등이 발생하는 경우 선박의 입항ㆍ출항 및 화물의 하역 등 항만 기능을 유지하기 위하여 해양수산부장관이 제10조제1항에 따라 같은 항 각 호의 자와 체결한 협약을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 해운ㆍ항만 기능 유지에 관한 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제17조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제16조제2항에 따라 위탁받은 업무에 종사하는 기관이나 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 해운ㆍ항만 기능 유지에 관한 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 해운ㆍ항만 기능 유지에 관한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조제5항. 해운ㆍ항만 기능 유지에 관한 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 국가필수선박의 지정 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조. 교육훈련 중 ‘1회 이상’. -/
abbrev bound7 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제1항. 국가필수선박의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 항만운영협약의 체결 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 항만운영협약의 해약 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 손실보상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제18조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EmergencyShipping
