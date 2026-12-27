import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자산유동화에 관한 법률 -/

namespace KoreanLaw.Securitization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자산유동화» : LegalTerm .securitization :=
  ⟨"자산유동화", "제2조제1호", "“자산유동화”란 다음 각 목의 행위를 말한다.\n가. 유동화전문회사[자산유동화업무를 전업(專業)으로 하는 외국법인을 포함한다]가 자산보유자로부터 양도받은 유동화자산을 기초로 유동화증권을 발행하고, 해당 유동화자산의 관리ㆍ운용ㆍ처분에 따른 수익이나 차입금 등으로 유동화증권의 원리금 또는 배당금을 지급하는 일련의 행위\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자(이하 “신탁업자”라 한다)가 자산보유자로부터 신탁받은 유동화자산을 기초로 유동화증권을 발행하고, 해당 유동화자산의 관리ㆍ운용ㆍ처분에 따른 수익이나 차입금 등으로 유동화증권의 수익금을 지급하는 일련의 행위\n다. 신탁업자가 유동화증권을 발행하여 신탁받은 금전으로 자산보유자로부터 유동화자산을 양도받아 해당 유동화자산의 관리ㆍ운용ㆍ처분에 따른 수익이나 차입금 등으로 유동화증권의 수익금을 지급하는 일련의 행위\n라. 유동화전문회사 또는 신탁업자가 다른 유동화전문회사 또는 다른 신탁업자로부터 양도받거나 신탁받은 유동화자산 또는 유동화증권을 기초로 하여 유동화증권을 발행하고 당초에 양도받거나 신탁받은 유동화자산 또는 유동화증권의 관리ㆍ운용ㆍ처분에 따른 수익이나 차입금 등으로 자기가 발행한 유동화증권의 원리금ㆍ배당금 또는 수익금을 지급하는 일련의 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자산보유자» : LegalTerm .securitization :=
  ⟨"자산보유자", "제2조제2호", "“자산보유자”란 유동화자산을 보유하고 있는 다음 각 목의 자를 말한다.\n가. 국가\n나. 지방자치단체\n다. 「한국산업은행법」에 따른 한국산업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「중소기업은행법」에 따른 중소기업은행\n바. 「은행법」에 따른 인가를 받아 설립된 은행(같은 법 제59조, 「새마을금고법」 제6조 및 「신용협동조합법」 제6조에 따라 은행으로 보는 자를 포함한다)\n사. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자ㆍ투자중개업자ㆍ집합투자업자 또는 종합금융회사\n아. 「보험업법」에 따른 보험회사\n자. 「상호저축은행법」에 따른 상호저축은행\n차. 「여신전문금융업법」에 따른 여신전문금융회사\n카. 「한국자산관리공사 설립 등에 관한 법률」에 따른 한국자산관리공사(이하 “한국자산관리공사”라 한다)\n타. 「한국토지주택공사법」에 따른 한국토지주택공사(이하 “한국토지주택공사”라 한다)\n파. 「주택도시기금법」에 따른 주택도시기금을 운용ㆍ관리하는 자\n하. 「주식회사 등의 외부감사에 관한 법률」 제4조제1항제1호 또는 제3호에 따라 외부감사를 받는 회사(해당 회사에 준하는 외국법인 중 자국의 법령에 따라 회계감사를 받는 외국법인을 포함한다) 중 자산규모 및 재무상태 등을 고려하여 금융위원회가 정하여 고시하는 기준을 충족하는 회사\n거. 「기업구조조정투자회사법」에 따른 기업구조조정투자회사\n너. 「농업협동조합법」에 따른 농협은행\n더. 「수산업협동조합법」에 따른 수협은행\n러. 그 밖에 가목부터 더목까지에 준하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유동화자산» : LegalTerm .securitization :=
  ⟨"유동화자산", "제2조제3호", "“유동화자산”이란 자산유동화의 대상이 되는 채권(채무자의 특정 여부에 관계없이 장래에 발생할 채권을 포함한다), 부동산, 지식재산권 및 그 밖의 재산권을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«유동화증권» : LegalTerm .securitization :=
  ⟨"유동화증권", "제2조제4호", "“유동화증권”이란 유동화자산을 기초로 하여 제3조에 따른 자산유동화계획에 따라 발행되는 주권, 출자증권, 사채(社債), 수익증권, 그 밖의 증권이나 증서를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유동화전문회사» : LegalTerm .securitization :=
  ⟨"유동화전문회사", "제2조제5호", "“유동화전문회사”란 제17조 및 제20조에 따라 설립되어 자산유동화업무를 하는 회사를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제3항. 관리계약 해지에 따른 수령권 소멸로 채무자에게 대항하지 못하는 경우. -/
abbrev debtorProtected (authorityLostOnTermination knew couldKnow : Prop) : Prop :=
  authorityLostOnTermination ∧ ¬knew ∧ ¬couldKnow

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 자산유동화계획 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제1항. 등록의 거부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 자산양도 등의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2. 근저당권으로 담보된 채권의 확정 중 ‘10일 이내’. -/
abbrev bound7s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제1항. 「자본시장과 금융투자업에 관한 법률」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 주주총회 등 중 ‘10억원 미만’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won < 1000000000

/-- 제24조. 해산사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조의2제1항. 유동화전문회사등의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2제1항. 자산유동화계획의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 ‘3년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Securitization
