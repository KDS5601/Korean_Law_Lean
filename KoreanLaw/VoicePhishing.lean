import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기통신금융사기 피해 방지 및 피해자산 환급에 관한 특별법 -/

namespace KoreanLaw.VoicePhishing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .voicePhishing :=
  ⟨"금융회사등", "제2조제1호", "\"금융회사등\"이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「은행법」에 따른 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자ㆍ투자중개업자ㆍ집합투자업자ㆍ신탁업자ㆍ증권금융회사ㆍ종합금융회사 및 명의개서대행회사\n바. 「상호저축은행법」에 따른 상호저축은행과 그 중앙회\n사. 「농업협동조합법」에 따른 농업협동조합과 그 중앙회 및 농협은행\n아. 「수산업협동조합법」에 따른 수산업협동조합과 그 중앙회 및 수협은행\n자. 「신용협동조합법」에 따른 신용협동조합과 그 중앙회\n차. 「새마을금고법」에 따른 금고와 그 중앙회\n카. 「보험업법」에 따른 보험회사\n타. 「우체국예금ㆍ보험에 관한 법률」에 따른 체신관서\n파. 그 밖에 금융업무를 행하는 기관으로서 대통령령으로 정하는 기관\n하. 「가상자산 이용자 보호 등에 관한 법률」 제2조제4호의 가상자산시장을 개설ㆍ운영하는 같은 조 제2호의 가상자산사업자(이하 \"가상자산거래소\"라 한다)\n거. 그 밖에 「가상자산 이용자 보호 등에 관한 법률」 제2조제2호의 가상자산사업자로서 대통령령으로 정하는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기통신금융사기» : LegalTerm .voicePhishing :=
  ⟨"전기통신금융사기", "제2조제2호", "\"전기통신금융사기\"란 「전기통신기본법」 제2조제1호에 따른 전기통신을 이용하여 타인을 기망(欺罔)ㆍ공갈(恐喝)함으로써 자금 또는 재산상의 이익을 취하거나 제3자에게 자금 또는 재산상의 이익을 취하게 하는 다음 각 목의 행위를 말한다. 다만, 재화의 공급 또는 용역의 제공 등을 가장한 행위는 제외하되, 대출의 제공ㆍ알선ㆍ중개를 가장한 행위는 포함한다.\n가. 자금을 송금ㆍ이체하도록 하거나 「가상자산 이용자 보호 등에 관한 법률」 제2조제1호에 따른 가상자산(이하 \"가상자산\"이라 한다)을 이전하도록 하는 행위\n나. 개인정보를 알아내어 자금을 송금ㆍ이체하거나 가상자산을 이전하는 행위\n다. 자금 또는 가상자산이 저장된 수단을 교부받거나 교부하도록 하는 행위\n라. 자금을 출금하거나 출금하도록 하는 행위"⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«전자금융거래등» : LegalTerm .voicePhishing :=
  ⟨"전자금융거래등", "제2조제2호의2", "\"전자금융거래등\"이란 금융회사등이 전자적 장치를 통하여 금융상품 및 서비스 또는 「가상자산 이용자 보호 등에 관한 법률」 제2조제2호 각 목의 행위를 통한 서비스를 제공하고, 이용자가 금융회사등의 종사자와 직접 대면하거나 의사소통을 하지 아니하고 자동화된 방식으로 이를 이용하는 거래를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .voicePhishing :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 전기통신금융사기로 인하여 재산상의 피해를 입은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사기이용계좌등» : LegalTerm .voicePhishing :=
  ⟨"사기이용계좌등", "제2조제4호", "\"사기이용계좌등\"이란 전기통신금융사기에 이용된 다음 각 목의 어느 하나에 해당하는 계좌 또는 계정(가상자산거래소가 가상자산의 거래ㆍ보관 등의 서비스 제공을 위하여 「가상자산 이용자 보호 등에 관한 법률」 제2조제3호의 이용자에게 부여한 고유식별번호를 말한다. 이하 같다)을 말한다.\n가. 피해자의 자금이 송금ㆍ이체된 계좌\n나. 피해자가 교부하였거나 피해자의 계좌에서 출금된 자금이 입금된 계좌\n다. 피해자의 가상자산이 이전된 계정\n라. 가목부터 다목까지의 계좌 또는 계정으로부터 자금 또는 가상자산의 이전에 이용된 계좌 또는 계정"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«피해자산» : LegalTerm .voicePhishing :=
  ⟨"피해자산", "제2조제5호", "\"피해자산\"이란 전기통신금융사기로 인하여 피해자의 계좌 또는 계정(이하 \"계좌등\"이라 한다)에서 사기이용계좌등으로 송금ㆍ이체ㆍ이전된 금전 또는 가상자산, 피해자가 교부한 금전, 피해자가 가상자산이 저장된 수단을 교부한 경우에는 그 가상자산 또는 피해자의 계좌에서 출금된 금전을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«피해환급자산» : LegalTerm .voicePhishing :=
  ⟨"피해환급자산", "제2조제6호", "\"피해환급자산\"이란 피해자산을 환급하기 위하여 제9조에 따라 소멸된 채권을 기초로 하여 제10조에 따라 산정되어 금융회사등이 피해자에게 지급하는 금전 또는 가상자산을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .voicePhishing :=
  ⟨"이용자", "제2조제7호", "\"이용자\"란 금융회사등과 체결한 계약에 따라 전자금융거래등을 이용하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«사기관련의심계좌등» : LegalTerm .voicePhishing :=
  ⟨"사기관련의심계좌등", "제2조제8호", "\"사기관련의심계좌등\"이란 전기통신금융사기에 관련된 것으로 의심되는 계좌등으로서 다음 각 목의 어느 하나에 해당하는 계좌등을 말한다.\n가. 피해자산의 입금ㆍ이체ㆍ송금ㆍ출금 또는 이전에 이용되는 것으로 의심되는 계좌등\n나. 계좌등 명의인에게 피해가 발생할 것으로 의심되는 계좌등"⟩

/-- 제2조의7제1항. 설치 선언. -/
def «설치».«전기통신금융사기 통합신고대응센터» : Institution .voicePhishing :=
  ⟨"전기통신금융사기 통합신고대응센터", "제2조의7제1항", .required, "전기통신금융사기에 대한 신고 및 제보 접수 등의 업무를 효율적으로 수행하기 위하여 경찰청에 전기통신금융사기 통합신고대응센터(이하 \"센터\"라 한다)를 설치한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의4제1항. 금융회사등의 피해 방지 책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조의5제1항. 이용자계좌등에 대한 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조의6제1항. 금융거래의 목적 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의2제1항. 지급정지 이후 압류 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제1항제6호. 채권소멸절차의 개시 공고 중 ‘30일 이내’. -/
abbrev bound5p1i6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조제1항제6호. 채권소멸절차의 개시 공고 중 ‘3만원 이하’(원 단위). -/
abbrev amount5p1i6 (won : Nat) : Prop :=
  won ≤ 30000

/-- 제6조제1항. 채권소멸절차 개시 이후의 피해구제 중 ‘2개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제2항. 채권소멸절차 개시 이후의 피해구제 중 ‘2개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제3항. 채권소멸절차 개시 이후의 피해구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 지급정지 등에 대한 이의제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 지급정지 등의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제2항. 지급정지 등의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제10조제1항. 피해환급자산의 결정ㆍ지급 중 ‘14일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조. 피해환급자산을 지급받을 수 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 소멸채권 환급 청구 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제13조의4제2항. 전기통신금융사기 정보의 공유 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound15s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조의2제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound15s2p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 벌칙 중 ‘3년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조의2. 형벌의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.VoicePhishing
