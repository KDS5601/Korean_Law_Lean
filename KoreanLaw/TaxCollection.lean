import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국세징수법 -/

namespace KoreanLaw.TaxCollection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«납부기한» : LegalTerm .taxCollection :=
  ⟨"납부기한", "제2조제1항제1호", "“납부기한”이란 납세의무가 확정된 국세(가산세를 포함한다. 이하 같다)를 납부하여야 할 기한으로서 다음 각 목의 구분에 따른 기한을 말한다.\n가. 법정납부기한: 국세의 종목과 세율을 정하고 있는 법률, 「국세기본법」, 「조세특례제한법」 및 「국제조세조정에 관한 법률」에서 정한 기한\n나. 지정납부기한: 관할 세무서장이 납부고지를 하면서 지정한 기한"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«체납» : LegalTerm .taxCollection :=
  ⟨"체납", "제2조제1항제2호", "“체납”이란 국세를 지정납부기한까지 납부하지 아니하는 것을 말한다. 다만, 지정납부기한 후에 납세의무가 성립ㆍ확정되는 「국세기본법」 제47조의4에 따른 납부지연가산세 및 같은 법 제47조의5에 따른 원천징수 등 납부지연가산세의 경우 납세의무가 확정된 후 즉시 납부하지 아니하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«체납자» : LegalTerm .taxCollection :=
  ⟨"체납자", "제2조제1항제3호", "“체납자”란 국세를 체납한 자를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«체납액» : LegalTerm .taxCollection :=
  ⟨"체납액", "제2조제1항제4호", "“체납액”이란 체납된 국세와 강제징수비를 말한다."⟩

/-- 제106조제1항. 설치 선언. -/
def «설치».«국세체납정리위원회» : Institution .taxCollection :=
  ⟨"국세체납정리위원회", "제106조제1항", .required, "국세의 체납정리에 관한 사항을 심의하기 위하여 지방국세청과 대통령령으로 정하는 세무서에 국세체납정리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제114조제1항. 국세청장의 체납 발생 후 1년이 지난 국세 합계 기준 인적사항 등 공개 재량과 심판청구 등 금지 사유. -/
abbrev debtorDisclosure (challengePending decreeException mayDisclose : Prop) (overdueYearWon : Nat)
    : Prop :=
  (overdueYearWon ≥ 200_000_000 ∧ ¬challengePending ∧ ¬decreeException → mayDisclose) ∧
    (challengePending ∨ decreeException → ¬mayDisclose)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 납세자에 대한 납부고지 등 중 ‘30일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제2항. 납세자에 대한 납부고지 등 중 ‘30일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 제2차 납세의무자 등에 대한 납부고지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 제2차 납세의무자 등에 대한 납부고지 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 납부기한 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 독촉 중 ‘10일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제2항. 독촉 중 ‘20일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제10조의2제1항. 실태확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 재난 등으로 인한 납부기한등의 연장 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항제3호. 재난 등으로 인한 납부기한등의 연장 중 ‘6개월 이상’. -/
abbrev bound13p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제13조제5항. 재난 등으로 인한 납부기한등의 연장 중 ‘10일 이내’. -/
abbrev bound13p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제5항. 납부고지의 유예 중 ‘10일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제1항. 납부기한등 연장 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 송달 지연으로 인한 지정납부기한등의 연장 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항제2호. 송달 지연으로 인한 지정납부기한등의 연장 중 ‘14일 이내’. -/
abbrev bound17p1i2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조제1항. 담보의 종류 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제4항. 담보의 제공 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 제3자의 소유권 주장 중 ‘15일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조제1항. 고액ㆍ상습체납자의 수입물품에 대한 강제징수의 위탁 중 ‘2억원 이상’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제31조제1항. 압류의 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 압류의 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 압류의 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 압류조서 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 수색 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 질문ㆍ검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 참여자 중 ‘2명 이상’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제37조제2항. 참여자 중 ‘1명 이상’. -/
abbrev bound37p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제38조. 증표 등의 제시 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 저당권자등에 대한 압류 통지 중 ‘10일 이내’. -/
abbrev bound40p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제52조제3항. 채권 압류의 효력 및 추심 중 ‘1년 이내’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조제1항. 압류 해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제57조제2항. 압류 해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조. 교부청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제6항. 참가압류의 효력 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제6항. 참가압류의 효력 등 중 ‘3개월 이내’. -/
abbrev bound62p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제64조제1항. 매각의 착수시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 매각의 착수시기 중 ‘1년 이내’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제2항. 매각 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제2항. 공매 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조. 수의계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제67조제3호. 수의계약 중 ‘1천만원 미만’(원 단위). -/
abbrev amount67i3 (won : Nat) : Prop :=
  won < 10000000

/-- 제67조제5호. 수의계약 중 ‘5회 이상’. -/
abbrev bound67i5 (times : Nat) : Prop :=
  times ≥ 5

/-- 제71조제2항. 공매보증 중 ‘100분의 10 이상’. -/
abbrev ratio71p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제71조제3항. 공매보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제5항. 공매보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조. 공매공고 기간 중 ‘10일 이상’. -/
abbrev bound73 (days : Nat) : Prop :=
  days ≥ 10

/-- 제80조제1항. 매수인의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조. 공매참가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제2항. 매각결정 및 대금납부기한 등 중 ‘10일 이내’. -/
abbrev bound84p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제84조제5항. 매각결정 및 대금납부기한 등 중 ‘7일 이내’. -/
abbrev bound84p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제84조의2제3항. 매수대금의 차액납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem84s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제84조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound84s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제84조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound84s2p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제84조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound84s2p5n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제86조. 매각결정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제1항. 재공매 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제1항. 공매의 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제2항. 공매의 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조. 공매공고의 등기 또는 등록 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound95p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제95조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound95p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제95조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound95p1n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제101조제1항. 배분금전의 예탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제102조제1항. 예탁금에 대한 배분의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 압류ㆍ매각의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제107조제1항. 납세증명서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조제1항. 체납자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제110조제1항제2호. 체납자료의 제공 중 ‘3회 이상’. -/
abbrev bound110p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제112조제2항. 사업에 관한 허가등의 제한 중 ‘3회 이상’. -/
abbrev bound112p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제112조제2항. 사업에 관한 허가등의 제한 중 ‘500만원 이상’(원 단위). -/
abbrev amount112p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제113조제1항. 출국금지 중 ‘5천만원 이상’(원 단위). -/
abbrev amount113p1 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제114조제1항. 고액ㆍ상습체납자의 명단 공개 중 ‘2억원 이상’(원 단위). -/
abbrev amount114p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제115조제1항제1호. 고액ㆍ상습체납자의 감치 중 ‘3회 이상’. -/
abbrev bound115p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제115조제1항제1호. 고액ㆍ상습체납자의 감치 중 ‘2억원 이상’(원 단위). -/
abbrev amount115p1i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제116조제1항. 비밀유지 의무 위반에 대한 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount116p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.TaxCollection
