import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상호저축은행법 -/

namespace KoreanLaw.SavingsBanks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .savingsBanks :=
  ⟨"중소기업", "제2조제1호", "\"중소기업\"이란 「중소기업기본법」 제2조제1항에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신용계업무» : LegalTerm .savingsBanks :=
  ⟨"신용계업무", "제2조제2호", "\"신용계업무(信用契業務)\"란 일정한 계좌 수와 기간 및 금액을 정하고 정기적으로 계금(契金)을 납입하게 하여 계좌마다 추첨ㆍ입찰 등의 방법으로 계원(契員)에게 금전을 지급할 것을 약정하여 행하는 계금의 수입과 급부금의 지급 업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신용부금업무» : LegalTerm .savingsBanks :=
  ⟨"신용부금업무", "제2조제3호", "\"신용부금업무\"란 일정한 기간을 정하고 부금(賦金)을 납입하게 하여 그 기간 중에 또는 만료 시에 부금자에게 일정한 금전을 지급할 것을 약정하여 행하는 부금의 수입과 급부금의 지급 업무를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .savingsBanks :=
  ⟨"자기자본", "제2조제4호", "\"자기자본\"이란 국제결제은행의 기준에 따른 기본자본과 보완자본의 합계액으로서 대통령령으로 정하는 기준에 따라 금융위원회가 정하는 금액을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .savingsBanks :=
  ⟨"예금등", "제2조제5호", "\"예금등\"이란 계금, 부금, 예금, 적금, 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .savingsBanks :=
  ⟨"신용공여", "제2조제6호", "\"신용공여\"란 급부, 대출, 지급보증, 자금지원적 성격의 유가증권의 매입, 그 밖에 금융거래상의 신용위험이 따르는 상호저축은행의 직접적ㆍ간접적 거래로서 대통령령으로 정하는 것을 말한다. 이 경우 누구의 명의로 하든지 본인의 계산으로 하는 신용공여는 그 본인의 신용공여로 본다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«거액신용공여» : LegalTerm .savingsBanks :=
  ⟨"거액신용공여", "제2조제7호", "\"거액신용공여\"란 개별차주에 대한 신용공여로서 상호저축은행 자기자본의 100분의 10을 초과하는 신용공여를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«불법ㆍ부실신용공여» : LegalTerm .savingsBanks :=
  ⟨"불법ㆍ부실신용공여", "제2조제8호", "\"불법ㆍ부실신용공여\"란 다음 각 목의 어느 하나에 해당하는 신용공여 또는 가지급(假支給)한 금액(이하 \"가지급금\"이라 한다)을 말한다.\n가. 개별차주에 대한 신용공여로서 제12조제1항에 따른 한도를 초과하는 금액(이하 \"개별차주한도초과신용공여\"라 한다)\n나. 개별차주 및 그와 대통령령으로 정하는 신용위험을 공유하는 자(이하 \"동일차주\"라 한다)에 대한 신용공여로서 제12조제3항에 따른 한도를 초과하는 금액(이하 \"동일차주한도초과신용공여\"라 한다)\n다. 거액신용공여의 합계로서 제12조제2항에 따른 한도를 초과하는 금액(이하 \"불법거액신용공여\"라 한다)\n라. 제37조를 위반하여 한 신용공여와 가지급금(이하 \"대주주신용공여\"라 한다)\n마. 금융위원회가 정하는 기준에 따라 회수가 어렵거나 손실로 추정되는 신용공여와 가지급금(이하 \"부실신용공여\"라 한다)"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«경영지도» : LegalTerm .savingsBanks :=
  ⟨"경영지도", "제2조제9호", "\"경영지도\"란 상호저축은행의 경영에 관한 다음 각 목의 사항에 대하여 지도하는 것을 말한다.\n가. 불법ㆍ부실신용공여의 회수 및 채권의 확보\n나. 자금의 수급(需給) 및 여신(與信)ㆍ수신(受信)에 관한 업무\n다. 그 밖에 상호저축은행의 경영에 관하여 대통령령으로 정하는 사항"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«경영관리» : LegalTerm .savingsBanks :=
  ⟨"경영관리", "제2조제10호", "\"경영관리\"란 제24조의3제1항에 따른 관리인(이하 \"관리인\"이라 한다)이 부실 상호저축은행의 경영정상화를 위하여 해당 상호저축은행의 경영을 맡아 업무를 집행하거나 재산을 관리ㆍ처분하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .savingsBanks :=
  ⟨"대주주", "제2조제11호", "\"대주주\"란 다음 각 목의 어느 하나에 해당하는 주주를 말한다.\n가. 최대주주: 상호저축은행의 의결권 있는 발행주식 총수를 기준으로 본인 및 그와 대통령령으로 정하는 특수한 관계에 있는 자(이하 \"특수관계인\"이라 한다)가 누구의 명의로 하든지 자기의 계산으로 소유하는 주식을 합하여 그 수가 가장 많은 경우의 그 본인\n나. 주요주주: 누구의 명의로 하든지 자기의 계산으로 상호저축은행의 의결권 있는 발행주식 총수의 100분의 10 이상의 주식을 소유하는 자 또는 임원의 임면 등의 방법으로 상호저축은행의 주요 경영사항에 대하여 사실상의 영향력을 행사하는 주주로서 대통령령으로 정하는 자"⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«상호저축은행중앙회» : Institution .savingsBanks :=
  ⟨"상호저축은행중앙회", "제25조제1항", .required, "상호저축은행을 건전하게 발전시키고 상호저축은행 간의 업무협조와 신용질서의 확립 및 거래자의 보호를 위하여 상호저축은행중앙회(이하 \"중앙회\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 예비인가 신청 후 심사와 통지. 금융위원회가 정한 연장기간을 반영한다. -/
abbrev preliminary (months extra : Nat) (authorized reviewed notified : Prop) : Prop :=
  reviewed ∧ notified ∧ months ≤ 2 + extra ∧ (0 < extra → authorized)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 상호저축은행의 영업구역 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제2항. 상호저축은행의 자본금 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제3항. 영업의 인가 중 ‘2개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제7항. 영업의 인가 중 ‘2개월 이내’. -/
abbrev bound6p7 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조의2제1항. 인가의 요건 중 각 호의 결합(모두). -/
abbrev allItems6s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제1항. 해산ㆍ합병 등의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제1항. 신고 사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의2제4항. 신고 사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p4 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제10조의2제4항제3호. 신고 사항 등 중 ‘100분의 1 이상’. -/
abbrev ratio10s2p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제10조의6제2항. 대주주의 자격심사 등 중 ‘3개월 이내’. -/
abbrev bound10s6p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조의6제4항. 대주주의 자격심사 등 중 ‘6개월 이내’. -/
abbrev bound10s6p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의6제6항. 대주주의 자격심사 등 중 ‘6개월 이내’. -/
abbrev bound10s6p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의6제7항. 대주주의 자격심사 등 중 ‘100분의 10 이상’. -/
abbrev ratio10s6p7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제10조의6제8항. 대주주의 자격심사 등 중 ‘6개월 이내’. -/
abbrev bound10s6p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의6제8항. 대주주의 자격심사 등 중 ‘100분의 10 이상’. -/
abbrev ratio10s6p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제12조제1항. 개별차주 등에 대한 신용공여의 한도 중 ‘100분의 20 이내’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제12조제1항. 개별차주 등에 대한 신용공여의 한도 중 ‘100분의 20 이내’. -/
abbrev ratio12p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제12조제3항. 개별차주 등에 대한 신용공여의 한도 중 ‘100분의 25 이내’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제12조제3항. 개별차주 등에 대한 신용공여의 한도 중 ‘100분의 25 이내’. -/
abbrev ratio12p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제12조제4항. 개별차주 등에 대한 신용공여의 한도 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제5항. 개별차주 등에 대한 신용공여의 한도 중 ‘1년 이내’. -/
abbrev bound12p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제7항. 개별차주 등에 대한 신용공여의 한도 중 ‘1개월 이내’. -/
abbrev bound12p7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조의3. 대주주의 부당한 영향력 행사의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 지급준비자산의 보유 중 ‘100분의 50 이내’. -/
abbrev ratio15 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제18조의2제1항제8호. 금지 행위 중 ‘100분의 25 이내’. -/
abbrev ratio18s2p1i8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제18조의2제2항. 금지 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의2제2항제2호. 금지 행위 중 ‘100분의 25 이내’. -/
abbrev ratio18s2p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제18조의2제3항. 금지 행위 중 ‘1년 이내’. -/
abbrev bound18s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조의3제1항. 약관의 개정 등 중 ‘10일 이내’. -/
abbrev bound18s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조의4제1항. 집합투자재산 운용 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의4제1항제2호. 집합투자재산 운용 기준 등 중 ‘100분의 50 이상’. -/
abbrev ratio18s4p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제18조의6제3항. 광고의 자율심의 중 ‘1개월 이내’. -/
abbrev bound18s6p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제1항. 이익금의 처리 중 ‘100분의 10 이상’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제21조. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의11제1항. 청산 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의11제3항. 청산 중 ‘2회 이상’. -/
abbrev bound23s11p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제24조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제24조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의2제1항. 경영지도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의3제1항. 경영관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의3제4항. 경영관리 중 ‘6개월 이내’. -/
abbrev bound24s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의5제4항. 관리인의 권한 등 중 ‘2주 이상’. -/
abbrev bound24s5p4 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제24조의5제4항. 관리인의 권한 등 중 ‘1개월 이내’. -/
abbrev bound24s5p4n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조의8제1항. 계약이전의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의9제2항. 계약이전의 협의와 인가 중 ‘3분의 2 이상’. -/
abbrev ratio24s9p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조의4제1항. 임원 중 ‘10명 이내’. -/
abbrev bound25s4p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제29조. 중앙회 및 그 임직원에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제2항. 권한의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 대주주등에 대한 신용공여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제2호. 과징금의 부과 중 ‘100분의 30 이하’. -/
abbrev ratio38s2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제38조의5제1항. 과징금 부과처분에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound38s5p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의5제1항. 과징금 부과처분에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound38s5p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의6제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제39조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제39조제2항. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제39조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p2n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제39조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound39p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제39조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p6 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제39조제6항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound39p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제6항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제39조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item3s2 item5 item5s2 item7 item7s2 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item5 ∨ item5s2 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제40조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item4 item6 item7 : Prop) : Prop :=
  item4 ∨ item6 ∨ item7

/-- 제40조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SavingsBanks
