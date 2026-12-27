import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만운송사업법 -/

namespace KoreanLaw.PortTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«항만운송» : LegalTerm .portTransport :=
  ⟨"항만운송", "제2조제1항", "이 법에서 “항만운송”이란 타인의 수요에 응하여 하는 행위로서 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 선박을 이용하여 운송된 화물을 화물주(貨物主) 또는 선박운항업자의 위탁을 받아 항만에서 선박으로부터 인수하거나 화물주에게 인도하는 행위\n2. 선박을 이용하여 운송될 화물을 화물주 또는 선박운항업자의 위탁을 받아 항만에서 화물주로부터 인수하거나 선박에 인도하는 행위\n3. 제1호 또는 제2호의 행위에 선행하거나 후속하여 제4호부터 제13호까지의 행위를 하나로 연결하여 하는 행위\n4. 항만에서 화물을 선박에 싣거나 선박으로부터 내리는 일\n5. 항만에서 선박 또는 부선(艀船)을 이용하여 화물을 운송하는 행위, 해양수산부령으로 정하는 항만과 항만 외의 장소와의 사이(이하 “지정구간”이라 한다)에서 부선 또는 범선을 이용하여 화물을 운송하는 행위와 항만 또는 지정구간에서 부선 또는 뗏목을 예인선(曳引船)으로 끌고 항해하는 행위. 다만, 다음 각 목의 어느 하나에 해당하는 운송은 제외한다.\n가. 「해운법」에 따른 해상화물운송사업자가 하는 운송\n나. 「해운법」에 따른 해상여객운송사업자가 여객선을 이용하여 하는 여객운송에 수반되는 화물 운송\n다. 해양수산부령으로 정하는 운송\n6. 항만에서 선박 또는 부선을 이용하여 운송된 화물을 창고 또는 하역장[수면(水面) 목재저장소는 제외한다. 이하 같다]에 들여놓는 행위\n7. 항만에서 선박 또는 부선을 이용하여 운송될 화물을 하역장에서 내가는 행위\n8. 항만에서 제6호 또는 제7호에 따른 화물을 하역장에서 싣거나 내리거나 보관하는 행위\n9. 항만에서 제6호 또는 제7호에 따른 화물을 부선에 싣거나 부선으로부터 내리는 행위\n10. 항만이나 지정구간에서 목재를 뗏목으로 편성하여 운송하는 행위\n11. 항만에서 뗏목으로 편성하여 운송된 목재를 수면 목재저장소에 들여놓는 행위나, 선박 또는 부선을 이용하여 운송된 목재를 수면 목재저장소에 들여놓는 행위\n12. 항만에서 뗏목으로 편성하여 운송될 목재를 수면 목재저장소로부터 내가는 행위나, 선박 또는 부선을 이용하여 운송될 목재를 수면 목재저장소로부터 내가는 행위\n13. 항만에서 제11호 또는 제12호에 따른 목재를 수면 목재저장소에서 싣거나 내리거나 보관하는 행위\n14. 선적화물(船積貨物)을 싣거나 내릴 때 그 화물의 개수를 계산하거나 그 화물의 인도ㆍ인수를 증명하는 일[이하 “검수(檢數)”라 한다]\n15. 선적화물 및 선박(부선을 포함한다)에 관련된 증명ㆍ조사ㆍ감정을 하는 일[이하 “감정(鑑定)”이라 한다]\n16. 선적화물을 싣거나 내릴 때 그 화물의 용적 또는 중량을 계산하거나 증명하는 일[이하 “검량(檢量)”이라 한다]"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«항만운송사업» : LegalTerm .portTransport :=
  ⟨"항만운송사업", "제2조제2항", "이 법에서 “항만운송사업”이란 영리를 목적으로 하는지 여부에 관계없이 항만운송을 하는 사업을 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«항만» : LegalTerm .portTransport :=
  ⟨"항만", "제2조제3항", "이 법에서 “항만”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 「항만법」 제2조제1호에 따른 항만 중 해양수산부령으로 지정하는 항만(항만시설을 포함한다)\n2. 「항만법」 제2조제1호에 따른 항만 외의 항만으로서 해양수산부령으로 수역(水域)을 정하여 지정하는 항만(항만시설을 포함한다)\n3. 「항만법」 제2조제5호에 따라 해양수산부장관이 지정ㆍ고시한 항만시설"⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«항만운송관련사업» : LegalTerm .portTransport :=
  ⟨"항만운송관련사업", "제2조제4항", "이 법에서 “항만운송관련사업”이란 항만에서 선박에 물품이나 역무(役務)를 제공하는 항만용역업ㆍ선용품공급업ㆍ선박연료공급업ㆍ선박수리업 및 컨테이너수리업을 말하며, 업종별 사업의 내용은 대통령령으로 정한다. 이 경우 선용품공급업은 건조 중인 선박 또는 해상구조물 등에 선용품을 공급하는 경우를 포함한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«검수사» : LegalTerm .portTransport :=
  ⟨"검수사", "제2조제5항", "이 법에서 “검수사”란 직업으로서 검수에 종사하는 자를, “감정사”란 직업으로서 감정에 종사하는 자를, “검량사”란 직업으로서 검량에 종사하는 자를 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«감정사» : LegalTerm .portTransport :=
  ⟨"감정사", "제2조제5항", "이 법에서 “검수사”란 직업으로서 검수에 종사하는 자를, “감정사”란 직업으로서 감정에 종사하는 자를, “검량사”란 직업으로서 검량에 종사하는 자를 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«검량사» : LegalTerm .portTransport :=
  ⟨"검량사", "제2조제5항", "이 법에서 “검수사”란 직업으로서 검수에 종사하는 자를, “감정사”란 직업으로서 감정에 종사하는 자를, “검량사”란 직업으로서 검량에 종사하는 자를 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«부두운영회사» : LegalTerm .portTransport :=
  ⟨"부두운영회사", "제2조제6항", "이 법에서 “부두운영회사”란 제3조제1호에 따른 항만하역사업 및 그 부대사업을 수행하기 위하여 제7항에 따른 관리청 또는 「항만공사법」에 따른 항만공사(이하 “관리청등”이라 한다)와 제26조의6제1항에 따라 부두운영계약을 체결하고, 「항만법」 제2조제5호에 따른 항만시설 및 그 항만시설의 운영에 필요한 장비ㆍ부대시설 등을 일괄적으로 임차하여 사용하는 자를 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 자는 제외한다.\n1. 「항만공사법」에 따른 항만공사와 임대차계약을 체결하고, 해양수산부장관이 컨테이너 부두로 정하여 고시한 항만시설을 임차하여 사용하는 자\n2. 그 밖에 특정 화물에 대하여 전용 사용되는 등 해양수산부장관이 부두운영회사가 운영하기에 적합하지 아니하다고 인정하여 고시한 항만시설을 임차하여 사용하는 자"⟩

/-- 제2조제7항. 정의 선언. -/
def «정의».«관리청» : LegalTerm .portTransport :=
  ⟨"관리청", "제2조제7항", "이 법에서 “관리청”이란 항만운송사업ㆍ항만운송관련사업 및 항만종합서비스업의 등록, 신고 및 관리 등에 관한 행정업무를 수행하는 다음 각 호의 구분에 따른 행정관청을 말한다.\n1. 「항만법」 제3조제2항제1호 및 제3항제1호에 따른 국가관리무역항 및 국가관리연안항: 해양수산부장관\n2. 「항만법」 제3조제2항제2호 및 제3항제2호에 따른 지방관리무역항 및 지방관리연안항: 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)"⟩

/-- 제2조제8항. 정의 선언. -/
def «정의».«항만종합서비스업» : LegalTerm .portTransport :=
  ⟨"항만종합서비스업", "제2조제8항", "이 법에서 “항만종합서비스업”이란 제4항에 따른 항만용역업(이안(離岸) 및 접안(接岸)을 보조하기 위하여 줄잡이 역무를 제공하는 행위 및 화물 고정 행위가 포함되어야 한다)과 제3조제2호부터 제4호까지의 검수사업ㆍ감정사업 및 검량사업 중 1개 이상의 사업을 포함하는 내용의 사업을 말한다."⟩

/-- 제27조의7제1항. 설치 선언. -/
def «설치».«항만인력 수급관리협의회» : Institution .portTransport :=
  ⟨"항만인력 수급관리협의회", "제27조의7제1항", .optional, "항만운송사업자 또는 항만운송관련사업자가 구성한 단체(이하 “항만운송사업자 단체”라 한다), 항만운송사업자 또는 항만운송관련사업자에게 고용되거나 역무를 제공하는 자가 구성한 단체(이하 “항만운송근로자 단체”라 한다) 및 그 밖에 대통령령으로 정하는 자는 항만운송사업 또는 항만운송관련사업에 필요한 적정한 근로자의 수 산정, 근로자의 채용 및 교육훈련에 관한 사항 등 항만운송사업 또는 항만운송관련사업에 종사하는 인력의 원활한 수급과 투명하고 효율적인 관리에 필요한 사항을 협의하기 위하여 항만별로 항만인력 수급관리협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제27조의8제1항. 설치 선언. -/
def «설치».«항만운송 분쟁협의회» : Institution .portTransport :=
  ⟨"항만운송 분쟁협의회", "제27조의8제1항", .optional, "항만운송사업자 단체, 항만운송근로자 단체 및 그 밖에 대통령령으로 정하는 자는 항만운송과 관련된 분쟁의 해소 등에 필요한 사항을 협의하기 위하여 항만별로 항만운송 분쟁협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조의2제2항. 관리청의 신고 수령일부터 수리 여부 통지. -/
abbrev notice (reportReceived acceptanceDecisionNotified : Prop) (days : Nat) : Prop :=
  reportReceived → acceptanceDecisionNotified ∧ days ≤ 3

/-- 제29조의4. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제29조제2항에 따라 위탁받은 업무에 종사하는 항만운송사업자 단체 또는 법인의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제2조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의3제1항. 자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제4항. 운임 및 요금 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 운임 및 요금 중 ‘14일 이내’. -/
abbrev bound10p4n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조제1항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 사업의 정지 및 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 사업의 정지 및 등록의 취소 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제4호. 사업의 정지 및 등록의 취소 중 ‘1년 이상’. -/
abbrev bound26p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조의3제4항. 사업의 등록 등 중 ‘6일 이내’. -/
abbrev bound26s3p4 (days : Nat) : Prop :=
  days ≤ 6

/-- 제26조의3제4항. 사업의 등록 등 중 ‘5일 이내’. -/
abbrev bound26s3p4n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제26조의4. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의5제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의5제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26s5p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조의5제1항제4호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound26s5p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조의6제2항. 부두운영계약의 체결 등 중 각 호의 결합(모두). -/
abbrev allItems26s6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제26조의8제1항. 부두운영회사 운영성과의 평가 중 ‘매년’의 주기. -/
abbrev annual26s8p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의9제1항. 부두운영계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의9제1항제2호. 부두운영계약의 해지 중 ‘3개월 이상’. -/
abbrev bound26s9p1i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제27조의2제2항. 미등록 항만에서의 일시적 영업행위 중 ‘3일 이내’. -/
abbrev bound27s2p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제27조의6제1항. 과징금 중 ‘500만원 이하’(원 단위). -/
abbrev amount27s6p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제29조제2항. 권한 등의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제32조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PortTransport
