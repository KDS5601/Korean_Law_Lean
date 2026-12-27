import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신항만건설 촉진법 -/

namespace KoreanLaw.NewPorts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«신항만» : LegalTerm .newPorts :=
  ⟨"신항만", "제2조제1호", "\"신항만\"이란 수출입화물 등의 원활한 수송, 항만 이용객의 편의 증진 및 항만 관련 산업의 활성화 등을 위하여 건설되는 항만으로서 해양수산부장관이 지정ㆍ고시하는 항만을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신항만건설사업» : LegalTerm .newPorts :=
  ⟨"신항만건설사업", "제2조제2호", "\"신항만건설사업\"이란 신항만의 건설과 운영에 필요한 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 「항만법」 제2조제5호에 따른 항만시설의 건설사업\n나. 신항만을 이용하는 화물과 여객 등을 수송하기 위하여 신항만과 배후간선망(背後幹線網)을 연결하는 도로ㆍ철도 또는 운하의 건설사업\n다. 화물유통시설, 정보통신시설, 항만이용객 및 항만 관련 업무 종사자를 위한 편의시설, 해양친수공간(海洋親水空間) 등 항만 관련 시설의 기반조성사업\n라. 항만 관련 업무 종사자와 이주민을 위한 주거시설의 기반조성사업\n마. 신항만건설 예정지역을 조성하기 위한 공유수면의 매립사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제3항. 제2항 후단 협의 요청에 따른 관계 행정기관장의 용도폐지·매각 등 조치. -/
abbrev disposal (requested measures : Prop) (daysFromReceipt : Nat) : Prop :=
  requested → measures ∧ daysFromReceipt ≤ 90

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 신항만건설기본계획의 수립 등 중 ‘14일 이상’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제3조제8항. 신항만건설기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4s2 ∧ item5

/-- 제4조의2제1항. 기본계획의 변경 등 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 기본계획의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 신항만건설사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제7항. 실시계획의 수립 등 중 ‘60일 이내’. -/
abbrev bound8p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제11조제1항. 신항만건설사업의 촉진 및 품질향상 등을 위한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 국유지ㆍ공유지의 처분 제한 등 중 ‘90일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조의2제1항. 선수금 등의 승인 신청의 처리기간 등 중 ‘20일 이내’. -/
abbrev bound17s2p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제18조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount24s2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.NewPorts
