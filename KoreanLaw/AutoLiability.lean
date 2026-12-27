import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자동차손해배상 보장법 -/

namespace KoreanLaw.AutoLiability

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .autoLiability :=
  ⟨"자동차", "제2조제1호", "“자동차”란 「자동차관리법」의 적용을 받는 자동차와 「건설기계관리법」의 적용을 받는 건설기계 중 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«자율주행자동차» : LegalTerm .autoLiability :=
  ⟨"자율주행자동차", "제2조제1호의2", "“자율주행자동차”란 「자동차관리법」 제2조제1호의3에 따른 자율주행자동차를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«운행» : LegalTerm .autoLiability :=
  ⟨"운행", "제2조제2호", "“운행”이란 사람 또는 물건의 운송 여부와 관계없이 자동차를 그 용법에 따라 사용하거나 관리하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자동차보유자» : LegalTerm .autoLiability :=
  ⟨"자동차보유자", "제2조제3호", "“자동차보유자”란 자동차의 소유자나 자동차를 사용할 권리가 있는 자로서 자기를 위하여 자동차를 운행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«운전자» : LegalTerm .autoLiability :=
  ⟨"운전자", "제2조제4호", "“운전자”란 다른 사람을 위하여 자동차를 운전하거나 운전을 보조하는 일에 종사하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«책임보험» : LegalTerm .autoLiability :=
  ⟨"책임보험", "제2조제5호", "“책임보험”이란 자동차보유자와 「보험업법」에 따라 허가를 받아 보험업을 영위하는 자(이하 “보험회사”라 한다)가 자동차의 운행으로 다른 사람이 사망하거나 부상한 경우 이 법에 따른 손해배상책임을 보장하는 내용을 약정하는 보험을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«책임공제» : LegalTerm .autoLiability :=
  ⟨"책임공제", "제2조제6호", "“책임공제(責任共濟)”란 사업용 자동차의 보유자와 「여객자동차 운수사업법」, 「화물자동차 운수사업법」, 「건설기계관리법」 또는 「생활물류서비스산업발전법」에 따라 공제사업을 하는 자(이하 “공제사업자”라 한다)가 자동차의 운행으로 다른 사람이 사망하거나 부상한 경우 이 법에 따른 손해배상책임을 보장하는 내용을 약정하는 공제를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«자동차보험진료수가» : LegalTerm .autoLiability :=
  ⟨"자동차보험진료수가", "제2조제7호", "“자동차보험진료수가(診療酬價)”란 자동차의 운행으로 사고를 당한 자(이하 “교통사고환자”라 한다)가 「의료법」에 따른 의료기관(이하 “의료기관”이라 한다)에서 진료를 받음으로써 발생하는 비용으로서 다음 각 목의 어느 하나의 경우에 적용되는 금액을 말한다.\n가. 보험회사(공제사업자를 포함한다. 이하 “보험회사등”이라 한다)의 보험금(공제금을 포함한다. 이하 “보험금등”이라 한다)으로 해당 비용을 지급하는 경우\n나. 제30조에 따른 자동차손해배상 보장사업의 보상금으로 해당 비용을 지급하는 경우\n다. 교통사고환자에 대한 배상(제30조에 따른 보상을 포함한다)이 종결된 후 해당 교통사고로 발생한 치료비를 교통사고환자가 의료기관에 지급하는 경우"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자동차사고 피해지원사업» : LegalTerm .autoLiability :=
  ⟨"자동차사고 피해지원사업", "제2조제8호", "“자동차사고 피해지원사업”이란 자동차사고로 인한 피해를 구제하거나 예방하기 위한 사업을 말하며, 다음 각 목과 같이 구분한다.\n가. 자동차손해배상 보장사업: 제30조에 따라 국토교통부장관이 자동차사고 피해를 보상하는 사업\n나. 자동차사고 피해예방사업: 제30조의2에 따라 국토교통부장관이 자동차사고 피해예방을 지원하는 사업\n다. 자동차사고 피해자 가족 등 지원사업: 제30조제2항에 따라 국토교통부장관이 자동차사고 피해자 및 가족을 지원하는 사업\n라. 자동차사고 후유장애인 재활지원사업: 제31조에 따라 국토교통부장관이 자동차사고 후유장애인 등의 재활을 지원하는 사업"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자율주행자동차사고» : LegalTerm .autoLiability :=
  ⟨"자율주행자동차사고", "제2조제9호", "“자율주행자동차사고”란 자율주행자동차의 운행 중에 그 운행과 관련하여 발생한 자동차사고를 말한다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«자동차보험정비협의회» : Institution .autoLiability :=
  ⟨"자동차보험정비협의회", "제15조의2제1항", .required, "보험회사등과 자동차정비업자는 자동차보험 정비요금에 대한 분쟁의 예방ㆍ조정 및 상호 간의 협력을 위하여 다음 각 호의 사항을 협의하는 자동차보험정비협의회(이하 “협의회”라 한다)를 구성하여야 한다.\n1. 정비요금(표준 작업시간과 공임 등을 포함한다)의 산정에 관한 사항\n2. 제1호에 따른 정비요금의 조사ㆍ연구 및 연구결과의 갱신 등에 관한 사항\n3. 그 밖에 보험회사등과 자동차정비업자의 상호 협력을 위하여 필요한 사항"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«자동차보험진료수가분쟁심의회» : Institution .autoLiability :=
  ⟨"자동차보험진료수가분쟁심의회", "제17조제1항", .required, "보험회사등과 의료기관은 서로 협의하여 자동차보험진료수가와 관련된 분쟁의 예방 및 신속한 해결을 위한 다음 각 호의 업무를 수행하기 위하여 자동차보험진료수가분쟁심의회(이하 “심의회”라 한다)를 구성하여야 한다.\n1. 자동차보험진료수가에 관한 분쟁의 심사ㆍ조정\n2. 자동차보험진료수가기준의 제정ㆍ변경 등에 관한 심의\n3. 제1호 및 제2호의 업무와 관련된 조사ㆍ연구"⟩

/-- 제23조의3제1항. 설치 선언. -/
def «설치».«자동차손해배상보장위원회» : Institution .autoLiability :=
  ⟨"자동차손해배상보장위원회", "제23조의3제1항", .required, "자동차 사고와 관련된 이해관계자의 손해배상 및 사회복귀 지원 등과 관련된 사항을 심의ㆍ의결 또는 조정하기 위하여 국토교통부장관 소속으로 자동차손해배상보장위원회를 둔다."⟩

/-- 제39조의3제1항. 설치 선언. -/
def «설치».«자동차손해배상진흥원» : Institution .autoLiability :=
  ⟨"자동차손해배상진흥원", "제39조의3제1항", .optional, "국토교통부장관은 자동차손해배상 보장사업의 체계적인 지원 및 공제사업자에 대한 검사 업무 등을 수행하기 위하여 자동차손해배상진흥원을 설립할 수 있다."⟩

/-- 제39조의14제1항. 설치 선언. -/
def «설치».«자율주행자동차사고조사위원회» : Institution .autoLiability :=
  ⟨"자율주행자동차사고조사위원회", "제39조의14제1항", .optional, "국토교통부장관은 제39조의17제1항에 따른 자율주행정보 기록장치(이하 “자율주행정보 기록장치”라 한다)에 기록된 자율주행정보 기록의 수집ㆍ분석을 통하여 사고원인을 규명하고, 자율주행자동차사고 관련 정보를 제공하기 위하여 필요한 경우 자율주행자동차사고조사위원회(이하 “사고조사위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제50조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .autoLiability :=
  ⟨"범칙행위", "제50조제1항", "이 장에서 “범칙행위”란 제46조제3항의 죄에 해당하는 위반행위(의무보험에 가입되어 있지 아니한 자동차를 운행하다가 교통사고를 일으킨 경우는 제외한다)를 뜻하며, 그 구체적인 범위는 대통령령으로 정한다."⟩

/-- 제50조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .autoLiability :=
  ⟨"범칙자", "제50조제2항", "이 장에서 “범칙자”란 범칙행위를 한 자로서 다음 각 호의 어느 하나에 해당하지 아니하는 자를 뜻한다.\n1. 범칙행위를 상습적으로 하는 자\n2. 죄를 범한 동기ㆍ수단 및 결과 등을 헤아려 통고처분을 하는 것이 상당하지 아니하다고 인정되는 자"⟩

/-- 제50조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .autoLiability :=
  ⟨"범칙금", "제50조제3항", "이 장에서 “범칙금”이란 범칙자가 제51조에 따른 통고처분에 의하여 국고 또는 특별자치도ㆍ시ㆍ군 또는 구(자치구를 말한다)의 금고에 내야 할 금전을 뜻한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제5항. 자동차보험진료수가분쟁심의회 위원의 임기와 보궐위원 잔여기간. -/
abbrev reviewMember (replacement : Bool) (remaining months : Nat) : Prop :=
  months = (if replacement then remaining else 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 보험 등의 가입 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의2제1항. 보험 등의 가입 의무 면제 중 ‘3개월 이상’. -/
abbrev bound5s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제5조의2제1항. 보험 등의 가입 의무 면제 중 ‘2년 이하’. -/
abbrev bound5s2p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제1항. 의무보험 미가입자에 대한 조치 등 중 ‘1개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제2항. 의무보험 미가입자에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제3항. 의무보험 미가입자에 대한 조치 등 중 ‘10일 이상 15일 이하’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 15

/-- 제6조제5항. 의무보험 미가입자에 대한 조치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제4항. 자동차보험진료수가의 청구 및 지급 중 ‘30일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제4항. 자동차보험진료수가의 청구 및 지급 중 ‘14일 이내’. -/
abbrev bound12p4n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조의3제1항. 전문심사기관의 조정 및 정산 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의3제2항. 전문심사기관의 조정 및 정산 등 중 ‘5년 이내’. -/
abbrev bound12s3p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제3항. 진료기록의 열람 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제5항. 진료기록의 열람 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation14p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제5항. 자동차보험정비협의회 중 ‘1회 이상’. -/
abbrev bound15s2p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조의2제5항. 자동차보험정비협의회 중 ‘매년’의 주기. -/
abbrev annual15s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제6항. 자동차보험정비협의회 중 ‘매년’의 주기. -/
abbrev annual15s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 자동차보험진료수가의 심사 청구 등 중 ‘30일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 심사와 결정의 효력 등 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 심사와 결정의 효력 등 중 ‘7일 이내’. -/
abbrev bound21p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의2. 자료의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의4제1항. 자동차손해배상보장위원회의 구성 등 중 ‘50명 이내’. -/
abbrev bound23s4p1 (people : Nat) : Prop :=
  people ≤ 50

/-- 제25조. 보험 계약의 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조제1항. 보험금등의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 자동차손해배상 보장사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 재활시설운영자의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항제4호. 재활시설운영자의 지정 취소 중 ‘3회 이상’. -/
abbrev bound33p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제33조제3항. 재활시설운영자의 지정 취소 중 ‘2년 이내’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제1항. 분담금의 체납처분 중 ‘10일 이상’. -/
abbrev bound38p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제39조제3항. 청구권 등의 대위 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의3제4항. 자동차손해배상진흥원의 설립 중 각 호의 결합(모두). -/
abbrev allItems39s3p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제39조의5제1항. 임원 등 중 ‘12명 이내’. -/
abbrev bound39s5p1 (people : Nat) : Prop :=
  people ≤ 12

/-- 제39조의5제6항. 임원 등 중 ‘13명 이내’. -/
abbrev bound39s5p6 (people : Nat) : Prop :=
  people ≤ 13

/-- 제39조의10제4항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound39s10p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제39조의12제2항. 기금의 조성 및 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s12p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item10 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item10 ∨ item12 ∨ item13 ∨ item14

/-- 제42조제1항. 의무보험 미가입자에 대한 등록 등 처분의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의4. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item2 item3 item3s2 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제46조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound46p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제4항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제48조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item3s2 item3s3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4

/-- 제48조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제48조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount48p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제2항. 통칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound52p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제52조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound52p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제53조제2항. 통고처분의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.AutoLiability
