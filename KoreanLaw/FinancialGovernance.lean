import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융회사의 지배구조에 관한 법률 -/

namespace KoreanLaw.FinancialGovernance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .financialGovernance :=
  ⟨"금융회사", "제2조제1호", "“금융회사”란 다음 각 목의 어느 하나에 해당하는 회사를 말한다.\n가. 「은행법」에 따른 인가를 받아 설립된 은행\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자업자 및 종합금융회사\n다. 「보험업법」에 따른 보험회사\n라. 「상호저축은행법」에 따른 상호저축은행\n마. 「여신전문금융업법」에 따른 여신전문금융회사\n바. 「금융지주회사법」에 따른 금융지주회사\n사. 그 밖의 법률에 따라 금융업무를 하는 회사로서 대통령령으로 정하는 회사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임원» : LegalTerm .financialGovernance :=
  ⟨"임원", "제2조제2호", "“임원”이란 이사, 감사, 집행임원(「상법」에 따른 집행임원을 둔 경우로 한정한다) 및 업무집행책임자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이사» : LegalTerm .financialGovernance :=
  ⟨"이사", "제2조제3호", "“이사”란 사내이사, 사외이사 및 그 밖에 상시적인 업무에 종사하지 아니하는 이사(이하 “비상임이사”라 한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사외이사» : LegalTerm .financialGovernance :=
  ⟨"사외이사", "제2조제4호", "“사외이사”란 상시적인 업무에 종사하지 아니하는 이사로서 제17조에 따라 선임되는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«업무집행책임자» : LegalTerm .financialGovernance :=
  ⟨"업무집행책임자", "제2조제5호", "“업무집행책임자”란 이사가 아니면서 명예회장ㆍ회장ㆍ부회장ㆍ사장ㆍ부사장ㆍ행장ㆍ부행장ㆍ부행장보ㆍ전무ㆍ상무ㆍ이사 등 업무를 집행할 권한이 있는 것으로 인정될 만한 명칭을 사용하여 금융회사의 업무를 집행하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .financialGovernance :=
  ⟨"대주주", "제2조제6호", "“대주주”란 다음 각 목의 어느 하나에 해당하는 주주를 말한다.\n가. 금융회사의 의결권 있는 발행주식(출자지분을 포함한다. 이하 같다) 총수를 기준으로 본인 및 그와 대통령령으로 정하는 특수한 관계가 있는 자(이하 “특수관계인”이라 한다)가 누구의 명의로 하든지 자기의 계산으로 소유하는 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 합하여 그 수가 가장 많은 경우의 그 본인(이하 “최대주주”라 한다)\n나. 다음 각 1) 및 2)의 어느 하나에 해당하는 자(이하 “주요주주”라 한다)\n1) 누구의 명의로 하든지 자기의 계산으로 금융회사의 의결권 있는 발행주식 총수의 100분의 10 이상의 주식(그 주식과 관련된 증권예탁증권을 포함한다)을 소유한 자\n2) 임원(업무집행책임자는 제외한다)의 임면(任免) 등의 방법으로 금융회사의 중요한 경영사항에 대하여 사실상의 영향력을 행사하는 주주로서 대통령령으로 정하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«금융관계법령» : LegalTerm .financialGovernance :=
  ⟨"금융관계법령", "제2조제7호", "“금융관계법령”이란 대통령령으로 정하는 금융 관계 법령 및 이에 상당하는 외국의 금융 관계 법령을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제37조제2항. 금융위원회 이의신청 결정기한과 부득이한 연장. -/
abbrev objectionDecision (cannotDecideInTime : Prop) (extension elapsed : Nat) : Prop :=
  extension ≤ 30 ∧ (0 < extension → cannotDecideInTime) ∧ elapsed ≤ 60 + extension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제1항. 임원의 자격요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제1항. 사외이사의 자격요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제1항제3호. 사외이사의 자격요건 중 ‘3년 이내’. -/
abbrev bound6p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제1항제6호. 사외이사의 자격요건 중 ‘2년 이내’. -/
abbrev bound6p1i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제1항제7호. 사외이사의 자격요건 중 ‘6년 이상’. -/
abbrev bound6p1i7 (years : Nat) : Prop :=
  years ≥ 6

/-- 제6조제1항제7호. 사외이사의 자격요건 중 ‘9년 이상’. -/
abbrev bound6p1i7n2 (years : Nat) : Prop :=
  years ≥ 9

/-- 제7조제1항. 임원의 자격요건 적합 여부 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 겸직제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 이사회의 구성 중 ‘3명 이상’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제12조제2항. 이사회의 구성 중 ‘4분의 1 이상’. -/
abbrev ratio12p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제13조제1항. 이사회 의장의 선임 등 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항제2호. 이사회의 운영 등 중 ‘매년’의 주기. -/
abbrev annual14p3i2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 임원후보추천위원회 중 ‘3명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조제1항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘3명 이상’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조제1항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘1명 이상’. -/
abbrev bound19p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제2항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘3분의 2 이상’. -/
abbrev ratio19p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제19조제4항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘3분의 2 이상’. -/
abbrev ratio19p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제19조제5항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘1명 이상’. -/
abbrev bound19p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제8항. 감사위원회의 구성 및 감사위원의 선임 등 중 ‘1명 이상’. -/
abbrev bound19p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조제4항. 보수위원회 및 보수체계 등 중 ‘3개월 이내’. -/
abbrev bound22p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제5항. 보수위원회 및 보수체계 등 중 각 호의 결합(모두). -/
abbrev allItems22p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조제1항. 준법감시인의 임면 등 중 ‘1명 이상’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제25조제3항. 준법감시인의 임면 등 중 ‘3분의 2 이상’. -/
abbrev ratio25p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조제4항. 준법감시인의 임면 등 중 ‘2년 이상’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제26조제1항. 준법감시인의 자격요건 중 각 호의 결합(모두). -/
abbrev allItems26p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제28조제1항. 위험관리책임자의 임면 등 중 ‘1명 이상’. -/
abbrev bound28p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제28조제3항. 위험관리책임자의 임면 등 중 각 호의 결합(모두). -/
abbrev allItems28p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제30조의3제5항. 책무구조도 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제2항. 대주주 변경승인 등 중 ‘3개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제3항. 대주주 변경승인 등 중 ‘6개월 이내’. -/
abbrev bound31p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제5항. 대주주 변경승인 등 중 ‘2주 이내’. -/
abbrev bound31p5 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제32조제4항. 최대주주의 자격 심사 등 중 ‘6개월 이내’. -/
abbrev bound32p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제5항. 최대주주의 자격 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제5항. 최대주주의 자격 심사 등 중 ‘5년 이내’. -/
abbrev bound32p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제5항. 최대주주의 자격 심사 등 중 ‘100분의 10 이상’. -/
abbrev ratio32p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제32조제5항제1호. 최대주주의 자격 심사 등 중 ‘1년 이상’. -/
abbrev bound32p5i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제34조제1항. 금융회사에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 임직원에 대한 제재조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제2항. 임직원에 대한 제재조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제2항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item1s2 item1s3 item2 item2s2 item2s3 item2s4 item2s5 item3 item4 item5 item5s2 item6 item7 item8 item8s2 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10

/-- 제43조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제43조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.FinancialGovernance
