import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융혁신지원 특별법 -/

namespace KoreanLaw.FinancialInnovation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융관련법령» : LegalTerm .financialInnovation :=
  ⟨"금융관련법령", "제2조제1호", "\"금융관련법령\"이란 별표에서 정하는 금융 관계 법률 및 대통령령으로 정하는 법령을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융업» : LegalTerm .financialInnovation :=
  ⟨"금융업", "제2조제2호", "\"금융업\"이란 「통계법」 제22조제1항에 따라 국가데이터처장이 고시하는 한국표준산업분류에 따른 금융 및 보험업(「금융지주회사법」 제2조제1항제1호에 따른 금융지주회사가 아닌 지주회사는 제외한다)과 이와 밀접한 관련이 있는 업무로서 대통령령으로 정하는 업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .financialInnovation :=
  ⟨"금융회사등", "제2조제3호", "\"금융회사등\"이란 다음 각 목의 어느 하나에 해당하는 회사를 말한다.\n가. 「은행법」에 따른 인가를 받아 설립된 은행\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자업자 및 종합금융회사\n다. 「보험업법」에 따른 보험회사, 보험대리점(법인에 한정한다) 및 보험중개사(법인에 한정한다)\n라. 「상호저축은행법」에 따른 상호저축은행\n마. 「여신전문금융업법」에 따른 여신전문금융회사\n바. 「금융지주회사법」에 따른 금융지주회사\n사. 「한국산업은행법」에 따른 한국산업은행\n아. 「중소기업은행법」에 따른 중소기업은행\n자. 「한국수출입은행법」에 따른 한국수출입은행\n차. 「농업협동조합법」에 따른 농협은행, 지역농업협동조합, 지역축산업협동조합, 품목조합과 농업협동조합중앙회\n카. 「수산업협동조합법」에 따른 수협은행, 수산업협동조합과 수산업협동조합중앙회\n타. 「산림조합법」에 따른 산림조합과 산림조합중앙회\n파. 「신용협동조합법」에 따른 신용협동조합과 신용협동조합중앙회\n하. 「새마을금고법」에 따른 새마을금고와 새마을금고중앙회\n거. 「전자금융거래법」에 따른 전자금융업자 및 전자금융보조업자\n너. 개별 법률에 따라 설립되어 금융업을 영위하는 공사 및 기금 등 대통령령으로 정하는 기관"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«혁신금융서비스» : LegalTerm .financialInnovation :=
  ⟨"혁신금융서비스", "제2조제4호", "\"혁신금융서비스\"란 기존 금융서비스의 제공 내용ㆍ방식ㆍ형태 등과 차별성이 인정되는 금융업 또는 이와 관련된 업무를 수행하는 과정에서 제공되는 서비스를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«혁신금융사업자» : LegalTerm .financialInnovation :=
  ⟨"혁신금융사업자", "제2조제5호", "\"혁신금융사업자\"란 제5조에 따라 혁신금융서비스 지정 신청을 한 회사로서 제4조에 따라 금융위원회가 혁신금융서비스로 지정한 금융서비스를 제공하는 회사를 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«혁신금융심사위원회» : Institution .financialInnovation :=
  ⟨"혁신금융심사위원회", "제13조제1항", .required, "금융위원회는 제5조에 따른 혁신금융서비스 지정 신청 사항을 심사하기 위하여 혁신금융심사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제2항. 규제 신속 확인 회신기한. 보완 및 관계 기관 회신 기간 중 실제 제외되는 일수의 합집합을 입력. -/
abbrev replyInTime (elapsed excluded : Nat) : Prop :=
  excluded ≤ elapsed ∧ elapsed - excluded ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 혁신금융서비스의 지정 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제4항. 혁신금융서비스의 지정 중 ‘2개월 이내’. -/
abbrev bound4p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제5조제5항. 혁신금융서비스 지정 신청 중 ‘30일 이내’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 혁신금융서비스 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 지정기간의 연장 중 ‘2년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제2항. 혁신금융서비스의 중지 및 변경 중 ‘1개월 이내’. -/
abbrev bound11p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제2항. 혁신금융심사위원회의 설치 및 구성 등 중 ‘25명 이내’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제13조제3항제2호. 혁신금융심사위원회의 설치 및 구성 등 중 ‘7년 이상’. -/
abbrev bound13p3i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제13조제3항제3호. 혁신금융심사위원회의 설치 및 구성 등 중 ‘7년 이상’. -/
abbrev bound13p3i3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제13조제3항제4호. 혁신금융심사위원회의 설치 및 구성 등 중 ‘7년 이상’. -/
abbrev bound13p3i4 (years : Nat) : Prop :=
  years ≥ 7

/-- 제13조제3항제5호. 혁신금융심사위원회의 설치 및 구성 등 중 ‘7년 이상’. -/
abbrev bound13p3i5 (years : Nat) : Prop :=
  years ≥ 7

/-- 제14조제1항. 심사기간 중 ‘30일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 심사기간 중 ‘30일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 의견청취 중 ‘5일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제16조. 혁신금융사업자의 업무범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항제1호. 혁신금융사업자의 의무 중 ‘10일 이내’. -/
abbrev bound18p2i1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조제2항제2호. 혁신금융사업자의 의무 중 ‘30일 이내’. -/
abbrev bound18p2i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 혁신금융사업자의 인ㆍ허가 등의 신청 등 중 각 호의 결합(모두). -/
abbrev allItems21p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조제2항. 규제 신속 확인 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 규제 신속 확인 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제4항. 규제 신속 확인 중 ‘30일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제4항. 지정대리인에 대한 업무위탁 중 ‘2년 이내’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조. 벌칙 중 ‘5년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제35조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.FinancialInnovation
