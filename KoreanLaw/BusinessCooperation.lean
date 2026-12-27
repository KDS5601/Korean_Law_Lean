import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대ㆍ중소기업 상생협력 촉진에 관한 법률 -/

namespace KoreanLaw.BusinessCooperation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .businessCooperation :=
  ⟨"중소기업", "제2조제1호", "“중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대기업» : LegalTerm .businessCooperation :=
  ⟨"대기업", "제2조제2호", "“대기업”이란 중소기업이 아닌 기업을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .businessCooperation :=
  ⟨"금융회사", "제2조제2호의2", "“금융회사”란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「은행법」에 따른 은행\n나. 「상호저축은행법」에 따른 상호저축은행과 그 중앙회\n다. 「농업협동조합법」에 따른 농업협동조합과 그 중앙회 및 농협은행\n라. 「수산업협동조합법」에 따른 수산업협동조합과 그 중앙회 및 수협은행\n마. 「새마을금고법」에 따른 금고와 그 중앙회\n바. 그 밖에 금융업무를 수행하는 기관으로서 대통령령으로 정하는 기관"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«상생협력» : LegalTerm .businessCooperation :=
  ⟨"상생협력", "제2조제3호", "“상생협력”이란 대기업과 중소기업 간, 중소기업 상호간 또는 위탁기업과 수탁기업(受託企業) 간에 기술, 인력, 자금, 구매, 판로 등의 부문에서 서로 이익을 증진하기 위하여 하는 공동의 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수탁ㆍ위탁거래» : LegalTerm .businessCooperation :=
  ⟨"수탁ㆍ위탁거래", "제2조제4호", "“수탁ㆍ위탁거래”란 제조, 공사, 가공, 수리, 판매, 용역을 업(業)으로 하는 자가 물품, 부품, 반제품(半製品) 및 원료 등(이하 “물품등”이라 한다)의 제조, 공사, 가공, 수리, 용역 또는 기술개발(이하 “제조등”이라 한다)을 다른 중소기업에 위탁하고, 제조등을 위탁받은 중소기업이 전문적으로 물품등의 제조등을 하는 거래를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«위탁기업» : LegalTerm .businessCooperation :=
  ⟨"위탁기업", "제2조제5호", "“위탁기업”이란 제4호에 따른 위탁을 하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수탁기업» : LegalTerm .businessCooperation :=
  ⟨"수탁기업", "제2조제6호", "“수탁기업”이란 제4호에 따른 위탁을 받은 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«중소기업자단체» : LegalTerm .businessCooperation :=
  ⟨"중소기업자단체", "제2조제7호", "“중소기업자단체”란 「중소기업협동조합법」 제3조에 따른 중소기업협동조합과 중소벤처기업부령으로 정하는 중소기업 관련 단체를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«어음대체결제» : LegalTerm .businessCooperation :=
  ⟨"어음대체결제", "제2조제8호", "“어음대체결제”란 위탁기업이 물품등의 납품대금을 「조세특례제한법」 제7조의2제3항제5호부터 제7호까지의 규정에 따른 기업구매전용카드, 외상매출채권 담보대출, 구매 론 제도, 그 밖에 어음을 대체하여 사용되는 결제수단으로서 대통령령으로 정하는 수단으로 지급하는 것을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«상생결제» : LegalTerm .businessCooperation :=
  ⟨"상생결제", "제2조제8호의2", "“상생결제”란 위탁기업 또는 수탁기업이 다음 각 목의 요건을 모두 충족하는 외상매출채권으로 납품대금을 지급하는 것을 말한다.\n가. 수탁기업이 위탁기업으로부터 납품대금으로 받은 외상매출채권을 담보로 다른 수탁기업에게 새로운 외상매출채권을 발행하여 납품대금을 지급할 수 있을 것\n나. 여러 단계의 하위 수탁기업들이 위탁기업이 발행한 외상매출채권과 동일한 금리조건의 외상매출채권으로 납품대금을 지급할 수 있을 것\n다. 금융기관이 수탁기업에 대하여 상환청구권을 행사할 수 없는 것으로 약정될 것\n라. 외상매출채권은 그 만기일이 도래하는 때에 대통령령으로 정하는 바에 따라 별도로 지정된 전용예치계좌에서 현금으로 인출되어 상환될 것"⟩

/-- 제2조제8호의3. 정의 선언. -/
def «정의».«중앙관서 및 지방자치단체의 상생결제» : LegalTerm .businessCooperation :=
  ⟨"중앙관서 및 지방자치단체의 상생결제", "제2조제8호의3", "“중앙관서 및 지방자치단체의 상생결제”란 「국가재정법」 제6조에 따른 중앙관서 및 「지방자치법」 제2조에 따른 지방자치단체(「지방교육자치에 관한 법률」에 따른 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육청을 포함한다)가 공공부문과 중소기업 간 협력을 촉진하기 위하여 상생결제 방식으로 제22조제6항에 따라 납품대금을 지급하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기술자료» : LegalTerm .businessCooperation :=
  ⟨"기술자료", "제2조제9호", "“기술자료”란 물품등의 제조등 방법, 생산 방법, 그 밖에 영업활동에 유용하고 독립된 경제적 가치가 있는 것으로서 대통령령으로 정하는 자료를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«동반성장지수» : LegalTerm .businessCooperation :=
  ⟨"동반성장지수", "제2조제10호", "“동반성장지수”란 대ㆍ중소기업 간 동반성장을 촉진하기 위하여 동반성장의 수준을 평가하여 계량화한 지표를 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«상생금융지수» : LegalTerm .businessCooperation :=
  ⟨"상생금융지수", "제2조제10호의2", "“상생금융지수”란 동반성장지수 중 중소기업과 금융회사 간 동반성장을 촉진하기 위하여 금융회사의 상생협력 실적 및 중소기업의 만족도 등을 평가하여 계량화한 지표를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«중소기업 적합업종ㆍ품목» : LegalTerm .businessCooperation :=
  ⟨"중소기업 적합업종ㆍ품목", "제2조제11호", "“중소기업 적합업종ㆍ품목”(이하 “적합업종”이라 한다)이란 중소기업의 경영안정을 위하여 대ㆍ중소기업 간의 합리적 역할분담을 통하여 중소기업의 형태로 사업을 영위하는 것이 적합한 업종ㆍ품목을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«주요 원재료» : LegalTerm .businessCooperation :=
  ⟨"주요 원재료", "제2조제12호", "“주요 원재료”란 수탁ㆍ위탁거래에서 물품등의 제조등에 사용되는 원재료로서 그 비용이 납품대금의 100분의 10 이상인 원재료를 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«주요 에너지경비» : LegalTerm .businessCooperation :=
  ⟨"주요 에너지경비", "제2조제12호의2", "“주요 에너지경비”란 수탁ㆍ위탁거래에서 물품등의 제조등에 사용되는 에너지(「에너지법」 제2조제1호 및 제3호에 따른 에너지를 말한다)에 대한 요금으로서 그 비용이 납품대금의 100분의 10 이상인 에너지 요금을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«납품대금 연동» : LegalTerm .businessCooperation :=
  ⟨"납품대금 연동", "제2조제13호", "“납품대금 연동”이란 주요 원재료의 가격 또는 주요 에너지경비가 위탁기업과 수탁기업이 100분의 10 이내의 범위에서 협의하여 정한 비율 이상 변동하는 경우 그 변동분에 연동하여 납품대금을 조정하는 것을 말한다."⟩

/-- 제8조제2항. 설치 선언. -/
def «설치».«추진본부» : Institution .businessCooperation :=
  ⟨"추진본부", "제8조제2항", .optional, "중소벤처기업부장관은 성과공유제의 확산을 지원하기 위하여 중소벤처기업부령으로 정하는 법인이나 단체에 성과공유제 확산 추진본부(이하 “추진본부”라 한다)를 설치할 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«수탁기업협의회» : Institution .businessCooperation :=
  ⟨"수탁기업협의회", "제17조제1항", .optional, "수탁기업(수탁기업이 위탁받은 물품등의 제조등을 하기 위하여 그 일부를 다시 위탁하는 경우 그 2차 수탁기업을 포함한다)은 위탁기업과 대등한 거래관계를 유지하고 기술정보의 교환 및 공동기술개발 등을 촉진하기 위하여 위탁기업별ㆍ지역별ㆍ업종별로 수탁기업협의회를 구성할 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«대ㆍ중소기업ㆍ농어업협력재단» : Institution .businessCooperation :=
  ⟨"대ㆍ중소기업ㆍ농어업협력재단", "제20조제1항", .required, "정부는 대ㆍ중소기업 상생협력을 촉진하기 위하여 대ㆍ중소기업ㆍ농어업협력재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제20조의2제1항. 설치 선언. -/
def «설치».«동반성장위원회» : Institution .businessCooperation :=
  ⟨"동반성장위원회", "제20조의2제1항", .required, "대ㆍ중소기업 간 동반성장과 관련한 민간부문의 합의를 도출하고 동반성장 문화를 조성 및 확산하기 위하여 재단에 동반성장위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제27조의2제5항. 정의 선언. -/
def «정의».«거래가 끝난 날» : LegalTerm .businessCooperation :=
  ⟨"거래가 끝난 날", "제27조의2제5항", "제1항에서 “거래가 끝난 날”이란 제조위탁ㆍ가공위탁ㆍ수리위탁ㆍ기술개발위탁의 경우에는 수탁기업이 위탁기업에 위탁받은 목적물을 납품 또는 인도한 날을, 용역위탁 중 노무 또는 기능을 제공하는 역무공급위탁의 경우에는 위탁기업이 수탁기업에 위탁한 역무공급을 완료한 날을 말하며, 용역위탁 중 역무공급 이외의 경우에는 수탁기업이 위탁기업에 위탁받은 목적물을 납품 또는 인도한 날을, 공사위탁의 경우에는 위탁기업이 수탁기업에 위탁한 공사가 완공된 날을 말한다. 다만, 수탁ㆍ위탁 계약이 중도에 해지되거나 수탁ㆍ위탁거래가 중지된 경우에는 해지 또는 중지된 날을 말한다."⟩

/-- 제28조의5제1항. 설치 선언. -/
def «설치».«수ㆍ위탁분쟁조정협의회» : Institution .businessCooperation :=
  ⟨"수ㆍ위탁분쟁조정협의회", "제28조의5제1항", .required, "제20조제2항제5호에 따른 위탁기업과 수탁기업 간 분쟁의 자율적 조정을 지원하기 위하여 재단에 수ㆍ위탁분쟁조정협의회(이하 “분쟁조정협의회”라 한다)를 설치한다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«중소기업사업조정심의회» : Institution .businessCooperation :=
  ⟨"중소기업사업조정심의회", "제31조제1항", .qualified, "대ㆍ중소기업 간 상생협력을 도모하고 제33조에 따른 사업조정을 원활하게 하기 위하여 중소벤처기업부장관 소속으로 중소기업사업조정심의회(이하 “조정심의회”라 한다)를 둔다. 다만, 중소벤처기업부장관이 제38조제2항에 따라 권한의 일부를 특별시장ㆍ통합특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 이 조에서 “특별시장등”이라 한다)에게 위임하는 경우에는 그 특별시장등 소속으로 지방자치단체 중소기업사업조정심의회(이하 “지방자치단체 조정심의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조의6제5항. 분쟁조정협의회의 구성 및 운영의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제12호. ‘주요 원재료’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2i12 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제12호의2. ‘주요 에너지경비’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2i12s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제13호. ‘납품대금 연동’의 정의 중 ‘100분의 10 이내’. -/
abbrev ratio2i13 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제4조제2항. 대ㆍ중소기업 상생협력 추진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8

/-- 제5조제1항. 대ㆍ중소기업 상생협력 추진 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 대ㆍ중소기업 상생협력 추진 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제3항. 수탁기업협의회 중 ‘매년’의 주기. -/
abbrev annual17p3 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 공공기관의 중소기업 협력 촉진 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조의2제4항. 동반성장위원회의 설치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의4제2항. 적합업종 합의 신청 등 중 ‘1년 이내’. -/
abbrev bound20s4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제3항. 약정서의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항제2호. 약정서의 발급 중 ‘90일 이내’. -/
abbrev bound21p3i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제21조제3항제3호. 약정서의 발급 중 ‘1억원 이하’(원 단위). -/
abbrev amount21p3i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제21조제4항. 약정서의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 납품대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제22조제3항. 납품대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio22p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제22조제4항. 납품대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio22p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제22조의2제3항. 공급원가 변동에 따른 납품대금의 조정 중 ‘20일 이내’. -/
abbrev bound22s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제22조의2제3항. 공급원가 변동에 따른 납품대금의 조정 중 ‘20일 이내’. -/
abbrev bound22s2p3n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제22조의2제3항. 공급원가 변동에 따른 납품대금의 조정 중 ‘15일 이내’. -/
abbrev bound22s2p3n3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조의2제7항. 공급원가 변동에 따른 납품대금의 조정 중 ‘10일 이내’. -/
abbrev bound22s2p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조의2제8항. 공급원가 변동에 따른 납품대금의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의4제4항. 납품대금 연동 확산 지원본부의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의4제4항. 납품대금 연동 확산 지원본부의 지정 등 중 ‘6개월 이내’. -/
abbrev bound22s4p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의4제4항제3호. 납품대금 연동 확산 지원본부의 지정 등 중 ‘1개월 이상’. -/
abbrev bound22s4p4i3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제24조의2제2항. 기술자료 임치제도 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제2항. 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 준수사항 중 ‘100분의 40 이내’. -/
abbrev ratio25p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제26조제2항. 공정거래위원회에 대한 조치요구 등 중 ‘6개월 이내’. -/
abbrev bound26p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조의2제1항. 제척기간 중 ‘3년 이내’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조의6제1항. 분쟁조정협의회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조의6제1항. 분쟁조정협의회의 구성 및 운영 중 ‘30명 이내’. -/
abbrev bound28s6p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제28조의6제4항. 분쟁조정협의회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의6제5항. 분쟁조정협의회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes28s6p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제28조의7제1항. 조정부 구성 및 운영 중 ‘3명 이내’. -/
abbrev bound28s7p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제28조의8제1항. 분쟁조정협의회 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조의9제6항. 분쟁조정협의회 조정 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s9p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의10제3항. 분쟁조정협의회의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의10제4항. 분쟁조정협의회의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 사업조정 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 사업조정 신청 등 중 ‘180일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제32조제6항. 사업조정 신청 등 중 ‘1년 이내’. -/
abbrev bound32p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제6항. 사업조정 신청 등 중 ‘1년 이내’. -/
abbrev bound32p6n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제7항. 사업조정 신청 등 중 ‘3개월 이내’. -/
abbrev bound32p7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제7항. 사업조정 신청 등 중 ‘3개월 이내’. -/
abbrev bound32p7n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제1항. 사업조정에 관한 권고 및 명령 중 ‘3년 이내’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제1항. 사업조정에 관한 권고 및 명령 중 ‘3년 이내’. -/
abbrev bound33p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제2항. 사업조정에 관한 권고 및 명령 중 ‘3년 이내’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제2항. 사업조정에 관한 권고 및 명령 중 ‘3년 이내’. -/
abbrev bound33p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조의2제2항제1호. 손해배상책임 중 ‘3배 이내’. -/
abbrev bound40s2p2i1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제40조의2제2항제2호. 손해배상책임 중 ‘5배 이내’. -/
abbrev bound40s2p2i2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제40조의3제1항. 손해액의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의6. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘2배 이상 10배 이하’. -/
abbrev bound41p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제41조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item1s2 item2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4

/-- 제41조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.BusinessCooperation
