import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우편법 -/

namespace KoreanLaw.PostalServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1호. 정의 선언. -/
def «정의».«우편물» : LegalTerm .postalServices :=
  ⟨"우편물", "제1조의2제1호", "“우편물”이란 통상우편물과 소포우편물을 말한다."⟩

/-- 제1조의2제2호. 정의 선언. -/
def «정의».«통상우편물» : LegalTerm .postalServices :=
  ⟨"통상우편물", "제1조의2제2호", "“통상우편물”이란 서신(書信) 등 의사전달물, 통화(송금통지서를 포함한다) 및 소형포장우편물을 말한다."⟩

/-- 제1조의2제3호. 정의 선언. -/
def «정의».«소포우편물» : LegalTerm .postalServices :=
  ⟨"소포우편물", "제1조의2제3호", "“소포우편물”이란 통상우편물 외의 물건을 포장한 우편물을 말한다."⟩

/-- 제1조의2제4호. 정의 선언. -/
def «정의».«우편요금» : LegalTerm .postalServices :=
  ⟨"우편요금", "제1조의2제4호", "“우편요금”이란 우편물의 발송인이나 수취인이 그 송달의 대가로 우편관서에 내야 하는 금액을 말한다."⟩

/-- 제1조의2제5호. 정의 선언. -/
def «정의».«우표» : LegalTerm .postalServices :=
  ⟨"우표", "제1조의2제5호", "“우표”란 우편요금의 선납과 우표수집 취미의 문화를 확산시키기 위하여 발행하는 증표를 말한다."⟩

/-- 제1조의2제6호. 정의 선언. -/
def «정의».«우편요금을 표시하는 증표» : LegalTerm .postalServices :=
  ⟨"우편요금을 표시하는 증표", "제1조의2제6호", "“우편요금을 표시하는 증표”란 우편엽서, 항공서신, 우편요금 표시 인영(印影)이 인쇄된 봉투(연하장이나 인사장이 딸린 것을 포함한다)를 말한다."⟩

/-- 제1조의2제7호. 정의 선언. -/
def «정의».«서신» : LegalTerm .postalServices :=
  ⟨"서신", "제1조의2제7호", "“서신”이란 의사전달을 위하여 특정인이나 특정 주소로 송부하는 것으로서 문자ㆍ기호ㆍ부호 또는 그림 등으로 표시한 유형의 문서 또는 전단을 말한다. 다만, 신문, 정기간행물, 서적, 상품안내서 등 대통령령으로 정하는 것은 제외한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 납부 기일부터 6개월 내 고지 흠결에 따른 납부의무 소멸과 불법 면탈 예외. -/
abbrev feeExtinction (notifiedInSixMonths evadedIllegally extinguished : Prop) : Prop :=
  ¬notifiedInSixMonths ∧ ¬evadedIllegally → extinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제6항. 경영주체와 사업의 독점 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조의2. 「화물자동차 운수사업법」의 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의2제1항. 우편물의 운송 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의2제2항. 우편업무의 전자화 중 각 호의 결합(모두). -/
abbrev allItems15s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제31조의2제2항. 우편물의 전송 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 손해배상의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조의4. 휴업ㆍ폐업 등의 신고 중 ‘30일 이상’. -/
abbrev bound45s4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제45조의6제1항. 영업소의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조의6제1항. 영업소의 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound45s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조의7제1항. 보고 및 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 사업독점권 침해의 죄 중 ‘3년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조제1항. 사업독점권 침해의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조. 우편특권 침해의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조. 우편특권 침해의 죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제47조의2. 전시 우편특권 침해의 죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount47s2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제48조제1항. 우편물 등 개봉 훼손의 죄 중 ‘3년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 우편물 등 개봉 훼손의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조제2항. 우편물 등 개봉 훼손의 죄 중 ‘5년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조제2항. 우편물 등 개봉 훼손의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조제1항. 우편전용 물건 손상의 죄 중 ‘3년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항. 우편전용 물건 손상의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제2항. 우편전용 물건 손상의 죄 중 ‘5년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제2항. 우편전용 물건 손상의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조. 우편취급 거부의 죄 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 우편취급 거부의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제1항. 서신의 비밀침해의 죄 중 ‘3년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조제1항. 서신의 비밀침해의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조제2항. 서신의 비밀침해의 죄 중 ‘5년 이하’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조제2항. 서신의 비밀침해의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조의2. 비밀 누설의 죄 중 ‘5년 이하’. -/
abbrev bound51s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조의2. 비밀 누설의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조. 우편금지물품 발송의 죄 중 ‘2년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 2

/-- 제52조. 우편금지물품 발송의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제1항. 우표를 떼어낸 죄 중 ‘50만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제54조제2항. 우표를 떼어낸 죄 중 ‘1년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제2항. 우표를 떼어낸 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조의2제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조의2제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조의2제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조의2제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조의2제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount54s2p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.PostalServices
