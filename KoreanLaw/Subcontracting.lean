import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 하도급거래 공정화에 관한 법률 -/

namespace KoreanLaw.Subcontracting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«하도급거래» : LegalTerm .subcontracting :=
  ⟨"하도급거래", "제2조제1항", "이 법에서 “하도급거래”란 원사업자가 수급사업자에게 제조위탁(가공위탁을 포함한다. 이하 같다)ㆍ수리위탁ㆍ건설위탁 또는 용역위탁을 하거나 원사업자가 다른 사업자로부터 제조위탁ㆍ수리위탁ㆍ건설위탁 또는 용역위탁을 받은 것을 수급사업자에게 다시 위탁한 경우, 그 위탁(이하 “제조등의 위탁”이라 한다)을 받은 수급사업자가 위탁받은 것(이하 “목적물등”이라 한다)을 제조ㆍ수리ㆍ시공하거나 용역수행하여 원사업자에게 납품ㆍ인도 또는 제공(이하 “납품등”이라 한다)하고 그 대가(이하 “하도급대금”이라 한다)를 받는 행위를 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«원사업자» : LegalTerm .subcontracting :=
  ⟨"원사업자", "제2조제2항", "이 법에서 “원사업자”란 다음 각 호의 어느 하나에 해당하는 자를 말한다.\n1. 중소기업자(「중소기업기본법」 제2조제1항 또는 제3항에 따른 자를 말하며, 「중소기업협동조합법」에 따른 중소기업협동조합을 포함한다. 이하 같다)가 아닌 사업자로서 중소기업자에게 제조등의 위탁을 한 자\n2. 중소기업자 중 직전 사업연도의 연간매출액[관계 법률에 따라 시공능력평가액을 적용받는 거래의 경우에는 하도급계약 체결 당시 공시된 시공능력평가액의 합계액(가장 최근에 공시된 것을 말한다)을 말하고, 연간매출액이나 시공능력평가액이 없는 경우에는 자산총액을 말한다. 이하 이 호에서 같다]이 제조등의 위탁을 받은 다른 중소기업자의 연간매출액보다 많은 중소기업자로서 그 다른 중소기업자에게 제조등의 위탁을 한 자. 다만, 대통령령으로 정하는 연간매출액에 해당하는 중소기업자는 제외한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«수급사업자» : LegalTerm .subcontracting :=
  ⟨"수급사업자", "제2조제3항", "이 법에서 “수급사업자”란 제2항 각 호에 따른 원사업자로부터 제조등의 위탁을 받은 중소기업자를 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«제조위탁» : LegalTerm .subcontracting :=
  ⟨"제조위탁", "제2조제6항", "이 법에서 “제조위탁”이란 다음 각 호의 어느 하나에 해당하는 행위를 업(業)으로 하는 사업자가 그 업에 따른 물품의 제조를 다른 사업자에게 위탁하는 것을 말한다. 이 경우 그 업에 따른 물품의 범위는 공정거래위원회가 정하여 고시한다.\n1. 물품의 제조\n2. 물품의 판매\n3. 물품의 수리\n4. 건설"⟩

/-- 제2조제8항. 정의 선언. -/
def «정의».«수리위탁» : LegalTerm .subcontracting :=
  ⟨"수리위탁", "제2조제8항", "이 법에서 “수리위탁”이란 사업자가 주문을 받아 물품을 수리하는 것을 업으로 하거나 자기가 사용하는 물품을 수리하는 것을 업으로 하는 경우에 그 수리행위의 전부 또는 일부를 다른 사업자에게 위탁하는 것을 말한다."⟩

/-- 제2조제9항. 정의 선언. -/
def «정의».«건설위탁» : LegalTerm .subcontracting :=
  ⟨"건설위탁", "제2조제9항", "이 법에서 “건설위탁”이란 다음 각 호의 어느 하나에 해당하는 사업자(이하 “건설업자”라 한다)가 그 업에 따른 건설공사의 전부 또는 일부를 다른 건설업자에게 위탁하거나 건설업자가 대통령령으로 정하는 건설공사를 다른 사업자에게 위탁하는 것을 말한다.\n1. 「건설산업기본법」 제2조제7호에 따른 건설사업자\n2. 「전기공사업법」 제2조제3호에 따른 공사업자\n3. 「정보통신공사업법」 제2조제4호에 따른 정보통신공사업자\n4. 「소방시설공사업법」 제4조제1항에 따라 소방시설공사업의 등록을 한 자\n5. 그 밖에 대통령령으로 정하는 사업자"⟩

/-- 제2조제10항. 정의 선언. -/
def «정의».«발주자» : LegalTerm .subcontracting :=
  ⟨"발주자", "제2조제10항", "이 법에서 “발주자”란 제조ㆍ수리ㆍ시공 또는 용역수행을 원사업자에게 도급하는 자를 말한다. 다만, 재하도급(再下都給)의 경우에는 원사업자를 말한다."⟩

/-- 제2조제11항. 정의 선언. -/
def «정의».«용역위탁» : LegalTerm .subcontracting :=
  ⟨"용역위탁", "제2조제11항", "이 법에서 “용역위탁”이란 지식ㆍ정보성과물의 작성 또는 역무(役務)의 공급(이하 “용역”이라 한다)을 업으로 하는 사업자(이하 “용역업자”라 한다)가 그 업에 따른 용역수행행위의 전부 또는 일부를 다른 용역업자에게 위탁하는 것을 말한다."⟩

/-- 제2조제12항. 정의 선언. -/
def «정의».«지식ㆍ정보성과물» : LegalTerm .subcontracting :=
  ⟨"지식ㆍ정보성과물", "제2조제12항", "이 법에서 “지식ㆍ정보성과물”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 정보프로그램(「소프트웨어 진흥법」 제2조제1호에 따른 소프트웨어, 특정한 결과를 얻기 위하여 컴퓨터ㆍ전자계산기 등 정보처리능력을 가진 장치에 내재된 일련의 지시ㆍ명령으로 조합된 것을 말한다)\n2. 영화, 방송프로그램, 그 밖에 영상ㆍ음성 또는 음향으로 구성되는 성과물\n3. 문자ㆍ도형ㆍ기호의 결합 또는 문자ㆍ도형ㆍ기호와 색채의 결합으로 구성되는 성과물(「건축사법」 제2조제3호에 따른 설계 및 「엔지니어링산업 진흥법」 제2조제1호에 따른 엔지니어링활동 중 설계를 포함한다)\n4. 그 밖에 제1호부터 제3호까지의 규정에 준하는 것으로서 공정거래위원회가 정하여 고시하는 것"⟩

/-- 제2조제13항. 정의 선언. -/
def «정의».«역무» : LegalTerm .subcontracting :=
  ⟨"역무", "제2조제13항", "이 법에서 “역무”란 다음 각 호의 어느 하나에 해당하는 활동을 말한다.\n1. 「엔지니어링산업 진흥법」 제2조제1호에 따른 엔지니어링활동(설계는 제외한다)\n2. 「화물자동차 운수사업법」에 따라 화물자동차를 이용하여 화물을 운송 또는 주선하는 활동\n3. 「건축법」에 따라 건축물을 유지ㆍ관리하는 활동\n4. 「경비업법」에 따라 시설ㆍ장소ㆍ물건 등에 대한 위험발생 등을 방지하거나 사람의 생명 또는 신체에 대한 위해(危害)의 발생을 방지하고 그 신변을 보호하기 위하여 하는 활동\n5. 그 밖에 원사업자로부터 위탁받은 사무를 완성하기 위하여 노무를 제공하는 활동으로서 공정거래위원회가 정하여 고시하는 활동"⟩

/-- 제2조제14항. 정의 선언. -/
def «정의».«어음대체결제수단» : LegalTerm .subcontracting :=
  ⟨"어음대체결제수단", "제2조제14항", "이 법에서 “어음대체결제수단”이란 원사업자가 하도급대금을 지급할 때 어음을 대체하여 사용하는 결제수단으로서 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 기업구매전용카드: 원사업자가 하도급대금을 지급하기 위하여 「여신전문금융업법」에 따른 신용카드업자로부터 발급받는 신용카드 또는 직불카드로서 일반적인 신용카드가맹점에서는 사용할 수 없고, 원사업자ㆍ수급사업자 및 신용카드업자 간의 계약에 따라 해당 수급사업자에 대한 하도급대금의 지급만을 목적으로 발급하는 것\n2. 외상매출채권 담보대출: 수급사업자가 하도급대금을 받기 위하여 원사업자에 대한 외상매출채권을 담보로 금융기관에서 대출을 받고, 원사업자가 하도급대금으로 수급사업자에 대한 금융기관의 대출금을 상환하는 것으로서 한국은행총재가 정한 조건에 따라 대출이 이루어지는 것\n3. 구매론: 원사업자가 금융기관과 대출한도를 약정하여 대출받은 금액으로 정보처리시스템을 이용하여 수급사업자에게 하도급대금을 결제하고 만기일에 대출금을 금융기관에 상환하는 것\n4. 그 밖에 하도급대금을 지급할 때 어음을 대체하여 사용되는 결제수단으로서 공정거래위원회가 정하여 고시하는 것"⟩

/-- 제2조제15항. 정의 선언. -/
def «정의».«기술자료» : LegalTerm .subcontracting :=
  ⟨"기술자료", "제2조제15항", "이 법에서 “기술자료”란 비밀로 관리되는 제조ㆍ수리ㆍ시공 또는 용역수행 방법에 관한 자료, 그 밖에 영업활동에 유용하고 독립된 경제적 가치를 가지는 것으로서 대통령령으로 정하는 자료를 말한다."⟩

/-- 제2조제16항. 정의 선언. -/
def «정의».«주요 원재료» : LegalTerm .subcontracting :=
  ⟨"주요 원재료", "제2조제16항", "이 법에서 “주요 원재료”란 하도급거래에서 목적물등의 제조ㆍ수리ㆍ시공 또는 용역수행에 사용되는 원재료로서 그 비용이 하도급대금의 100분의 10 이상인 원재료를 말한다."⟩

/-- 제2조제17항. 정의 선언. -/
def «정의».«주요 에너지» : LegalTerm .subcontracting :=
  ⟨"주요 에너지", "제2조제17항", "이 법에서 “주요 에너지”란 하도급거래에서 목적물등의 제조ㆍ수리ㆍ시공 또는 용역수행에 사용되는 에너지(「에너지법」 제2조제1호 및 제3호에 따른 에너지를 말한다. 이하 같다)로서 그 비용이 하도급대금의 100분의 10 이상인 에너지를 말한다."⟩

/-- 제2조제18항. 정의 선언. -/
def «정의».«하도급대금 연동» : LegalTerm .subcontracting :=
  ⟨"하도급대금 연동", "제2조제18항", "이 법에서 “하도급대금 연동”이란 주요 원재료의 가격 또는 주요 에너지 비용이 원사업자와 수급사업자가 100분의 10 이내의 범위에서 협의하여 정한 비율 이상 변동하는 경우 그 변동분에 연동하여 하도급대금을 조정하는 것을 말한다."⟩

/-- 제8조제3항. 정의 선언. -/
def «정의».«수령» : LegalTerm .subcontracting :=
  ⟨"수령", "제8조제3항", "제1항제2호에서 “수령”이란 수급사업자가 납품등을 한 목적물등을 받아 원사업자의 사실상 지배하에 두게 되는 것을 말한다. 다만, 이전(移轉)하기 곤란한 목적물등의 경우에는 검사를 시작한 때를 수령한 때로 본다."⟩

/-- 제23조제2항. 정의 선언. -/
def «정의».«거래가 끝난 날» : LegalTerm .subcontracting :=
  ⟨"거래가 끝난 날", "제23조제2항", "제1항에서 “거래가 끝난 날”이란 제조위탁ㆍ수리위탁 및 용역위탁 중 지식ㆍ정보성과물의 작성위탁의 경우에는 수급사업자가 원사업자에게 위탁받은 목적물을 납품 또는 인도한 날을, 용역위탁 중 역무의 공급위탁의 경우에는 원사업자가 수급사업자에게 위탁한 역무공급을 완료한 날을 말하며, 건설위탁의 경우에는 원사업자가 수급사업자에게 건설위탁한 공사가 완공된 날을 말한다. 다만, 하도급계약이 중도에 해지되거나 하도급거래가 중지된 경우에는 해지 또는 중지된 날을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«하도급분쟁조정협의회» : Institution .subcontracting :=
  ⟨"하도급분쟁조정협의회", "제24조제1항", .required, "「독점규제 및 공정거래에 관한 법률」 제72조에 따른 한국공정거래조정원(이하 “조정원”이라 한다)은 하도급분쟁조정협의회(이하 “협의회”라 한다)를 설치하여야 한다."⟩

/-- 제25조의4제3항. 설치 선언. -/
def «설치».«상습법위반사업자명단공표심의위원회» : Institution .subcontracting :=
  ⟨"상습법위반사업자명단공표심의위원회", "제25조의4제3항", .required, "제1항 및 제2항에 따른 상습법위반사업자 명단의 공표 여부를 심의하기 위하여 공정거래위원회에 공무원인 위원과 공무원이 아닌 위원으로 구성되는 상습법위반사업자명단공표심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 목적물등의 수령일을 0일로 한 지급기일.
기일이 없으면 수령일, 60일 초과 약정은 제1항 단서에 해당하지 않는 한 60일로 본다. -/
def dueDay (agreed : Option Nat) (exceptionApplies : Bool) : Nat :=
  match agreed with
  | none => 0
  | some days => if exceptionApplies then days else min days 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제6항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제9항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제12항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제13항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p13 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제14항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제16항. ‘주요 원재료’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2p16 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제17항. ‘주요 에너지’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2p17 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제18항. ‘하도급대금 연동’의 정의 중 ‘100분의 10 이내’. -/
abbrev ratio2p18 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제3조제4항. 서면의 발급 및 서류의 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제4항제2호. 서면의 발급 및 서류의 보존 중 ‘90일 이내’. -/
abbrev bound3p4i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제3조제4항제3호. 서면의 발급 및 서류의 보존 중 ‘1억 원 이하’(원 단위). -/
abbrev amount3p4i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제3조제9항. 서면의 발급 및 서류의 보존 중 ‘15일 이내’. -/
abbrev bound3p9 (days : Nat) : Prop :=
  days ≤ 15

/-- 제3조의2제4항. 표준하도급계약서의 제정ㆍ개정 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의4제2항. 부당한 특약의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조의7제4항. 하도급대금 연동 확산 지원본부의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조의7제4항. 하도급대금 연동 확산 지원본부의 지정 등 중 ‘6개월 이내’. -/
abbrev bound3s7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제3조의7제4항제3호. 하도급대금 연동 확산 지원본부의 지정 등 중 ‘1개월 이상’. -/
abbrev bound3s7p4i3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제4조제2항. 부당한 하도급대금의 결정 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제1항. 선급금의 지급 중 ‘15일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제6조제2항. 선급금의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제7조제1항. 내국신용장의 개설 중 ‘15일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제1항. 내국신용장의 개설 중 ‘15일 이내’. -/
abbrev bound7p1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제2항. 내국신용장의 개설 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제8조제1항. 부당한 위탁취소의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 검사의 기준ㆍ방법 및 시기 중 ‘10일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제2항. 부당반품의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 감액금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조제4항. 감액금지 중 ‘100분의 40 이내’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제12조. 물품구매대금 등의 부당결제 청구의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의3제4항. 기술자료 제공 요구 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 하도급대금의 지급 등 중 ‘1회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제1항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제6항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제7항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제7항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p7n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제8항. 하도급대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio13p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제13조제9항. 하도급대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio13p9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제13조제11항. 하도급대금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제1항. 건설하도급 계약이행 및 대금지급 보증 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조의2제1항제1호. 건설하도급 계약이행 및 대금지급 보증 중 ‘4개월 이하’. -/
abbrev bound13s2p1i1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제13조의2제1항제2호. 건설하도급 계약이행 및 대금지급 보증 중 ‘2개월 이내’. -/
abbrev bound13s2p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조의2제2항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제3항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제3항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제4항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제5항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제6항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제6항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제6항제4호. 건설하도급 계약이행 및 대금지급 보증 중 ‘2회 이상’. -/
abbrev bound13s2p6i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조제1항. 하도급대금의 직접 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 관세 등 환급액의 지급 중 ‘15일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제2항. 관세 등 환급액의 지급 중 ‘60일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제3항. 관세 등 환급액의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio15p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제16조제2항. 설계변경 등에 따른 하도급대금의 조정 중 ‘15일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조제3항. 설계변경 등에 따른 하도급대금의 조정 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2제1항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제3항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 ‘20일 이내’. -/
abbrev bound16s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조의2제5항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 ‘15일 이내’. -/
abbrev bound16s2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조의2제11항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 부당한 경영간섭의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제22조제7항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제7항. 위반행위의 신고 등 중 ‘30일 이내’. -/
abbrev bound22p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 조사대상 거래의 제한 중 ‘3년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제3항. 하도급분쟁조정협의회의 설치 및 구성 등 중 ‘9명 이내’. -/
abbrev bound24p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제24조제7항. 하도급분쟁조정협의회의 설치 및 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의3제3항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes24s3p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조의4제1항. 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의4제5항. 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의5제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의5제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의9제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems24s9p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조의11제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount24s11p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제25조의3제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조의3제2항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의4제1항. 상습법위반사업자 명단공표 중 ‘3회 이상’. -/
abbrev bound25s4p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제25조의5제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound25s5p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제30조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount30s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제30조의2제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30s2p1n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조의2제2항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount30s2p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제30조의2제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30s2p3n2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조의2제4항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제5항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30s2p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조의2제6항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30s2p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조의2제7항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30s2p7 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제2항제1호. 손해배상 책임 중 ‘3배 이내’. -/
abbrev bound35p2i1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제35조제2항제2호. 손해배상 책임 중 ‘5배 이내’. -/
abbrev bound35p2i2 (multiple : Nat) : Prop :=
  multiple ≤ 5

end KoreanLaw.Subcontracting
