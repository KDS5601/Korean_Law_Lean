import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 은행법 -/

namespace KoreanLaw.Banking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«은행업» : LegalTerm .banking :=
  ⟨"은행업", "제2조제1항제1호", "\"은행업\"이란 예금을 받거나 유가증권 또는 그 밖의 채무증서를 발행하여 불특정 다수인으로부터 채무를 부담함으로써 조달한 자금을 대출하는 것을 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«은행» : LegalTerm .banking :=
  ⟨"은행", "제2조제1항제2호", "\"은행\"이란 은행업을 규칙적ㆍ조직적으로 경영하는 한국은행 외의 모든 법인을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«상업금융업무» : LegalTerm .banking :=
  ⟨"상업금융업무", "제2조제1항제3호", "\"상업금융업무\"란 대부분 요구불예금을 받아 조달한 자금을 1년 이내의 기한으로 대출하거나 금융위원회가 예금 총액을 고려하여 정하는 최고 대출한도를 초과하지 아니하는 범위에서 1년 이상 3년 이내의 기한으로 대출하는 업무를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«장기금융업무» : LegalTerm .banking :=
  ⟨"장기금융업무", "제2조제1항제4호", "\"장기금융업무\"란 자본금ㆍ적립금 및 그 밖의 잉여금, 1년 이상의 기한부 예금 또는 사채(社債)나 그 밖의 채권을 발행하여 조달한 자금을 1년을 초과하는 기한으로 대출하는 업무를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .banking :=
  ⟨"자기자본", "제2조제1항제5호", "\"자기자본\"이란 국제결제은행의 기준에 따른 기본자본과 보완자본의 합계액을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«지급보증» : LegalTerm .banking :=
  ⟨"지급보증", "제2조제1항제6호", "\"지급보증\"이란 은행이 타인의 채무를 보증하거나 인수하는 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .banking :=
  ⟨"신용공여", "제2조제1항제7호", "\"신용공여\"란 대출, 지급보증 및 유가증권의 매입(자금지원적 성격인 것만 해당한다), 그 밖에 금융거래상의 신용위험이 따르는 은행의 직접적ㆍ간접적 거래를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«동일인» : LegalTerm .banking :=
  ⟨"동일인", "제2조제1항제8호", "\"동일인\"이란 본인 및 그와 대통령령으로 정하는 특수관계에 있는 자(이하 \"특수관계인\"이라 한다)를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«비금융주력자» : LegalTerm .banking :=
  ⟨"비금융주력자", "제2조제1항제9호", "\"비금융주력자\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 동일인 중 비금융회사(대통령령으로 정하는 금융업이 아닌 업종을 운영하는 회사를 말한다. 이하 같다)인 자의 자본총액(재무상태표상 자산총액에서 부채총액을 뺀 금액을 말한다. 이하 같다)의 합계액이 동일인 중 회사인 자의 자본총액의 합계액의 100분의 25 이상인 경우의 그 동일인\n나. 동일인 중 비금융회사인 자의 자산총액의 합계액이 2조원 이상으로서 대통령령으로 정하는 금액 이상인 경우의 그 동일인\n다. 「자본시장과 금융투자업에 관한 법률」에 따른 투자회사(이하 \"투자회사\"라 한다)로서 가목 또는 나목의 자가 그 발행주식 총수의 100분의 4를 초과하여 주식을 보유(동일인이 자기 또는 타인의 명의로 주식을 소유하거나 계약 등에 의하여 의결권을 가지는 것을 말한다. 이하 같다)하는 경우의 그 투자회사\n라. 「자본시장과 금융투자업에 관한 법률」에 따른 기관전용 사모집합투자기구(이하 \"기관전용 사모집합투자기구\"라 한다)로서 다음 각각의 어느 하나에 해당하는 기관전용 사모집합투자기구\n1) 가목부터 다목까지의 어느 하나에 해당하는 자가 기관전용 사모집합투자기구 출자총액의 100분의 10 이상 지분을 보유하는 유한책임사원인 경우(이 경우 지분계산에 있어서 해당 사원과 다른 유한책임사원으로서 해당 사원의 특수관계인의 지분을 포함한다)\n2) 가목부터 다목까지의 어느 하나에 해당하는 자가 기관전용 사모집합투자기구의 무한책임사원인 경우[다만, 가목부터 다목까지의 어느 하나에 해당하지 아니하는 무한책임사원이 다른 기관전용 사모집합투자기구를 통하여 비금융회사의 주식 또는 지분에 투자함으로써 가목부터 다목까지의 어느 하나에 해당하게 된 경우로서 해당 기관전용 사모집합투자기구의 유한책임사원(해당 사원과 다른 유한책임사원으로서 해당 사원의 특수관계인을 포함한다)이 그 다른 기관전용 사모집합투자기구에 출자하지 아니한 경우에는 이를 제외한다]\n3) 다른 상호출자제한기업집단(「독점규제 및 공정거래에 관한 법률」에 따른 상호출자제한기업집단을 말한다. 이하 같다)에 속하는 각각의 계열회사(「독점규제 및 공정거래에 관한 법률」에 따른 계열회사를 말한다. 이하 같다)가 취득한 기관전용 사모집합투자기구의 지분의 합이 기관전용 사모집합투자기구 출자총액의 100분의 30 이상인 경우\n마. 라목에 해당하는 기관전용 사모집합투자기구(「자본시장과 금융투자업에 관한 법률」에 따른 투자목적회사의 주식 또는 지분을 취득한 자 중 이 호 가목부터 다목까지의 어느 하나에 해당하는 자를 포함한다)가 투자목적회사의 주식 또는 지분의 100분의 4를 초과하여 취득ㆍ보유하거나 임원의 임면 등 주요 경영사항에 대하여 사실상의 영향력을 행사하는 경우의 해당 투자목적회사"⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .banking :=
  ⟨"대주주", "제2조제1항제10호", "\"대주주(大株主)\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 은행의 주주 1인을 포함한 동일인이 은행의 의결권 있는 발행주식 총수의 100분의 10[전국을 영업구역으로 하지 아니하는 은행(이하 \"지방은행\"이라 한다)의 경우에는 100분의 15]을 초과하여 주식을 보유하는 경우의 그 주주 1인\n나. 은행의 주주 1인을 포함한 동일인이 은행(지방은행은 제외한다)의 의결권 있는 발행주식 총수(제16조의2제2항에 따라 의결권을 행사할 수 없는 주식은 제외한다)의 100분의 4를 초과하여 주식을 보유하는 경우로서 그 동일인이 최대주주이거나 대통령령으로 정하는 바에 따라 임원을 임면(任免)하는 등의 방법으로 그 은행의 주요 경영사항에 대하여 사실상 영향력을 행사하고 있는 자인 경우의 그 주주 1인"⟩

/-- 제37조제5항. 정의 선언. -/
def «정의».«모은행» : LegalTerm .banking :=
  ⟨"모은행", "제37조제5항", "제6항부터 제8항까지의 규정에서 \"모은행(母銀行)\" 및 \"자은행\"이란 은행이 다른 은행의 의결권 있는 발행주식 총수의 100분의 15를 초과하여 주식을 소유하는 경우의 그 은행과 그 다른 은행을 말한다. 이 경우 모은행과 자은행이 합하여 자은행이 아닌 다른 은행의 의결권 있는 발행주식 총수의 100분의 15를 초과하여 주식을 소유하는 경우 그 다른 은행은 그 모은행의 자은행으로 본다."⟩

/-- 제37조제5항. 정의 선언. -/
def «정의».«자은행» : LegalTerm .banking :=
  ⟨"자은행", "제37조제5항", "제6항부터 제8항까지의 규정에서 \"모은행(母銀行)\" 및 \"자은행\"이란 은행이 다른 은행의 의결권 있는 발행주식 총수의 100분의 15를 초과하여 주식을 소유하는 경우의 그 은행과 그 다른 은행을 말한다. 이 경우 모은행과 자은행이 합하여 자은행이 아닌 다른 은행의 의결권 있는 발행주식 총수의 100분의 15를 초과하여 주식을 소유하는 경우 그 다른 은행은 그 모은행의 자은행으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 은행업 경영에 필요한 법인 요건. -/
abbrev corporateForm (operatesBank isCorporation : Prop) : Prop :=
  operatesBank → isCorporation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제3호. ‘상업금융업무’의 정의 중 ‘1년 이내’. -/
abbrev bound2p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제2조제1항제3호. ‘상업금융업무’의 정의 중 ‘1년 이상 3년 이내’. -/
abbrev bound2p1i3n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제2조제1항제4호. ‘장기금융업무’의 정의 중 ‘1년 이상’. -/
abbrev bound2p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제2항. 은행업의 인가 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제2항제1호. 은행업의 인가 중 ‘250억원 이상’(원 단위). -/
abbrev amount8p2i1 (won : Nat) : Prop :=
  won ≥ 25000000000

/-- 제8조제5항. 은행업의 인가 중 ‘2개월 이내’. -/
abbrev bound8p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제10조제2항. 자본금 감소의 승인 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조제3항. 자본금 감소의 승인 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항제2호. 동일인의 주식보유한도 등 중 ‘100분의 15 이내’. -/
abbrev ratio15p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제15조제2항. 동일인의 주식보유한도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항제3호. 동일인의 주식보유한도 등 중 ‘100분의 1 이상’. -/
abbrev ratio15p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제15조제7항. 동일인의 주식보유한도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의3제2항. 기관전용 사모집합투자기구등의 주식보유에 대한 승인 등 중 각 호의 결합(모두). -/
abbrev allItems15s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조의5. 기관전용 사모집합투자기구등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 한도초과주식의 의결권 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 한도초과주식의 의결권 제한 등 중 ‘6개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의2제3항. 비금융주력자의 주식보유제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제5항. 비금융주력자의 주식보유제한 등 중 ‘1년 이내’. -/
abbrev bound16s2p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조의3제3항. 전환계획에 대한 평가 및 점검 등 중 ‘6개월 이내’. -/
abbrev bound16s3p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의3제4항. 전환계획에 대한 평가 및 점검 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제5항. 전환계획에 대한 평가 및 점검 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제5항. 전환계획에 대한 평가 및 점검 등 중 ‘6개월 이내’. -/
abbrev bound16s3p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의4제3항. 한도초과보유주주등에 대한 적격성심사 등 중 ‘6개월 이내’. -/
abbrev bound16s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의4제5항. 한도초과보유주주등에 대한 적격성심사 등 중 ‘6개월 이내’. -/
abbrev bound16s4p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의5제1항. 외국은행등에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems16s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제27조의2제4항. 부수업무의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의3제1항. 대출금리의 산정 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의3제2항. 대출금리의 산정 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의3제2항. 대출금리의 산정 중 ‘100분의 50 이하’. -/
abbrev ratio30s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제30조의3제3항. 대출금리의 산정 중 ‘2회 이상’. -/
abbrev bound30s3p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제33조제3항. 금융채의 발행 중 ‘6개월 이내’. -/
abbrev bound33p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조의3제4항. 은행지주회사주식 전환형 조건부자본증권의 발행절차 등 중 ‘20일 이내’. -/
abbrev bound33s3p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제33조의4제3항. 소규모 은행지주회사주식 전환형 조건부자본증권의 발행절차 등에 관한 특례 중 ‘100분의 20 이상’. -/
abbrev ratio33s4p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제34조의2제1항. 불건전 영업행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 동일차주 등에 대한 신용공여의 한도 중 ‘1년 이내’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조의4. 대주주의 부당한 영향력 행사의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4

/-- 제37조제3항. 다른 회사 등에 대한 출자제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 금지업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조. 이익준비금의 적립 중 ‘100분의 10 이상’. -/
abbrev ratio40 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제41조제1항. 재무제표의 공고 등 중 ‘3개월 이내’. -/
abbrev bound41p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제41조제1항. 재무제표의 공고 등 중 ‘3개월 이내’. -/
abbrev bound41p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조. 정관변경 등의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제48조의2제1항. 대주주등에 대한 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 약관의 변경 등 중 ‘10일 이내’. -/
abbrev bound52p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제53조제1항. 은행에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제2항. 은행에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조제2항. 은행에 대한 제재 중 ‘6개월 이내’. -/
abbrev bound53p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제53조의2제2항. 기관전용 사모집합투자기구등에 대한 제재 등 중 ‘1개월 이내’. -/
abbrev bound53s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조의2제3항. 기관전용 사모집합투자기구등에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조의2제4항. 기관전용 사모집합투자기구등에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의2제5항. 기관전용 사모집합투자기구등에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p5 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제55조제1항. 합병ㆍ해산ㆍ폐업의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 인가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제2항. 인가취소 등 중 ‘7일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제62조제3항. 외국은행의 국내 자산 중 ‘30일 이내’. -/
abbrev bound62p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제64조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조의3제1호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제4호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제5호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio65s3i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제65조의3제6호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio65s3i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제65조의3제7호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제8호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제9호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제10호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제11호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio65s3i11 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제65조의3제12호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio65s3i12 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제65조의3제13호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio65s3i13 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제65조의3제14호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio65s3i14 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제65조의6제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound65s6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제65조의6제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound65s6p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제65조의7제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조의11. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s11 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제66조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제66조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제2항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조. 벌칙 중 ‘3년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제68조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제68조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound68p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제68조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item7s2 item7s3 item7s4 item7s5 item8 item9 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item7s5 ∨ item8 ∨ item9 ∨ item11

/-- 제69조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제69조제3항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount69p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제69조제4항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount69p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제69조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p5 (item5 item7 item8 : Prop) : Prop :=
  item5 ∨ item7 ∨ item8

/-- 제69조제5항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount69p5 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.Banking
