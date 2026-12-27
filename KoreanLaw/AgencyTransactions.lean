import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대리점거래의 공정화에 관한 법률 -/

namespace KoreanLaw.AgencyTransactions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대리점거래» : LegalTerm .agencyTransactions :=
  ⟨"대리점거래", "제2조제1호", "\"대리점거래\"란 공급업자와 대리점 사이에 상품 또는 용역의 재판매 또는 위탁판매를 위하여 행하여지는 거래로서 일정 기간 지속되는 계약을 체결하여 반복적으로 행하여지는 거래를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공급업자» : LegalTerm .agencyTransactions :=
  ⟨"공급업자", "제2조제2호", "\"공급업자\"란 생산 또는 구매한 상품 또는 용역을 대리점에게 공급하는 사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대리점» : LegalTerm .agencyTransactions :=
  ⟨"대리점", "제2조제3호", "\"대리점\"이란 공급업자로부터 상품 또는 용역을 공급받아 불특정다수의 소매업자 또는 소비자에게 재판매 또는 위탁판매 하는 사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«반품» : LegalTerm .agencyTransactions :=
  ⟨"반품", "제2조제4호", "\"반품\"이란 대리점이 공급받은 상품을 되돌려 주거나 대리점의 다른 상품과 바꾸는 등 형식에 상관없이 공급받은 상품을 공급업자에게 실질적으로 되돌려주는 모든 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«판매장려금» : LegalTerm .agencyTransactions :=
  ⟨"판매장려금", "제2조제5호", "\"판매장려금\"이란 명칭에 상관없이 상품의 판매촉진을 위하여 공급업자가 대리점에게 지급하는 경제적 이익을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«대리점 분쟁조정협의회» : Institution .agencyTransactions :=
  ⟨"대리점 분쟁조정협의회", "제13조제1항", .required, "대리점거래에 관한 분쟁을 조정하기 위하여 「독점규제 및 공정거래에 관한 법률」 제72조제1항에 따른 한국공정거래조정원(이하 \"조정원\"이라 한다)에 대리점 분쟁조정협의회(이하 \"협의회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제2항. 적용제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의4제3항. 대리점거래에 대한 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의4제3항. 대리점거래에 대한 교육 등 중 ‘3개월 이내’. -/
abbrev bound12s4p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제3항. 협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제7항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제5항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의2제2항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems24s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조의2제3항. 동의의결 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의3제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount24s3p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제26조의2제3항. 포상금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제3항. 포상금의 지급 등 중 ‘30일 이내’. -/
abbrev bound26s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제32조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount32p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p1n3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p1n4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount32p1n5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조제1항제2호. 과태료 중 ‘2회 이상’. -/
abbrev bound32p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제32조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p2n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p2n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AgencyTransactions
