import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특정 금융거래정보의 보고 및 이용 등에 관한 법률 -/

namespace KoreanLaw.FinancialTransactions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .financialTransactions :=
  ⟨"금융회사등", "제2조제1호", "\"금융회사등\"이란 다음 각 목의 자를 말한다.\n가. 「한국산업은행법」에 따른 한국산업은행\n나. 「한국수출입은행법」에 따른 한국수출입은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「은행법」에 따른 은행\n마. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자, 투자중개업자, 집합투자업자, 신탁업자, 증권금융회사, 종합금융회사 및 명의개서대행회사\n바. 「상호저축은행법」에 따른 상호저축은행과 상호저축은행중앙회\n사. 「농업협동조합법」에 따른 조합과 농협은행\n아. 「수산업협동조합법」에 따른 조합과 수협은행\n자. 「신용협동조합법」에 따른 신용협동조합과 신용협동조합중앙회\n차. 「새마을금고법」에 따른 금고와 중앙회\n카. 「보험업법」에 따른 보험회사\n타. 「우체국예금ㆍ보험에 관한 법률」에 따른 체신관서\n파. 「관광진흥법」에 따라 허가를 받아 카지노업을 하는 카지노 사업자(이하 \"카지노사업자\"라 한다)\n하. 「가상자산 이용자 보호 등에 관한 법률」 제2조제2호에 따른 가상자산사업자(이하 \"가상자산사업자\"라 한다)\n거. 제2호에 따른 금융거래등을 하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융거래등» : LegalTerm .financialTransactions :=
  ⟨"금융거래등", "제2조제2호", "\"금융거래등\"이란 다음 각 목의 것을 말한다.\n가. 금융회사등이 금융자산(「금융실명거래 및 비밀보장에 관한 법률」 제2조제2호에 따른 금융자산을 말한다)을 수입ㆍ매매ㆍ환매ㆍ중개ㆍ할인ㆍ발행ㆍ상환ㆍ환급ㆍ수탁ㆍ등록ㆍ교환하거나 그 이자ㆍ할인액 또는 배당을 지급하는 것과 이를 대행하는 것, 그 밖에 금융자산을 대상으로 하는 거래로서 총리령으로 정하는 것\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 파생상품시장에서의 거래, 그 밖에 대통령령으로 정하는 것\n다. 카지노사업자의 영업장에서 현금 또는 수표를 대신하여 쓰이는 것으로서 대통령령으로 정하는 것과 현금 또는 수표를 교환하는 거래\n라. 가상자산사업자가 「가상자산 이용자 보호 등에 관한 법률」에 따라 수행하는 업무(이하 \"가상자산거래\"라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가상자산» : LegalTerm .financialTransactions :=
  ⟨"가상자산", "제2조제3호", "\"가상자산\"이란 「가상자산 이용자 보호 등에 관한 법률」 제2조제1호에 따른 가상자산을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«불법재산» : LegalTerm .financialTransactions :=
  ⟨"불법재산", "제2조제4호", "\"불법재산\"이란 다음 각 목의 것을 말한다.\n가. 「범죄수익은닉의 규제 및 처벌 등에 관한 법률」 제2조제4호에 따른 범죄수익등\n나. 「마약류 불법거래 방지에 관한 특례법」 제2조제5항에 따른 불법수익등\n다. 「공중 등 협박목적 및 대량살상무기확산을 위한 자금조달행위의 금지에 관한 법률」 제2조제1호에 따른 공중협박자금"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자금세탁행위» : LegalTerm .financialTransactions :=
  ⟨"자금세탁행위", "제2조제5호", "\"자금세탁행위\"란 다음 각 목의 행위를 말한다.\n가. 「범죄수익은닉의 규제 및 처벌 등에 관한 법률」 제3조에 따른 범죄행위\n나. 「마약류 불법거래 방지에 관한 특례법」 제7조에 따른 범죄행위\n다. 「조세범 처벌법」 제3조, 「관세법」 제270조, 「지방세기본법」 제102조 또는 「특정범죄 가중처벌 등에 관한 법률」 제8조의 죄를 범할 목적 또는 세법에 따라 납부하여야 하는 조세(「지방세기본법」에 따른 지방세를 포함한다. 이하 같다)를 탈루할 목적으로 재산의 취득ㆍ처분 또는 발생 원인에 관한 사실을 가장(假裝)하거나 그 재산을 은닉하는 행위"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공중협박자금조달행위» : LegalTerm .financialTransactions :=
  ⟨"공중협박자금조달행위", "제2조제6호", "\"공중협박자금조달행위\"란 「공중 등 협박목적 및 대량살상무기확산을 위한 자금조달행위의 금지에 관한 법률」 제6조제1항의 죄에 해당하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .financialTransactions :=
  ⟨"대주주", "제2조제7호", "\"대주주\"란 다음 각 목의 어느 하나에 해당하는 주주를 말한다.\n가. 가상자산사업자의 의결권 있는 발행주식(출자지분을 포함한다. 이하 같다) 총수를 기준으로 본인 및 그와 대통령령으로 정하는 특수한 관계에 있는 자(이하 \"특수관계인\"이라 한다)가 누구의 명의로 하든지 자기의 계산으로 소유하는 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 합하여 그 수가 가장 많은 경우의 그 본인(이하 \"최대주주\"라 한다)\n나. 다음 각 1) 및 2)의 어느 하나에 해당하는 자(이하 \"주요주주\"라 한다)\n1) 누구의 명의로 하든지 자기의 계산으로 가상자산사업자의 의결권 있는 발행주식 총수의 100분의 10 이상의 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 소유하는 자\n2) 임원의 임면 등의 방법으로 가상자산사업자의 주요 경영사항에 대하여 사실상의 영향력을 행사하는 주주 또는 출자자로서 대통령령으로 정하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 금융정보분석원 중 ‘매년’의 주기. -/
abbrev annual3p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조제1항. 불법재산 등으로 의심되는 거래의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제1항. 금융회사등의 고액 현금거래 보고 중 ‘30일 이내’. -/
abbrev bound4s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조제3항. 금융회사등의 조치 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제5조의2제4항. 금융회사등의 고객 확인의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제7조제4항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제5항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제5항제2호. 신고 중 ‘3회 이상’. -/
abbrev bound7p5i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조제6항. 신고 중 ‘5년 이하’. -/
abbrev bound7p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제11항. 수사기관 등에 대한 정보 제공 중 ‘1년 이내’. -/
abbrev bound10p11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조의2제1항. 특정금융거래정보 제공사실의 통보 중 ‘10일 이내’. -/
abbrev bound10s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조의2제2항. 특정금융거래정보 제공사실의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 외국금융정보분석기구와의 정보 교환 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조제1항. 금융거래정보의 비밀보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제2항. 금융회사등의 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 금융회사등의 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항제2호. 금융회사등의 감독ㆍ검사 등 중 ‘3회 이상’. -/
abbrev bound15p4i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제15조의2제2항. 외국 금융감독ㆍ검사기관과의 업무협조 등 중 각 호의 결합(모두). -/
abbrev allItems15s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 벌칙 중 ‘5년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제17조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제17조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare19 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.FinancialTransactions
