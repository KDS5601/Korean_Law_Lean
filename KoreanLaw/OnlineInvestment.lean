import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 온라인투자연계금융업 및 이용자 보호에 관한 법률 -/

namespace KoreanLaw.OnlineInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«온라인투자연계금융» : LegalTerm .onlineInvestment :=
  ⟨"온라인투자연계금융", "제2조제1호", "\"온라인투자연계금융\"이란 온라인플랫폼을 통하여 특정 차입자에게 자금을 제공할 목적으로 투자(이하 \"연계투자\"라 한다)한 투자자의 자금을 투자자가 지정한 해당 차입자에게 대출(어음할인ㆍ양도담보, 그 밖에 이와 비슷한 방법을 통한 자금의 제공을 포함한다. 이하 \"연계대출\"이라 한다)하고 그 연계대출에 따른 원리금수취권을 투자자에게 제공하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«온라인투자연계금융업» : LegalTerm .onlineInvestment :=
  ⟨"온라인투자연계금융업", "제2조제2호", "\"온라인투자연계금융업\"이란 온라인투자연계금융을 업으로 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«온라인투자연계금융업자» : LegalTerm .onlineInvestment :=
  ⟨"온라인투자연계금융업자", "제2조제3호", "\"온라인투자연계금융업자\"란 제5조에 따라 온라인투자연계금융업의 등록을 한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원리금수취권» : LegalTerm .onlineInvestment :=
  ⟨"원리금수취권", "제2조제4호", "\"원리금수취권\"이란 온라인투자연계금융업자가 회수하는 연계대출 상환금을 해당 연계대출에 제공된 연계투자 금액에 비례하여 지급받기로 약정함으로써 투자자가 취득하는 권리를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«투자자» : LegalTerm .onlineInvestment :=
  ⟨"투자자", "제2조제5호", "\"투자자\"란 온라인투자연계금융업자를 통하여 연계투자를 하는 자(원리금수취권을 양수하는 자를 포함한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«차입자» : LegalTerm .onlineInvestment :=
  ⟨"차입자", "제2조제6호", "\"차입자\"란 온라인투자연계금융업자를 통하여 연계대출을 받는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .onlineInvestment :=
  ⟨"이용자", "제2조제7호", "\"이용자\"란 투자자와 차입자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«온라인플랫폼» : LegalTerm .onlineInvestment :=
  ⟨"온라인플랫폼", "제2조제8호", "\"온라인플랫폼\"이란 온라인투자연계금융업자가 연계대출계약 및 연계투자계약의 체결, 연계대출채권 및 원리금수취권의 관리, 각종 정보 공시 등 제5조에 따라 등록한 온라인투자연계금융업의 제반 업무에 이용하는 인터넷 홈페이지, 모바일 응용프로그램 및 이에 준하는 전자적 시스템을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«임원» : LegalTerm .onlineInvestment :=
  ⟨"임원", "제2조제9호", "\"임원\"이란 이사 및 감사를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .onlineInvestment :=
  ⟨"대주주", "제2조제10호", "\"대주주\"란 다음 각 목의 어느 하나에 해당하는 주주를 말한다.\n가. 최대주주: 온라인투자연계금융업자의 의결권 있는 발행주식(출자지분을 포함한다. 이하 같다) 총수를 기준으로 본인 및 그와 대통령령으로 정하는 특수한 관계에 있는 자(이하 \"특수관계인\"이라 한다)가 누구의 명의로 하든지 자기의 계산으로 소유하는 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 합하여 그 수가 가장 많은 경우의 그 본인\n나. 주요주주: 다음의 어느 하나에 해당하는 자\n1) 누구의 명의로 하든지 자기의 계산으로 온라인투자연계금융업자의 의결권 있는 발행주식 총수의 100분의 10 이상의 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 소유한 자\n2) 임원의 임면(任免) 등의 방법으로 온라인투자연계금융업자의 중요한 경영사항에 대하여 사실상의 영향력을 행사하는 주주로서 대통령령으로 정하는 자"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .onlineInvestment :=
  ⟨"자기자본", "제2조제11호", "\"자기자본\"이란 납입자본금ㆍ자본잉여금 및 이익잉여금 등의 합계액으로서 대통령령으로 정하는 금액을 말한다."⟩

/-- 제37조제1항. 설치 선언. -/
def «설치».«온라인투자연계금융협회» : Institution .onlineInvestment :=
  ⟨"온라인투자연계금융협회", "제37조제1항", .required, "온라인투자연계금융업의 업무질서를 유지하고, 온라인투자연계금융업의 건전한 발전과 이용자 보호를 위하여 온라인투자연계금융협회(이하 \"협회\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 등록 중 ‘2개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제5조제5항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 변경등록 중 ‘15일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제4항제1호. 온라인투자연계금융업 관련 준수사항 중 ‘100분의 80 이하’. -/
abbrev ratio12p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 80 * base

/-- 제12조제4항제2호. 온라인투자연계금융업 관련 준수사항 중 ‘100분의 100 이하’. -/
abbrev ratio12p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 100 * base

/-- 제14조제3항. 겸영업무ㆍ부수업무의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 내부통제기준 중 ‘1명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항. 광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제2항. 연계투자계약의 체결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 신용정보 및 개인정보의 보호 중 ‘1회 이상’. -/
abbrev bound30p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제30조제2항. 신용정보 및 개인정보의 보호 중 ‘3개월 이내’. -/
abbrev bound30p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 대출한도 및 투자한도 중 ‘100분의 10 이내’. -/
abbrev ratio32p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제35조제1항. 금융기관 등의 연계투자에 관한 특례 중 ‘100분의 40 이내’. -/
abbrev ratio35p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제45조. 금융위원회의 조치명령권 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조제1항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제49조제1항. 영업정지 및 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조제2항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제50조제2항. 온라인투자연계금융업자에 대한 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound51p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제55조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound55p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare56 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제57조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.OnlineInvestment
