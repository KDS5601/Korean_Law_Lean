import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건설근로자의 고용개선 등에 관한 법률 -/

namespace KoreanLaw.ConstructionWorkers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .constructionWorkers :=
  ⟨"사업주", "제2조제1호", "“사업주(事業主)”란 근로자를 고용하여 대통령령으로 정하는 건설업(이하 “건설업”이라 한다)을 하는 자로서 관계 법령에 따라 면허ㆍ허가ㆍ등록 등을 받거나 한 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건설근로자» : LegalTerm .constructionWorkers :=
  ⟨"건설근로자", "제2조제2호", "“건설근로자”란 「근로기준법」 제2조에 따른 근로자로서 건설업에 종사하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«원수급인» : LegalTerm .constructionWorkers :=
  ⟨"원수급인", "제2조제3호", "“원수급인(元受給人)”이란 발주자로부터 건설업의 공사를 도급받은 사업주를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .constructionWorkers :=
  ⟨"하수급인", "제2조제4호", "“하수급인(下受給人)”이란 원수급인으로부터 건설업의 공사를 도급받은 사업주와 그로부터 건설업의 공사를 도급받은 사업주를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«퇴직공제» : LegalTerm .constructionWorkers :=
  ⟨"퇴직공제", "제2조제5호", "“퇴직공제(退職共濟)”란 사업주가 건설근로자를 피공제자로 하여 건설근로자공제회에 공제부금(共濟賦金)을 내고 그 피공제자가 건설업에서 퇴직하는 등의 경우에 건설근로자공제회가 퇴직공제금을 지급하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의3제3항. 도급인이 임금 지급내역 확인 결과 미지급을 발견한 경우의 통보 의무. -/
abbrev notifyNonpayment (recordsChecked unpaid notifiedMinister : Prop) : Prop :=
  recordsChecked ∧ unpaid → notifiedMinister

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 건설근로자 고용개선 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 건설근로자 고용개선 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조의4제2항. 건설근로자의 기능등급별 구분 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의4제3항. 이사회 중 ‘20명 이내’. -/
abbrev bound9s4p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조의5제2항. 사업계획과 예산ㆍ결산 중 ‘2개월 이내’. -/
abbrev bound9s5p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제10조의4제1항. 퇴직공제 관계의 신고 중 ‘14일 이내’. -/
abbrev bound10s4p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조. 피공제자의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 공제부금의 납부 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항제1호. 퇴직공제금의 지급 중 ‘12개월 이상’. -/
abbrev bound14p1i1 (months : Nat) : Prop :=
  months ≥ 12

/-- 제14조제1항제2호. 퇴직공제금의 지급 중 ‘12개월 미만’. -/
abbrev bound14p1i2 (months : Nat) : Prop :=
  months < 12

/-- 제14조제2항. 퇴직공제금의 지급 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조의2. 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 퇴직공제의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1호. 퇴직공제의 탈퇴 중 ‘4분의 3 이상’. -/
abbrev ratio18i1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제23조제3항. 지도감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제1항. 관계기관에 대한 협조요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제1항. 관계기관에 대한 협조요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제26조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제26조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item5 item6 : Prop) : Prop :=
  item1 ∨ item5 ∨ item6

/-- 제26조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ConstructionWorkers
