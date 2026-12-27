import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 종합부동산세법 -/

namespace KoreanLaw.RealEstateTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«시ㆍ군ㆍ구» : LegalTerm .realEstateTax :=
  ⟨"시ㆍ군ㆍ구", "제2조제1호", "“시ㆍ군ㆍ구”라 함은 「지방자치법」 제2조에 따른 지방자치단체인 시ㆍ군 및 자치구(이하 “시ㆍ군”이라 한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«시장ㆍ군수ㆍ구청장» : LegalTerm .realEstateTax :=
  ⟨"시장ㆍ군수ㆍ구청장", "제2조제2호", "“시장ㆍ군수ㆍ구청장”이라 함은 지방자치단체의 장인 시장ㆍ군수 및 자치구의 구청장(이하 “시장ㆍ군수”라 한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주택» : LegalTerm .realEstateTax :=
  ⟨"주택", "제2조제3호", "“주택”이라 함은 「지방세법」 제104조제3호에 의한 주택을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지» : LegalTerm .realEstateTax :=
  ⟨"토지", "제2조제4호", "“토지”라 함은 「지방세법」 제104조제1호에 따른 토지를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«주택분 재산세» : LegalTerm .realEstateTax :=
  ⟨"주택분 재산세", "제2조제5호", "“주택분 재산세”라 함은 「지방세법」 제105조 및 제107조에 따라 주택에 대하여 부과하는 재산세를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«토지분 재산세» : LegalTerm .realEstateTax :=
  ⟨"토지분 재산세", "제2조제6호", "“토지분 재산세”라 함은 「지방세법」 제105조 및 제107조에 따라 토지에 대하여 부과하는 재산세를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«세대» : LegalTerm .realEstateTax :=
  ⟨"세대", "제2조제8호", "“세대”라 함은 주택 또는 토지의 소유자 및 그 배우자와 그들과 생계를 같이하는 가족으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공시가격» : LegalTerm .realEstateTax :=
  ⟨"공시가격", "제2조제9호", "“공시가격”이라 함은 「부동산 가격공시에 관한 법률」에 따라 가격이 공시되는 주택 및 토지에 대하여 같은 법에 따라 공시된 가액을 말한다. 다만, 같은 법에 따라 가격이 공시되지 아니한 경우에는 「지방세법」 제4조제1항 단서 및 같은 조 제2항에 따른 가액으로 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제2항. 납부기간 개시 전 납부고지서 발급 기한과 구분 기재. -/
abbrev demand (collection separateHousingLandBases separateTaxAmounts noticeIssued : Prop)
    (daysBefore : Nat) : Prop :=
  collection → separateHousingLandBases ∧ separateTaxAmounts ∧ noticeIssued ∧ 5 ≤ daysBefore

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조의2. 신탁주택 관련 수탁자의 물적납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제4항. 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제1호. 세율 및 세액 중 ‘3억원 이하’(원 단위). -/
abbrev amount9p1i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘6억원 이하’(원 단위). -/
abbrev amount9p1i1n2 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘6억원 초과’(원 단위). -/
abbrev amount9p1i1n3 (won : Nat) : Prop :=
  won > 600000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘12억원 이하’(원 단위). -/
abbrev amount9p1i1n4 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘12억원 초과’(원 단위). -/
abbrev amount9p1i1n5 (won : Nat) : Prop :=
  won > 1200000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘25억원 이하’(원 단위). -/
abbrev amount9p1i1n6 (won : Nat) : Prop :=
  won ≤ 2500000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘25억원 초과’(원 단위). -/
abbrev amount9p1i1n7 (won : Nat) : Prop :=
  won > 2500000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘50억원 이하’(원 단위). -/
abbrev amount9p1i1n8 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘50억원 초과’(원 단위). -/
abbrev amount9p1i1n9 (won : Nat) : Prop :=
  won > 5000000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘94억원 이하’(원 단위). -/
abbrev amount9p1i1n10 (won : Nat) : Prop :=
  won ≤ 9400000000

/-- 제9조제1항제1호. 세율 및 세액 중 ‘94억원 초과’(원 단위). -/
abbrev amount9p1i1n11 (won : Nat) : Prop :=
  won > 9400000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘3억원 이하’(원 단위). -/
abbrev amount9p1i2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘6억원 이하’(원 단위). -/
abbrev amount9p1i2n2 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘6억원 초과’(원 단위). -/
abbrev amount9p1i2n3 (won : Nat) : Prop :=
  won > 600000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘12억원 이하’(원 단위). -/
abbrev amount9p1i2n4 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘12억원 초과’(원 단위). -/
abbrev amount9p1i2n5 (won : Nat) : Prop :=
  won > 1200000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘25억원 이하’(원 단위). -/
abbrev amount9p1i2n6 (won : Nat) : Prop :=
  won ≤ 2500000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘25억원 초과’(원 단위). -/
abbrev amount9p1i2n7 (won : Nat) : Prop :=
  won > 2500000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘50억원 이하’(원 단위). -/
abbrev amount9p1i2n8 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘50억원 초과’(원 단위). -/
abbrev amount9p1i2n9 (won : Nat) : Prop :=
  won > 5000000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘94억원 이하’(원 단위). -/
abbrev amount9p1i2n10 (won : Nat) : Prop :=
  won ≤ 9400000000

/-- 제9조제1항제2호. 세율 및 세액 중 ‘94억원 초과’(원 단위). -/
abbrev amount9p1i2n11 (won : Nat) : Prop :=
  won > 9400000000

/-- 제9조제6항. 세율 및 세액 중 ‘60세 이상’. -/
abbrev bound9p6 (age : Nat) : Prop :=
  age ≥ 60

/-- 제9조제6항. 세율 및 세액 중 ‘60세 이상’. -/
abbrev bound9p6n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제9조제6항. 세율 및 세액 중 ‘65세 미만’. -/
abbrev bound9p6n3 (age : Nat) : Prop :=
  age < 65

/-- 제9조제6항. 세율 및 세액 중 ‘65세 이상’. -/
abbrev bound9p6n4 (age : Nat) : Prop :=
  age ≥ 65

/-- 제9조제6항. 세율 및 세액 중 ‘70세 미만’. -/
abbrev bound9p6n5 (age : Nat) : Prop :=
  age < 70

/-- 제9조제6항. 세율 및 세액 중 ‘70세 이상’. -/
abbrev bound9p6n6 (age : Nat) : Prop :=
  age ≥ 70

/-- 제9조제7항. 세율 및 세액 중 ‘60세 이상’. -/
abbrev bound9p7 (age : Nat) : Prop :=
  age ≥ 60

/-- 제9조제8항. 세율 및 세액 중 ‘5년 이상’. -/
abbrev bound9p8 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제8항. 세율 및 세액 중 ‘5년 이상 10년 미만’. -/
abbrev bound9p8n2 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 10

/-- 제9조제8항. 세율 및 세액 중 ‘10년 이상 15년 미만’. -/
abbrev bound9p8n3 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 15

/-- 제9조제8항. 세율 및 세액 중 ‘15년 이상’. -/
abbrev bound9p8n4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제9조제9항. 세율 및 세액 중 ‘5년 이상’. -/
abbrev bound9p9 (years : Nat) : Prop :=
  years ≥ 5

/-- 제12조의2. 신탁토지 관련 수탁자의 물적납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 세율 및 세액 중 ‘15억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 1500000000

/-- 제14조제1항. 세율 및 세액 중 ‘45억원 이하’(원 단위). -/
abbrev amount14p1n2 (won : Nat) : Prop :=
  won ≤ 4500000000

/-- 제14조제1항. 세율 및 세액 중 ‘45억원 초과’(원 단위). -/
abbrev amount14p1n3 (won : Nat) : Prop :=
  won > 4500000000

/-- 제14조제4항. 세율 및 세액 중 ‘200억원 이하’(원 단위). -/
abbrev amount14p4 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제14조제4항. 세율 및 세액 중 ‘400억원 이하’(원 단위). -/
abbrev amount14p4n2 (won : Nat) : Prop :=
  won ≤ 40000000000

/-- 제14조제4항. 세율 및 세액 중 ‘400억원 초과’(원 단위). -/
abbrev amount14p4n3 (won : Nat) : Prop :=
  won > 40000000000

/-- 제17조제5항. 결정과 경정 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 분납 중 ‘6개월 이내’. -/
abbrev bound20 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의2제1항. 납부유예 중 각 호의 결합(모두). -/
abbrev allItems20s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제20조의2제1항제2호. 납부유예 중 ‘60세 이상’. -/
abbrev bound20s2p1i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제20조의2제1항제2호. 납부유예 중 ‘5년 이상’. -/
abbrev bound20s2p1i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조의2제3항. 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항. 과세자료의 제공 중 ‘10일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제2항. 과세자료의 제공 중 ‘매년’의 주기. -/
abbrev annual21p2 (years : Nat) : Prop :=
  years = 1

/-- 제21조제3항. 과세자료의 제공 중 ‘매년’의 주기. -/
abbrev annual21p3 (years : Nat) : Prop :=
  years = 1

/-- 제21조제5항. 과세자료의 제공 중 ‘10일 이내’. -/
abbrev bound21p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조제2항. 시장ㆍ군수의 협조의무 중 ‘20일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 20

end KoreanLaw.RealEstateTax
