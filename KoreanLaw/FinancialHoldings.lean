import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융지주회사법 -/

namespace KoreanLaw.FinancialHoldings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«금융지주회사» : LegalTerm .financialHoldings :=
  ⟨"금융지주회사", "제2조제1항제1호", "“금융지주회사”라 함은 주식(지분을 포함한다. 이하 같다)의 소유를 통하여 금융업을 영위하는 회사(이하 “금융기관”이라 한다) 또는 금융업의 영위와 밀접한 관련이 있는 회사를 대통령령이 정하는 기준에 의하여 지배(이하 “지배”라 한다)하는 것을 주된 사업으로 하는 회사로서 다음 각 목에 모두 해당하는 것을 말한다.\n가. 1 이상의 금융기관을 지배할 것\n나. 자산총액이 대통령령으로 정하는 기준 이상일 것\n다. 제3조에 따라 금융위원회의 인가를 받을 것"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«자회사» : LegalTerm .financialHoldings :=
  ⟨"자회사", "제2조제1항제2호", "“자회사”라 함은 금융지주회사에 의하여 지배받는 회사(외국 법인을 포함한다)를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«손자회사» : LegalTerm .financialHoldings :=
  ⟨"손자회사", "제2조제1항제3호", "“손자회사”라 함은 자회사에 의하여 지배받는 회사(외국 법인을 포함한다)를 말한다."⟩

/-- 제2조제1항제3호의2. 정의 선언. -/
def «정의».«증손회사» : LegalTerm .financialHoldings :=
  ⟨"증손회사", "제2조제1항제3호의2", "“증손회사”란 손자회사에 의하여 지배받는 회사(외국 법인을 포함한다)를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«완전지주회사» : LegalTerm .financialHoldings :=
  ⟨"완전지주회사", "제2조제1항제4호", "“완전지주회사” 및 “완전자회사”라 함은 각각 금융지주회사가 자회사의 발행주식총수를 소유하는 경우의 당해 금융지주회사 및 당해 자회사를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«완전자회사» : LegalTerm .financialHoldings :=
  ⟨"완전자회사", "제2조제1항제4호", "“완전지주회사” 및 “완전자회사”라 함은 각각 금융지주회사가 자회사의 발행주식총수를 소유하는 경우의 당해 금융지주회사 및 당해 자회사를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«은행지주회사» : LegalTerm .financialHoldings :=
  ⟨"은행지주회사", "제2조제1항제5호", "“은행지주회사”라 함은 다음 각 목의 어느 하나에 해당하는 회사를 포함하여 1 이상의 금융기관을 지배하는 금융지주회사를 말한다.\n가. 「은행법」에 따른 인가를 받아 설립된 은행\n나. 삭제\n다. 「은행법」 제2조제1항제1호의 은행업을 영위하는 금융기관으로서 대통령령이 정하는 금융기관\n라. 가목 및 다목의 금융기관을 지배하는 금융지주회사"⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«지방은행지주회사» : LegalTerm .financialHoldings :=
  ⟨"지방은행지주회사", "제2조제1항제6호", "“지방은행지주회사”라 함은 다음 각목의 은행 또는 은행지주회사를 지배하지 아니하는 은행지주회사를 말한다.\n가. 전국을 영업구역으로 하는 은행\n나. 가목의 은행을 지배하는 은행지주회사"⟩

/-- 제2조제1항제6호의2. 정의 선언. -/
def «정의».«비은행지주회사» : LegalTerm .financialHoldings :=
  ⟨"비은행지주회사", "제2조제1항제6호의2", "“비은행지주회사”란 제5호 각 목의 어느 하나에 해당하는 금융기관을 지배하지 아니하는 금융지주회사를 말한다."⟩

/-- 제2조제1항제6호의3. 정의 선언. -/
def «정의».«보험지주회사» : LegalTerm .financialHoldings :=
  ⟨"보험지주회사", "제2조제1항제6호의3", "“보험지주회사”란 「보험업법」 제2조제6호의 보험회사(이하 “보험회사”라 한다)를 포함하여 1 이상의 금융기관을 지배하는 비은행지주회사를 말한다."⟩

/-- 제2조제1항제6호의4. 정의 선언. -/
def «정의».«금융투자지주회사» : LegalTerm .financialHoldings :=
  ⟨"금융투자지주회사", "제2조제1항제6호의4", "“금융투자지주회사”란 「자본시장과 금융투자업에 관한 법률」 제8조제1항의 금융투자업자(이하 “금융투자업자”라 한다)인 1 이상의 금융기관을 지배하면서 다음 각 목의 어느 하나에 해당하는 금융기관을 지배하지 아니하는 비은행지주회사를 말한다.\n가. 보험회사\n나. 「상호저축은행법」 제6조에 따른 인가를 받아 설립된 상호저축은행\n다. 「자본시장과 금융투자업에 관한 법률」제3조제1항의 투자성이 없는 계약을 체결하면서, 이익을 얻거나 손실을 회피할 목적으로 금전, 그 밖의 재산적 가치가 있는 것을 지급하기로 약정함으로써 불특정다수로부터 자금을 취득하여 그 자금을 운용하는 것을 업으로 하는 자로서 대통령령으로 정하는 금융기관\n라. 가목부터 다목까지의 금융기관을 지배하는 금융지주회사"⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«동일인» : LegalTerm .financialHoldings :=
  ⟨"동일인", "제2조제1항제7호", "“동일인”이라 함은 본인 및 그와 대통령령이 정하는 특수관계에 있는 자(이하 “특수관계인”이라 한다)를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«비금융주력자» : LegalTerm .financialHoldings :=
  ⟨"비금융주력자", "제2조제1항제8호", "“비금융주력자”라 함은 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 동일인중 비금융회사(대통령령이 정하는 금융업이 아닌 업종을 영위하는 회사를 말한다. 이하 같다)인 자의 자본총액(재무상태표상 자산총액에서 부채총액을 차감한 금액을 말한다. 이하 같다)의 합계액이 당해 동일인중 회사인 자의 자본총액의 합계액의 100분의 25 이상인 경우의 당해 동일인\n나. 동일인중 비금융회사인 자의 자산총액의 합계액이 2조원 이상으로서 대통령령이 정하는 금액 이상인 경우의 당해 동일인\n다. 「자본시장과 금융투자업에 관한 법률」에 따른 투자회사(이하 “투자회사”라 한다)로서 가목 또는 나목의 자가 그 발행주식총수의 100분의 4를 초과하여 주식을 보유(동일인이 자기 또는 타인의 명의로 주식을 소유하거나 계약 등에 의하여 의결권을 가지는 것을 말한다. 이하 같다)하는 경우의 해당 투자회사\n라. 「자본시장과 금융투자업에 관한 법률」에 따른 기관전용 사모집합투자기구(이하 “기관전용 사모집합투자기구”라 한다)로서 다음 각각의 어느 하나에 해당하는 기관전용 사모집합투자기구\n(1) 가목부터 다목까지의 어느 하나에 해당하는 자가 기관전용 사모집합투자기구 출자총액의 100분의 10 이상의 지분을 보유하는 유한책임사원인 경우(이 경우 지분을 계산할 때 해당 사원 외의 유한책임사원으로서 해당 사원의 특수관계인인 자의 지분을 포함한다)\n(2) 가목부터 다목까지의 어느 하나에 해당하는 자가 기관전용 사모집합투자기구의 무한책임사원인 경우. 다만, 가목부터 다목까지의 어느 하나에 해당하지 아니하는 무한책임사원이 다른 기관전용 사모집합투자기구를 통하여 비금융회사의 주식 또는 지분에 투자함으로써 가목부터 다목까지의 어느 하나에 해당하게 된 경우로서 해당 기관전용 사모집합투자기구의 유한책임사원(해당 사원 외의 유한책임사원으로서 해당 사원의 특수관계인인 자를 포함한다)이 그 다른 기관전용 사모집합투자기구에 출자하지 아니한 경우는 제외한다.\n(3) 다른 상호출자제한기업집단(「독점규제 및 공정거래에 관한 법률」에 따른 상호출자제한기업집단을 말한다)에 속하는 각각의 계열회사(「독점규제 및 공정거래에 관한 법률」에 따른 계열회사를 말한다. 이하 같다)가 취득한 기관전용 사모집합투자기구의 지분의 합이 기관전용 사모집합투자기구 출자총액의 100분의 30 이상인 경우\n마. 라목에 해당하는 기관전용 사모집합투자기구[「자본시장과 금융투자업에 관한 법률」에 따른 투자목적회사(이하 “투자목적회사”라 한다)의 주식 또는 지분을 취득한 자 중 가목부터 다목까지의 어느 하나에 해당하는 자를 포함한다]가 투자목적회사의 주식 또는 지분의 100분의 4를 초과하여 취득ㆍ보유하거나 임원의 임면 등 주요 경영사항에 대하여 사실상의 영향력을 행사하는 경우의 해당 투자목적회사"⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .financialHoldings :=
  ⟨"대주주", "제2조제1항제9호", "“대주주”란 「금융회사의 지배구조에 관한 법률」 제2조제6호에 따른 주주를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«주요출자자» : LegalTerm .financialHoldings :=
  ⟨"주요출자자", "제2조제1항제10호", "“주요출자자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 은행지주회사의 주주 1인을 포함한 동일인이 은행지주회사의 의결권 있는 발행주식 총수의 100분의 10(지방은행지주회사의 경우에는 100분의 15)을 초과하여 주식을 보유하는 경우의 해당 주주 1인\n나. 은행지주회사의 주주 1인을 포함한 동일인이 은행지주회사(지방은행지주회사를 제외한다)의 의결권 있는 발행주식 총수(제8조의2제2항에 따라 의결권을 행사하지 못하는 주식을 제외한다)의 100분의 4를 초과하여 주식을 보유하는 경우로서 해당 동일인이 최대주주이거나 대통령령으로 정하는 바에 따라 임원의 임면 등의 방법으로 해당 은행지주회사 및 그 자회사ㆍ손자회사ㆍ증손회사(제19조의2에 따라 금융지주회사에 편입된 다른 회사를 포함하며, 이하 “은행지주회사등”이라 한다)의 주요 경영사항에 대하여 사실상의 영향력을 행사하고 있는 자인 경우의 해당 주주 1인"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조제2항. 금융지주회사등 동일인 신용공여 합계의 자기자본 순합계 대비 상한과 제1항 단서 예외. -/
abbrev exposure (exception : Prop) (creditWon netCapitalWon : Nat) : Prop :=
  ¬exception → 100 * creditWon ≤ 20 * netCapitalWon

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 인가의 기준 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조의2제1항. 자본금 및 정관 변경의 신고 중 ‘7일 이내’. -/
abbrev bound6s2p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조의2제2항. 자본금 및 정관 변경의 신고 중 ‘14일 이내’. -/
abbrev bound6s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조의4제1호. 금융지주회사의 계열회사 주식소유 제한 중 ‘2년 이내’. -/
abbrev bound6s4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조의4제2호. 금융지주회사의 계열회사 주식소유 제한 중 ‘1년 이내’. -/
abbrev bound6s4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조의4제3호. 금융지주회사의 계열회사 주식소유 제한 중 ‘1년 이내’. -/
abbrev bound6s4i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제1항제3호. 은행지주회사주식의 보유제한 등 중 ‘100분의 15 이내’. -/
abbrev ratio8p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제8조제2항제3호. 은행지주회사주식의 보유제한 등 중 ‘100분의 1 이상’. -/
abbrev ratio8p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제8조의2제3항. 비금융주력자의 주식보유제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의5제2항. 기관전용 사모집합투자기구등의 주식보유에 대한 승인 등 중 각 호의 결합(모두). -/
abbrev allItems8s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제8조의7. 기관전용 사모집합투자기구등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 외국은행등에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조제2항. 한도초과 주식의 의결권 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제3항. 금융채의 발행 중 ‘6개월 이내’. -/
abbrev bound15s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항제2호. 손자회사 및 증손회사 중 ‘2년 이내’. -/
abbrev bound19p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제2항제3호. 손자회사 및 증손회사 중 ‘1년 이내’. -/
abbrev bound19p2i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제3항제1호. 손자회사 및 증손회사 중 ‘2년 이내’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제3항제2호. 손자회사 및 증손회사 중 ‘1년 이내’. -/
abbrev bound19p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의2제2항. 금융투자업자인 손자회사ㆍ증손회사 등의 다른 회사 지배 중 각 호의 결합(모두). -/
abbrev allItems19s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제22조제2항. 비은행지주회사 전환계획 제출자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제22조제7항. 비은행지주회사 전환계획 제출자에 대한 특례 중 ‘6개월 이내’. -/
abbrev bound22p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제8항. 비은행지주회사 전환계획 제출자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제9항. 비은행지주회사 전환계획 제출자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제9항. 비은행지주회사 전환계획 제출자에 대한 특례 중 ‘6개월 이내’. -/
abbrev bound22p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항. 자회사의 다른 회사 지배 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 자회사의 다른 회사 지배 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 손자회사의 다른 회사 지배의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제3항. 손자회사ㆍ증손회사 등의 다른 회사 지배의 특례 중 각 호의 결합(모두). -/
abbrev allItems32p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조제6항. 대주주와의 거래 등의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제9항. 대주주와의 거래 등의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의2. 금융지주회사의 자회사등의 대주주 기준에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조의2제1항. 자회사주식의 소유의무 중 ‘2인 이상’. -/
abbrev bound43s2p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조의2제1항제1호. 자회사주식의 소유의무 중 ‘2년 이내’. -/
abbrev bound43s2p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조의2제1항제2호. 자회사주식의 소유의무 중 ‘1년 이내’. -/
abbrev bound43s2p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조의2제1항제3호. 자회사주식의 소유의무 중 ‘1년 이내’. -/
abbrev bound43s2p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조의2제1항제4호. 자회사주식의 소유의무 중 ‘1년 이내’. -/
abbrev bound43s2p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조의2제1항제5호. 자회사주식의 소유의무 중 ‘1년 이내’. -/
abbrev bound43s2p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조의2제1항제5호. 자회사주식의 소유의무 중 ‘1년 이내’. -/
abbrev bound43s2p1i5n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제1항. 다른 회사의 주식소유제한 중 ‘100분의5 이내’. -/
abbrev ratio44p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제45조제4항. 신용공여한도 중 ‘1년 이내’. -/
abbrev bound45p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조의4. 주요출자자의 부당한 영향력 행사 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s4 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4

/-- 제47조제3항. 자회사등 사이의 업무위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의2제2항. 고객정보의 제공 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의2제6항. 고객정보의 제공 및 관리 중 ‘1인 이상’. -/
abbrev bound48s2p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제51조의2제1항. 주요출자자등에 대한 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 이익준비금의 적립 중 ‘100분의 10 이상’. -/
abbrev ratio53 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제57조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제57조제3항. 행정처분 중 ‘3개월 이내’. -/
abbrev bound57p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조의3제2항. 기관전용 사모집합투자기구등에 대한 제재 등 중 ‘1개월 이내’. -/
abbrev bound57s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제57조의3제3항. 기관전용 사모집합투자기구등에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s3p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제57조의3제5항. 기관전용 사모집합투자기구등에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s3p5 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제58조제1항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조. 보고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item2 item2s2 item2s3 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제61조제2호의3. 보고사항 중 ‘100분의 1 이상’. -/
abbrev ratio61i2s3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제62조의2제1항. 주식교환 및 주식이전에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조의2제2항. 주식교환 및 주식이전에 관한 특례 중 ‘7일 이내’. -/
abbrev bound62s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제62조의2제2항. 주식교환 및 주식이전에 관한 특례 중 ‘5일 이상’. -/
abbrev bound62s2p2n2 (days : Nat) : Prop :=
  days ≥ 5

/-- 제62조의2제4항. 주식교환 및 주식이전에 관한 특례 중 ‘100분의 30 이상’. -/
abbrev ratio62s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제64조제2호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제3호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제7호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제8호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제9호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제10호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제11호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio64i11 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제64조제12호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio64i12 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제64조제14호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio64i14 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제67조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound67p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제67조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound67p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제68조제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제70조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제70조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제70조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제70조제2항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제70조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제70조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제70조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item1 item1s2 item2 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제70조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound70p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조제5항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound70p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제70조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare71 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제72조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item1s2 item2 item3 item4 item5 item5s2 item6 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제72조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제72조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item6 item7 : Prop) : Prop :=
  item6 ∨ item7

/-- 제72조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.FinancialHoldings
