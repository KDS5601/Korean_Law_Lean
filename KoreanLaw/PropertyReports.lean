import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산 거래신고 등에 관한 법률 -/

namespace KoreanLaw.PropertyReports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부동산» : LegalTerm .propertyReports :=
  ⟨"부동산", "제2조제1호", "“부동산”이란 토지 또는 건축물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부동산등» : LegalTerm .propertyReports :=
  ⟨"부동산등", "제2조제2호", "“부동산등”이란 부동산 또는 부동산을 취득할 수 있는 권리를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«거래당사자» : LegalTerm .propertyReports :=
  ⟨"거래당사자", "제2조제3호", "“거래당사자”란 부동산등의 매수인과 매도인을 말하며, 제4호에 따른 외국인등을 포함한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«임대차계약당사자» : LegalTerm .propertyReports :=
  ⟨"임대차계약당사자", "제2조제3호의2", "“임대차계약당사자”란 부동산등의 임대인과 임차인을 말하며, 제4호에 따른 외국인등을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인등» : LegalTerm .propertyReports :=
  ⟨"외국인등", "제2조제4호", "“외국인등”이란 다음 각 목의 어느 하나에 해당하는 개인ㆍ법인 또는 단체를 말한다.\n가. 대한민국의 국적을 보유하고 있지 아니한 개인\n나. 외국의 법령에 따라 설립된 법인 또는 단체\n다. 사원 또는 구성원의 2분의 1 이상이 가목에 해당하는 자인 법인 또는 단체\n라. 업무를 집행하는 사원이나 이사 등 임원의 2분의 1 이상이 가목에 해당하는 자인 법인 또는 단체\n마. 가목에 해당하는 사람이나 나목에 해당하는 법인 또는 단체가 자본금의 2분의 1 이상이나 의결권의 2분의 1 이상을 가지고 있는 법인 또는 단체\n바. 외국 정부\n사. 대통령령으로 정하는 국제기구"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 대상 계약의 소재지 관할 신고관청에 대한 30일 내 신고 원칙. 국가등이 일방일 때의 단서. -/
abbrev reporting (elapsedDays : Nat) (competentOffice publicParty byPublicParty joint : Prop) : Prop
    :=
  elapsedDays ≤ 30 ∧ competentOffice ∧
    ((publicParty ∧ byPublicParty) ∨ (¬publicParty ∧ joint))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 부동산 거래의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제1항. 부동산 거래의 신고 중 ‘30일 이내’. -/
abbrev bound3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제3조의2제1항. 부동산 거래의 해제등 신고 중 ‘30일 이내’. -/
abbrev bound3s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제4항. 신고 내용의 조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제1항. 주택 임대차 계약의 신고 중 ‘30일 이내’. -/
abbrev bound6s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의3제1항. 주택 임대차 계약의 변경 및 해제 신고 중 ‘30일 이내’. -/
abbrev bound6s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 외국인등의 부동산 취득ㆍ보유 신고 중 ‘60일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제2항. 외국인등의 부동산 취득ㆍ보유 신고 중 ‘6개월 이내’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제3항. 외국인등의 부동산 취득ㆍ보유 신고 중 ‘6개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항. 외국인등의 토지거래 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제10조제1항. 토지거래허가구역의 지정 중 ‘5년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제4항. 토지거래허가구역의 지정 중 ‘7일 이상’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≥ 7

/-- 제11조제2항. 허가구역 내 토지거래에 대한 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 허가기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 이의신청 중 ‘1개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제1항. 선매 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 선매 중 ‘1개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제2항. 선매 중 ‘1개월 이내’. -/
abbrev bound15p2n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 불허가처분 토지에 관한 매수 청구 중 ‘1개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조. 제재처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의3제2항. 부당한 표시ㆍ광고 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의5제2항. 인터넷 표시ㆍ광고 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의5제3항. 인터넷 표시ㆍ광고 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의2제1항. 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item1s2 item1s3 item1s4 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제3항. 과태료 중 ‘100분의 10 이하’. -/
abbrev ratio28p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제28조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제28조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제28조제6항. 과태료 중 ‘10일 이내’. -/
abbrev bound28p6 (days : Nat) : Prop :=
  days ≤ 10

end KoreanLaw.PropertyReports
