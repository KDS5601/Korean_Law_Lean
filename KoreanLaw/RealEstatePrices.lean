import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산 가격공시에 관한 법률 -/

namespace KoreanLaw.RealEstatePrices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주택» : LegalTerm .realEstatePrices :=
  ⟨"주택", "제2조제1호", "\"주택\"이란 「주택법」 제2조제1호에 따른 주택을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .realEstatePrices :=
  ⟨"공동주택", "제2조제2호", "\"공동주택\"이란 「주택법」 제2조제3호에 따른 공동주택을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«단독주택» : LegalTerm .realEstatePrices :=
  ⟨"단독주택", "제2조제3호", "\"단독주택\"이란 공동주택을 제외한 주택을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«비주거용 부동산» : LegalTerm .realEstatePrices :=
  ⟨"비주거용 부동산", "제2조제4호", "\"비주거용 부동산\"이란 주택을 제외한 건축물이나 건축물과 그 토지의 전부 또는 일부를 말하며 다음과 같이 구분한다.\n가. 비주거용 집합부동산: 「집합건물의 소유 및 관리에 관한 법률」에 따라 구분소유되는 비주거용 부동산\n나. 비주거용 일반부동산: 가목을 제외한 비주거용 부동산"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«적정가격» : LegalTerm .realEstatePrices :=
  ⟨"적정가격", "제2조제5호", "\"적정가격\"이란 토지, 주택 및 비주거용 부동산에 대하여 통상적인 시장에서 정상적인 거래가 이루어지는 경우 성립될 가능성이 가장 높다고 인정되는 가격을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«중앙부동산가격공시위원회» : Institution .realEstatePrices :=
  ⟨"중앙부동산가격공시위원회", "제24조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 국토교통부장관 소속으로 중앙부동산가격공시위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다.\n1. 부동산 가격공시 관계 법령의 제정ㆍ개정에 관한 사항 중 국토교통부장관이 심의에 부치는 사항\n2. 제3조에 따른 표준지의 선정 및 관리지침\n3. 제3조에 따라 조사ㆍ평가된 표준지공시지가\n4. 제7조에 따른 표준지공시지가에 대한 이의신청에 관한 사항\n5. 제16조에 따른 표준주택의 선정 및 관리지침\n6. 제16조에 따라 조사ㆍ산정된 표준주택가격\n7. 제16조에 따른 표준주택가격에 대한 이의신청에 관한 사항\n8. 제18조에 따른 공동주택의 조사 및 산정지침\n9. 제18조에 따라 조사ㆍ산정된 공동주택가격\n10. 제18조에 따른 공동주택가격에 대한 이의신청에 관한 사항\n11. 제20조에 따른 비주거용 표준부동산의 선정 및 관리지침\n12. 제20조에 따라 조사ㆍ산정된 비주거용 표준부동산가격\n13. 제20조에 따른 비주거용 표준부동산가격에 대한 이의신청에 관한 사항\n14. 제22조에 따른 비주거용 집합부동산의 조사 및 산정 지침\n15. 제22조에 따라 조사ㆍ산정된 비주거용 집합부동산가격\n16. 제22조에 따른 비주거용 집합부동산가격에 대한 이의신청에 관한 사항\n17. 제26조의2에 따른 계획 수립에 관한 사항\n18. 그 밖에 부동산정책에 관한 사항 등 국토교통부장관이 심의에 부치는 사항"⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구부동산가격공시위원회» : Institution .realEstatePrices :=
  ⟨"시ㆍ군ㆍ구부동산가격공시위원회", "제25조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 시장ㆍ군수 또는 구청장 소속으로 시ㆍ군ㆍ구부동산가격공시위원회를 둔다.\n1. 제10조에 따른 개별공시지가의 결정에 관한 사항\n2. 제11조에 따른 개별공시지가에 대한 이의신청에 관한 사항\n3. 제17조에 따른 개별주택가격의 결정에 관한 사항\n4. 제17조에 따른 개별주택가격에 대한 이의신청에 관한 사항\n5. 제21조에 따른 비주거용 개별부동산가격의 결정에 관한 사항\n6. 제21조에 따른 비주거용 개별부동산가격에 대한 이의신청에 관한 사항\n7. 그 밖에 시장ㆍ군수 또는 구청장이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 표준지공시지가의 조사ㆍ평가 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조. 표준지공시지가의 공시사항 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 표준지공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 표준지공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 개별공시지가의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 개별공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 개별공시지가에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 표준주택가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 표준주택가격의 조사ㆍ산정 및 공시 등 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제17조제1항. 개별주택가격의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제3항. 개별주택가격의 결정ㆍ공시 등 중 각 호의 결합(모두). -/
abbrev allItems17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제1항. 공동주택가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 비주거용 표준부동산가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 비주거용 표준부동산가격의 조사ㆍ산정 및 공시 등 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조제1항. 비주거용 개별부동산가격의 결정ㆍ공시 등 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제3항. 비주거용 개별부동산가격의 결정ㆍ공시 등 중 각 호의 결합(모두). -/
abbrev allItems21p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제22조제1항. 비주거용 집합부동산가격의 조사ㆍ산정 및 공시 등 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 중앙부동산가격공시위원회 중 ‘20명 이내’. -/
abbrev bound24p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제24조제4항. 중앙부동산가격공시위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제4항. 중앙부동산가격공시위원회 중 ‘6명 이내’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≤ 6

/-- 제24조제4항제3호. 중앙부동산가격공시위원회 중 ‘10년 이상’. -/
abbrev bound24p4i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제26조제1항. 공시보고서의 제출 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.RealEstatePrices
