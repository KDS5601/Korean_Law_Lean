import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률 -/

namespace KoreanLaw.InsurancePremiums

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보험» : LegalTerm .insurancePremiums :=
  ⟨"보험", "제2조제1호", "\"보험\"이란 「고용보험법」에 따른 고용보험 또는 「산업재해보상보험법」에 따른 산업재해보상보험을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .insurancePremiums :=
  ⟨"근로자", "제2조제2호", "\"근로자\"란 「근로기준법」에 따른 근로자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보수» : LegalTerm .insurancePremiums :=
  ⟨"보수", "제2조제3호", "\"보수\"란 「소득세법」 제20조에 따른 근로소득에서 대통령령으로 정하는 금품을 뺀 금액을 말한다. 다만, 제13조제1항제1호에 따른 고용보험료를 징수하는 경우에는 근로자가 휴직이나 그 밖에 이와 비슷한 상태에 있는 기간 중에 사업주 외의 자로부터 지급받는 금품 중 고용노동부장관이 정하여 고시하는 금품은 보수로 본다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원수급인» : LegalTerm .insurancePremiums :=
  ⟨"원수급인", "제2조제4호", "\"원수급인\"이란 사업이 여러 차례의 도급에 의하여 행하여지는 경우에 최초로 사업을 도급받아 행하는 자를 말한다. 다만, 발주자가 사업의 전부 또는 일부를 직접 하는 경우에는 발주자가 직접 하는 부분(발주자가 직접 하다가 사업의 진행경과에 따라 도급하는 경우에는 발주자가 직접 하는 것으로 본다)에 대하여 발주자를 원수급인으로 본다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .insurancePremiums :=
  ⟨"하수급인", "제2조제5호", "\"하수급인\"이란 원수급인으로부터 그 사업의 전부 또는 일부를 도급받아 하는 자와 그 자로부터 그 사업의 전부 또는 일부를 도급받아 하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정보통신망» : LegalTerm .insurancePremiums :=
  ⟨"정보통신망", "제2조제6호", "\"정보통신망\"이란 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」에 따른 정보통신망을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«보험료등» : LegalTerm .insurancePremiums :=
  ⟨"보험료등", "제2조제7호", "\"보험료등\"이란 보험료, 이 법에 따른 가산금ㆍ연체금ㆍ체납처분비 및 제26조에 따른 징수금을 말한다."⟩

/-- 제28조의6제2항. 설치 선언. -/
def «설치».«보험료정보공개심의위원회» : Institution .insurancePremiums :=
  ⟨"보험료정보공개심의위원회", "제28조의6제2항", .required, "제1항에 따른 체납자의 인적사항등에 대한 공개 여부를 심의하기 위하여 건강보험공단에 보험료정보공개심의위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제3항. 65세 이후 고용ㆍ자영업 개시의 실업급여 보험료 제외와 계속고용 예외. -/
abbrev unemploymentExempt (hiredAtLeast65 insuredBefore65 continuouslyEmployed selfStartedAtLeast65
    : Prop) : Prop :=
  (hiredAtLeast65 ∧ ¬(insuredBefore65 ∧ continuouslyEmployed)) ∨ selfStartedAtLeast65

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 기준보수 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조. 보험관계의 성립일 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조. 보험관계의 소멸일 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제1항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p1n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제1항제1호. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p1i1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제1항제2호. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p1i2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제2항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제2항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p2n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제3항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제3항. 보험관계의 신고 중 ‘14일 이내’. -/
abbrev bound11p3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조. 보험관계의 변경신고 중 ‘14일 이내’. -/
abbrev bound12 (days : Nat) : Prop :=
  days ≤ 14

/-- 제14조제3항. 보험료율의 결정 중 ‘매년’의 주기. -/
abbrev annual14p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 보험료율의 특례 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 보험료율의 특례 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조제3항. 보험료율의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제4항. 보험료율의 특례 중 ‘매년’의 주기. -/
abbrev annual15p4 (years : Nat) : Prop :=
  years = 1

/-- 제15조제8항. 보험료율의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4. 월 중간 고용관계 변동 등에 따른 월별보험료 산정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의9제2항. 보험료의 정산 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의10제3항. 월 보수 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의10제4항. 월 보수 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의10제5항. 월 보수 등의 신고 중 ‘14일 이내’. -/
abbrev bound16s10p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조제1항. 건설업 등의 개산보험료의 신고와 납부 중 ‘70일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 70

/-- 제17조제5항. 건설업 등의 개산보험료의 신고와 납부 중 ‘1년 이내’. -/
abbrev bound17p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 고용보험료의 지원 중 각 호의 결합(모두). -/
abbrev allItems21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제21조의2제1항. 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의2제2항. 보험료 등의 경감 중 ‘10만원 미만’(원 단위). -/
abbrev amount22s2p2 (won : Nat) : Prop :=
  won < 100000

/-- 제22조의3제1항. 산재보험료등의 면제에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제4항. 보험료등 과납액의 충당 및 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제2항. 연체금의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 산재보험가입자로부터의 보험급여액 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 징수금의 통지 및 독촉 중 ‘10일 이상’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≥ 10

/-- 제27조의2제1항. 납부기한 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조의2제1항. 납부기한 전 징수 중 ‘500만원 미만’(원 단위). -/
abbrev amount27s2p1 (won : Nat) : Prop :=
  won < 5000000

/-- 제27조의3제1항. 보험료 등의 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의3제1항제1호. 보험료 등의 분할 납부 중 ‘1년 이상’. -/
abbrev bound27s3p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의3제1항제2호. 보험료 등의 분할 납부 중 ‘3회 이상’. -/
abbrev bound27s3p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제27조의3제4항. 보험료 등의 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의3제2항. 상속으로 인한 납부의무의 승계 중 ‘2명 이상’. -/
abbrev bound28s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제28조의6제1항. 고액ㆍ상습 체납자의 인적사항 공개 중 ‘5천만원 이상’(원 단위). -/
abbrev amount28s6p1 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제29조제1항. 징수금의 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제1항. 체납 또는 결손처분 자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제1항제1호. 체납 또는 결손처분 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount29s2p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제29조의2제1항제2호. 체납 또는 결손처분 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount29s2p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제29조의2제1항제3호. 체납 또는 결손처분 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount29s2p1i3 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제29조의3제1항. 금융거래정보의 제공 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제1항제1호. 금융거래정보의 제공 요청 등 중 ‘500만원 이상’(원 단위). -/
abbrev amount29s3p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제29조의3제1항제2호. 금융거래정보의 제공 요청 등 중 ‘500만원 이상’(원 단위). -/
abbrev amount29s3p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제29조의3제4항. 금융거래정보의 제공 요청 등 중 ‘10일 이내’. -/
abbrev bound29s3p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조제5항. 보험사무대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제5항제2호. 보험사무대행기관 중 ‘2개월 이상’. -/
abbrev bound33p5i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제40조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조의2. 소액 처리 중 ‘2천원 미만’(원 단위). -/
abbrev amount45s2 (won : Nat) : Prop :=
  won < 2000

/-- 제46조의2제2항. 업무의 지도ㆍ감독 중 ‘2개월 이내’. -/
abbrev bound46s2p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조의2제4항. 예술인 고용보험 특례 중 ‘매년’의 주기. -/
abbrev annual48s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제48조의2제9항. 예술인 고용보험 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의4제2항. 노무제공플랫폼사업자에 대한 특례 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조의6제4항. 산재보험 노무제공자의 산재보험 특례 중 ‘14일 이내’. -/
abbrev bound48s6p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제48조의7제2항. 플랫폼 운영자의 산재보험 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조의2제1항. 자영업자에 대한 특례 중 ‘50명 미만’. -/
abbrev bound49s2p1 (people : Nat) : Prop :=
  people < 50

/-- 제49조의2제2항. 자영업자에 대한 특례 중 ‘50명 이상’. -/
abbrev bound49s2p2 (people : Nat) : Prop :=
  people ≥ 50

/-- 제49조의5제3항. 산재보험관리기구의 산재보험 가입에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조의6. 벌칙 중 ‘5년 이하’. -/
abbrev bound49s6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조의6. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49s6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조의7. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49s7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.InsurancePremiums
