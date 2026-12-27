import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국주택금융공사법 -/

namespace KoreanLaw.HousingFinance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«채권유동화» : LegalTerm .housingFinance :=
  ⟨"채권유동화", "제2조제1호", "“채권유동화”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 한국주택금융공사(이하 “공사”라 한다)가 금융기관으로부터 양수한 주택저당채권을 담보로 하여 주택저당채권담보부채권을 발행하고 그 소지자에게 원리금을 지급하는 행위\n나. 공사가 금융기관으로부터 양수한 주택저당채권을 기초로 주택저당증권을 발행하고 그 수익자에게 주택저당채권의 관리ㆍ운용 및 처분으로 생긴 수익을 분배하는 행위\n다. 공사가 금융기관으로부터 양수한 학자금대출채권을 기초로 학자금대출증권을 발행하고 그 수익자에게 학자금대출채권의 관리ㆍ운용 및 처분으로 생긴 수익을 분배하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«채권보유» : LegalTerm .housingFinance :=
  ⟨"채권보유", "제2조제2호", "“채권보유”란 공사가 채권유동화를 할 목적으로 금융기관으로부터 주택저당채권을 양수하여 보유하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주택저당채권» : LegalTerm .housingFinance :=
  ⟨"주택저당채권", "제2조제3호", "“주택저당채권”이란 「주택법」 제2조제1호에 따른 주택(「소득세법」 제89조제1항제3호에 따른 고가주택의 기준에 해당하는 주택은 제외한다. 이하 “주택”이라 한다)에 설정된 저당권(근저당권을 포함한다. 이하 같다)에 의하여 담보된 채권으로서 다음 각 목의 어느 하나에 해당하는 대출자금에 대한 채권을 말한다.\n가. 해당 주택의 구입 또는 건축에 들어간 대출자금[주택의 구입 및 건축에 들어간 자금을 보전(補塡)하기 위한 대출자금을 포함한다]\n나. 가목의 대출자금을 상환하기 위한 대출자금"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«주택저당채권담보부채권» : LegalTerm .housingFinance :=
  ⟨"주택저당채권담보부채권", "제2조제4호", "“주택저당채권담보부채권”이란 공사가 주택저당채권을 담보로 하여 발행하는 채권을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«주택저당증권» : LegalTerm .housingFinance :=
  ⟨"주택저당증권", "제2조제5호", "“주택저당증권”이란 공사가 주택저당채권을 기초로 하여 발행하는 수익증권을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«학자금대출채권» : LegalTerm .housingFinance :=
  ⟨"학자금대출채권", "제2조제6호", "“학자금대출채권”이란 금융기관이 「고등교육법」 제2조에 따른 학교(다른 법령에 따라 설치된 대학 또는 대학형태의 시설과 「평생교육법」 제33조에 따라 설치된 원격대학형태의 평생교육시설을 포함한다)의 학생에게 등록금과 학업을 위한 생활비 등의 용도로 대출한 자금에 대한 채권을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«학자금대출증권» : LegalTerm .housingFinance :=
  ⟨"학자금대출증권", "제2조제7호", "“학자금대출증권”이란 공사가 학자금대출채권을 기초로 하여 발행하는 수익증권을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«신용보증» : LegalTerm .housingFinance :=
  ⟨"신용보증", "제2조제8호", "“신용보증”이란 공사가 다음 각 목의 어느 하나의 경우에 발생하는 채무를 제55조에 따른 주택금융신용보증기금[제59조의2에 따른 주택담보노후연금보증 계정(이하 “계정”이라 한다)은 제외한다. 이하 같다]의 부담으로 보증하는 행위를 말한다.\n가. 주택수요자(외국법에 따라 외국에 영주할 수 있는 권리를 가진 사람을 제외한 대한민국 국민만 해당한다. 이하 같다)가 주택을 건축ㆍ구입ㆍ임차(전세를 포함한다) 또는 개량하거나 이에 들어간 자금을 보전하기 위하여 금융기관으로부터 대출을 받는 경우\n나. 준주택수요자(외국법에 따라 외국에 영주할 수 있는 권리를 가진 사람을 제외한 대한민국 국민만 해당한다)가 「주택법」 제2조제4호에 따른 준주택(「소득세법」 제89조제1항제3호에 따른 고가주택의 기준에 해당하지 아니하는 준주택 중 대통령령으로 정하는 준주택에 한한다)을 주거목적으로 구입ㆍ임차(전세를 포함한다) 또는 개량하거나 이에 들어간 자금을 보전하기 위하여 금융기관으로부터 대출을 받는 경우\n다. 주택사업자가 주택수요자에게 분양하거나 임대할 목적으로 주택을 건설하거나 구입하기 위하여 금융기관으로부터 대출을 받는 경우\n라. 사업주가 대통령령으로 정하는 근로자에게 분양 또는 임대(무상대여를 포함한다)의 목적으로 주택을 건설하거나 구입하기 위하여 금융기관으로부터 대출을 받는 경우\n마. 그 밖에 주택금융의 원활한 공급을 위하여 필요한 경우로서 대통령령으로 정하는 경우"⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«주택담보노후연금보증» : LegalTerm .housingFinance :=
  ⟨"주택담보노후연금보증", "제2조제8호의2", "“주택담보노후연금보증”이란 주택소유자가 주택에 저당권 설정 또는 주택소유자와 공사가 체결하는 신탁계약(주택소유자 또는 주택소유자의 배우자를 수익자로 하되, 공사를 공동수익자로 하는 계약을 말한다)에 따른 신탁을 등기하고 금융기관으로부터 대통령령으로 정하는 연금 방식으로 노후생활자금을 대출받음으로써 부담하는 금전채무를 공사가 계정의 부담으로 보증하는 행위를 말한다. 이 경우 주택소유자 또는 주택소유자의 배우자가 대통령령으로 정하는 연령 이상이어야 하며, 그 연령은 공사의 보증을 받기 위하여 최초로 주택에 저당권 설정 등기 또는 신탁 등기를 하는 시점을 기준으로 한다."⟩

/-- 제2조제8호의3. 정의 선언. -/
def «정의».«주택담보노후연금채권» : LegalTerm .housingFinance :=
  ⟨"주택담보노후연금채권", "제2조제8호의3", "“주택담보노후연금채권”이란 금융기관이 주택담보노후연금보증을 받은 사람에게 대출한 자금에 대한 채권을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«주택사업자» : LegalTerm .housingFinance :=
  ⟨"주택사업자", "제2조제9호", "“주택사업자”란 주택수요자에게 분양 또는 임대하는 것을 사업목적으로 주택을 건설하거나 구입하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .housingFinance :=
  ⟨"사업주", "제2조제10호", "“사업주”란 제8호라목에 따른 근로자와 고용계약을 체결하고 이들에게 급여를 지급하는 자로서 국가, 지방자치단체, 공공단체 및 그 밖의 사업체를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .housingFinance :=
  ⟨"금융기관", "제2조제11호", "“금융기관”이란 다음 각 목의 어느 하나에 해당하는 기금 또는 기관을 말한다.\n가. 「주택도시기금법」에 따른 주택도시기금\n나. 「은행법」에 따라 인가를 받아 설립된 은행(같은 법 제59조에 따라 은행으로 보는 외국은행의 국내지점 또는 대리점을 포함한다)\n다. 「한국산업은행법」에 따른 한국산업은행\n라. 「중소기업은행법」에 따른 중소기업은행\n마. 「신용협동조합법」에 따른 신용협동조합중앙회\n바. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자업자(부동산신탁업만을 운영하는 신탁업자는 제외한다) 및 증권금융회사\n사. 「보험업법」에 따른 보험회사\n아. 「상호저축은행법」에 따른 상호저축은행\n자. 「여신전문금융업법」에 따른 여신전문금융회사\n차. 「농업협동조합법」에 따른 농협은행\n카. 「수산업협동조합법」에 따른 수협은행\n타. 「새마을금고법」에 따른 새마을금고중앙회\n파. 그 밖에 가목부터 타목까지의 규정에 준하는 자로서 대통령령으로 정하는 자"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«주택금융운영위원회» : Institution .housingFinance :=
  ⟨"주택금융운영위원회", "제9조제1항", .required, "공사의 업무 운영에 관한 기본방침을 수립하고 업무계획 등을 심의하기 위하여 공사에 주택금융운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조의2. 대출 전에 양수 약정을 체결할 주택저당채권의 상환기간 하한. -/
abbrev advanceAgreement (beforeLoan : Prop) (repaymentYears : Nat) : Prop :=
  beforeLoan → 10 ≤ repaymentYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제9조제3항. 설치 및 기능 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제4항. 설치 및 기능 중 각 호의 결합(모두). -/
abbrev allItems9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제5항. 설치 및 기능 중 ‘1회 이상’. -/
abbrev bound9p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제4항. 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제12조제1항. 임원 중 ‘4명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 4

/-- 제12조제1항. 임원 중 ‘4명 이상’. -/
abbrev bound12p1n2 (people : Nat) : Prop :=
  people ≥ 4

/-- 제16조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2. 주택저당채권의 사전 양수 약정 중 ‘10년 이상’. -/
abbrev bound22s2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제23조제2항. 채권유동화계획의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems23p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제23조제3항. 채권유동화계획의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 주택저당채권 양도등의 대항요건에 관한 특례 중 ‘2회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제27조제1항. 근저당권으로 담보한 채권의 확정 중 ‘10일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제28조제3항. 저당권의 취득에 관한 특례 등 중 ‘100분의 50 이상’. -/
abbrev ratio28p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제33조. 주택저당증권 등의 발행 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 채무자에 대한 정보의 제공 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제3항. 신용보증관계의 성립 중 ‘60일 이내’. -/
abbrev bound37p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제39조제3항. 구상권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 채권자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조의2제5항. 주택담보노후연금보증 관계의 성립 등 중 ‘60일 이내’. -/
abbrev bound43s2p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제43조의4제2항. 주택담보노후연금채권 등의 행사 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항. 공사의 업무위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제2항. 업무계획ㆍ예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound48p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제3항. 기금의 회계 및 결산 중 ‘3개월 이내’. -/
abbrev bound59p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제60조제3항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제68조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제68조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제69조. 벌칙 적용 시 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem69 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.HousingFinance
