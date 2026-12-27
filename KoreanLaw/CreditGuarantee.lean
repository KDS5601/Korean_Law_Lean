import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신용보증기금법 -/

namespace KoreanLaw.CreditGuarantee

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업» : LegalTerm .creditGuarantee :=
  ⟨"기업", "제2조제1호", "“기업”이란 사업을 하는 개인 및 법인과 이들의 단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신용보증» : LegalTerm .creditGuarantee :=
  ⟨"신용보증", "제2조제2호", "“신용보증”이란 기업이 부담하는 다음 각 목의 채무를 신용보증기금(이하 “기금”이라 한다)이 보증하는 것을 말한다.\n가. 기업이 금융회사등으로부터 자금의 대출ㆍ급부 등을 받음으로써 금융회사등에 대하여 부담하는 금전채무\n나. 기업의 채무를 금융회사등이 보증하는 경우에 그 보증채무의 이행으로 인한 구상(求償)에 응하여야 할 금전채무\n다. 「자본시장과 금융투자업에 관한 법률」 제119조에 따라 모집하는 기업의 사채\n라. 그 밖에 기업의 채무 중 대통령령으로 정하는 금전채무"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .creditGuarantee :=
  ⟨"금융회사등", "제2조제3호", "“금융회사등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「은행법」 제2조제1항제2호에 따른 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자\n바. 「농업협동조합법」 제161조의11에 따른 농협은행\n사. 「수산업협동조합법」 제141조의4에 따른 수협은행\n아. 기업에 자금을 융통하는 것을 업(業)으로 하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«채권자» : LegalTerm .creditGuarantee :=
  ⟨"채권자", "제2조제4호", "“채권자”란 기금이 신용보증을 한 채무의 채권자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기본재산» : LegalTerm .creditGuarantee :=
  ⟨"기본재산", "제2조제5호", "“기본재산”이란 기금이 이 법의 목적을 달성하기 위하여 그 재산적 기초로서 출연 또는 그 밖의 방법으로 조성한 재산을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신용정보» : LegalTerm .creditGuarantee :=
  ⟨"신용정보", "제2조제6호", "“신용정보”란 「신용정보의 이용 및 보호에 관한 법률」 제2조제1호에 따른 신용정보를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재보증» : LegalTerm .creditGuarantee :=
  ⟨"재보증", "제2조제7호", "“재보증”이란 기금이 제23조의2제1항에 따른 원보증자(原保證者)가 보증(이하 “원보증”이라 한다)한 보증채무이행금액의 범위에서 이를 보전(補塡)하여 주는 것을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«회사채등 유동화» : LegalTerm .creditGuarantee :=
  ⟨"회사채등 유동화", "제2조제7호의2", "“회사채등 유동화”란 「자산유동화에 관한 법률」에 따른 자산유동화로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「자산유동화에 관한 법률」에 따른 유동화전문회사(이하 “유동화회사”라 한다)가 자산보유자(「자산유동화에 관한 법률」 제2조제2호의 자를 말한다. 이하 같다)로부터 양수한 회사채등을 유동화자산으로 하여 유동화증권을 발행하고, 해당 유동화자산의 관리ㆍ운용ㆍ처분에 의한 수익이나 차입금 등으로 유동화증권의 원리금 또는 배당금을 지급하는 일련의 행위\n나. 기금이 기업으로부터 취득하거나 금융회사등으로부터 인수한 회사채등을 유동화자산으로 하여 자신을 수탁자로 하는 신탁을 설정한 후 신탁받은 유동화자산을 기초로 유동화증권을 발행하고, 해당 유동화자산의 관리ㆍ운용ㆍ처분에 의한 수익이나 차입금 등으로 유동화증권의 수익금을 지급하는 일련의 행위(이하 “회사채등 유동화신탁”이라 한다)"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«유동화보증» : LegalTerm .creditGuarantee :=
  ⟨"유동화보증", "제2조제8호", "“유동화보증”이란 기금이 회사채등 유동화와 관련하여 유동화회사 및 회사채등 유동화신탁의 수탁자(이하 “유동화회사등”이라 한다)가 부담하는 채무를 제23조의3제1항에 따라 보증하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보증연계투자» : LegalTerm .creditGuarantee :=
  ⟨"보증연계투자", "제2조제9호", "“보증연계투자”란 기금이 제23조의4제1항에 따라 기업에 투자하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«회사채등» : LegalTerm .creditGuarantee :=
  ⟨"회사채등", "제2조제10호", "“회사채등”이란 기업이 발행한 회사채(전환사채, 신주인수권부사채를 포함한다), 기업에 대한 대출채권 또는 대통령령으로 정하는 재산권을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«유동화증권» : LegalTerm .creditGuarantee :=
  ⟨"유동화증권", "제2조제11호", "“유동화증권”이란 유동화회사가 제7호의2가목의 회사채등 유동화에 따라 발행하는 사채(이하 “유동화사채”라 한다)와 기금이 제7호의2나목의 회사채등 유동화에 따라 발행하는 수익증권(이하 “유동화수익증권”이라 한다)을 말한다."⟩

/-- 제3조제2항. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .creditGuarantee :=
  ⟨"중소기업", "제3조제2항", "제1항에서 “중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .creditGuarantee :=
  ⟨"운영위원회", "제10조제1항", .required, "기금에 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제3항. 통지일부터 60일 내 주된 채권채무관계가 성립하지 않은 경우 신용보증관계 불성립. -/
abbrev guaranteeFormation (notified principalWithinSixtyDays guaranteeFormed : Prop) : Prop :=
  notified ∧ ¬principalWithinSixtyDays → ¬guaranteeFormed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제14조. 임원 중 ‘7명 이내’. -/
abbrev bound14 (people : Nat) : Prop :=
  people ≤ 7

/-- 제18조. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의3제1항. 유동화보증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의4제1항. 보증연계투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의5제1항. 중소ㆍ중견기업팩토링 운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 구상권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 채권자의 통지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조의2제4항. 자료제공 및 협조의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CreditGuarantee
