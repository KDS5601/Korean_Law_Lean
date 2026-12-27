import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보험업법 -/

namespace KoreanLaw.InsuranceBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보험상품» : LegalTerm .insuranceBusiness :=
  ⟨"보험상품", "제2조제1호", "“보험상품”이란 위험보장을 목적으로 우연한 사건 발생에 관하여 금전 및 그 밖의 급여를 지급할 것을 약정하고 대가를 수수(授受)하는 계약(「국민건강보험법」에 따른 건강보험, 「고용보험법」에 따른 고용보험 등 보험계약자의 보호 필요성 및 금융거래 관행 등을 고려하여 대통령령으로 정하는 것은 제외한다)으로서 다음 각 목의 것을 말한다.\n가. 생명보험상품: 위험보장을 목적으로 사람의 생존 또는 사망에 관하여 약정한 금전 및 그 밖의 급여를 지급할 것을 약속하고 대가를 수수하는 계약으로서 대통령령으로 정하는 계약\n나. 손해보험상품: 위험보장을 목적으로 우연한 사건(다목에 따른 질병ㆍ상해 및 간병은 제외한다)으로 발생하는 손해(계약상 채무불이행 또는 법령상 의무불이행으로 발생하는 손해를 포함한다)에 관하여 금전 및 그 밖의 급여를 지급할 것을 약속하고 대가를 수수하는 계약으로서 대통령령으로 정하는 계약\n다. 제3보험상품: 위험보장을 목적으로 사람의 질병ㆍ상해 또는 이에 따른 간병에 관하여 금전 및 그 밖의 급여를 지급할 것을 약속하고 대가를 수수하는 계약으로서 대통령령으로 정하는 계약"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보험업» : LegalTerm .insuranceBusiness :=
  ⟨"보험업", "제2조제2호", "“보험업”이란 보험상품의 취급과 관련하여 발생하는 보험의 인수(引受), 보험료 수수 및 보험금 지급 등을 영업으로 하는 것으로서 생명보험업ㆍ손해보험업 및 제3보험업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생명보험업» : LegalTerm .insuranceBusiness :=
  ⟨"생명보험업", "제2조제3호", "“생명보험업”이란 생명보험상품의 취급과 관련하여 발생하는 보험의 인수, 보험료 수수 및 보험금 지급 등을 영업으로 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«손해보험업» : LegalTerm .insuranceBusiness :=
  ⟨"손해보험업", "제2조제4호", "“손해보험업”이란 손해보험상품의 취급과 관련하여 발생하는 보험의 인수, 보험료 수수 및 보험금 지급 등을 영업으로 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제3보험업» : LegalTerm .insuranceBusiness :=
  ⟨"제3보험업", "제2조제5호", "“제3보험업”이란 제3보험상품의 취급과 관련하여 발생하는 보험의 인수, 보험료 수수 및 보험금 지급 등을 영업으로 하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보험회사» : LegalTerm .insuranceBusiness :=
  ⟨"보험회사", "제2조제6호", "“보험회사”란 제4조에 따른 허가를 받아 보험업을 경영하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«상호회사» : LegalTerm .insuranceBusiness :=
  ⟨"상호회사", "제2조제7호", "“상호회사”란 보험업을 경영할 목적으로 이 법에 따라 설립된 회사로서 보험계약자를 사원(社員)으로 하는 회사를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«외국보험회사» : LegalTerm .insuranceBusiness :=
  ⟨"외국보험회사", "제2조제8호", "“외국보험회사”란 대한민국 이외의 국가의 법령에 따라 설립되어 대한민국 이외의 국가에서 보험업을 경영하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보험설계사» : LegalTerm .insuranceBusiness :=
  ⟨"보험설계사", "제2조제9호", "“보험설계사”란 보험회사ㆍ보험대리점 또는 보험중개사에 소속되어 보험계약의 체결을 중개하는 자[법인이 아닌 사단(社團)과 재단을 포함한다]로서 제84조에 따라 등록된 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«보험대리점» : LegalTerm .insuranceBusiness :=
  ⟨"보험대리점", "제2조제10호", "“보험대리점”이란 보험회사를 위하여 보험계약의 체결을 대리하는 자(법인이 아닌 사단과 재단을 포함한다)로서 제87조에 따라 등록된 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«보험중개사» : LegalTerm .insuranceBusiness :=
  ⟨"보험중개사", "제2조제11호", "“보험중개사”란 독립적으로 보험계약의 체결을 중개하는 자(법인이 아닌 사단과 재단을 포함한다)로서 제89조에 따라 등록된 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«모집» : LegalTerm .insuranceBusiness :=
  ⟨"모집", "제2조제12호", "“모집”이란 보험계약의 체결을 중개하거나 대리하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .insuranceBusiness :=
  ⟨"신용공여", "제2조제13호", "“신용공여”란 대출 또는 유가증권의 매입(자금 지원적 성격인 것만 해당한다)이나 그 밖에 금융거래상의 신용위험이 따르는 보험회사의 직접적ㆍ간접적 거래로서 대통령령으로 정하는 바에 따라 금융위원회가 정하는 거래를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«총자산» : LegalTerm .insuranceBusiness :=
  ⟨"총자산", "제2조제14호", "“총자산”이란 재무상태표에 표시된 자산에서 영업권 등 대통령령으로 정하는 자산을 제외한 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .insuranceBusiness :=
  ⟨"자기자본", "제2조제15호", "“자기자본”이란 납입자본금ㆍ자본잉여금ㆍ이익잉여금, 그 밖에 이에 준하는 것(자본조정은 제외한다)으로서 대통령령으로 정하는 항목의 합계액에서 영업권, 그 밖에 이에 준하는 것으로서 대통령령으로 정하는 항목의 합계액을 뺀 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«동일차주» : LegalTerm .insuranceBusiness :=
  ⟨"동일차주", "제2조제16호", "“동일차주”란 동일한 개인 또는 법인 및 이와 신용위험을 공유하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .insuranceBusiness :=
  ⟨"대주주", "제2조제17호", "“대주주”란 「금융회사의 지배구조에 관한 법률」 제2조제6호에 따른 주주를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«자회사» : LegalTerm .insuranceBusiness :=
  ⟨"자회사", "제2조제18호", "“자회사”란 보험회사가 다른 회사(「민법」 또는 특별법에 따른 조합을 포함한다)의 의결권 있는 발행주식(출자지분을 포함한다) 총수의 100분의 15를 초과하여 소유하는 경우의 그 다른 회사를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«전문보험계약자» : LegalTerm .insuranceBusiness :=
  ⟨"전문보험계약자", "제2조제19호", "“전문보험계약자”란 보험계약에 관한 전문성, 자산규모 등에 비추어 보험계약의 내용을 이해하고 이행할 능력이 있는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다. 다만, 전문보험계약자 중 대통령령으로 정하는 자가 일반보험계약자와 같은 대우를 받겠다는 의사를 보험회사에 서면으로 통지하는 경우 보험회사는 정당한 사유가 없으면 이에 동의하여야 하며, 보험회사가 동의한 경우에는 해당 보험계약자는 일반보험계약자로 본다.\n가. 국가\n나. 한국은행\n다. 대통령령으로 정하는 금융기관\n라. 주권상장법인\n마. 그 밖에 대통령령으로 정하는 자"⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«일반보험계약자» : LegalTerm .insuranceBusiness :=
  ⟨"일반보험계약자", "제2조제20호", "“일반보험계약자”란 전문보험계약자가 아닌 보험계약자를 말한다."⟩

/-- 제124조제3항. 설치 선언. -/
def «설치».«보험상품공시위원회» : Institution .insuranceBusiness :=
  ⟨"보험상품공시위원회", "제124조제3항", .required, "보험협회가 제2항에 따른 비교ㆍ공시를 하는 경우에는 대통령령으로 정하는 바에 따라 보험상품공시위원회를 구성하여야 한다."⟩

/-- 제163조제1항. 설치 선언. -/
def «설치».«보험조사협의회» : Institution .insuranceBusiness :=
  ⟨"보험조사협의회", "제163조제1항", .optional, "제162조제1항에 따른 조사업무를 효율적으로 수행하기 위하여 금융위원회에 보건복지부, 금융감독원, 보험 관련 기관 및 단체 등으로 구성되는 보험조사협의회를 둘 수 있다."⟩

/-- 제175조제1항. 설치 선언. -/
def «설치».«보험협회» : Institution .insuranceBusiness :=
  ⟨"보험협회", "제175조제1항", .optional, "보험회사는 상호 간의 업무질서를 유지하고 보험업의 발전에 기여하기 위하여 보험협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 보험회사가 아닌 자와의 계약 체결ㆍ중개ㆍ대리 금지와 대통령령상 예외. -/
abbrev prohibitedContract (insurer decreeException signed brokered represented : Prop) : Prop :=
  ¬insurer ∧ ¬decreeException ∧ (signed ∨ brokered ∨ represented)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제8항. 보험업의 허가 중 ‘2개월 이내’. -/
abbrev bound4p8 (months : Nat) : Prop :=
  months ≤ 2

/-- 제7조제2항. 예비허가 중 ‘2개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제9조제1항. 자본금 또는 기금 중 ‘300억원 이상’(원 단위). -/
abbrev amount9p1 (won : Nat) : Prop :=
  won ≥ 30000000000

/-- 제9조제1항. 자본금 또는 기금 중 ‘50억원 이상’(원 단위). -/
abbrev amount9p1n2 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제9조제2항. 자본금 또는 기금 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항제2호. 자본금 또는 기금 중 ‘10억원 이상’(원 단위). -/
abbrev amount9p2i2 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제11조의2제3항. 보험회사의 부수업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 외국보험회사 등의 국내사무소 설치 등 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 외국보험회사 등의 국내사무소 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제5항. 외국보험회사 등의 국내사무소 설치 등 중 ‘6개월 이내’. -/
abbrev bound12p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 자본감소 중 ‘2주 이내’. -/
abbrev bound18p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제20조제2항. 조직 변경 중 ‘300억원 미만’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won < 30000000000

/-- 제22조제1항. 조직 변경 결의의 공고와 통지 중 ‘2주 이내’. -/
abbrev bound22p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제24조제1항. 보험계약자 총회의 소집 중 ‘7일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조제1항. 보험계약자 총회의 결의방법 중 ‘4분의 3 이상’. -/
abbrev ratio26p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제37조. 사원의 수 중 ‘100명 이상’. -/
abbrev bound37 (people : Nat) : Prop :=
  people ≥ 100

/-- 제39조제1항. 창립총회 중 ‘7일 이내’. -/
abbrev bound39p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제39조제2항. 창립총회 중 ‘4분의 3 이상’. -/
abbrev ratio39p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제40조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound40p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제40조제2항. 설립등기 중 각 호의 결합(모두). -/
abbrev allItems40p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제42조. 배상책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 총회소집청구권 중 ‘100분의 5 이상’. -/
abbrev ratio56p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제60조제2항. 손실보전준비금 중 ‘매년’의 주기. -/
abbrev annual60p2 (years : Nat) : Prop :=
  years = 1

/-- 제68조제1항. 환급기한 및 시효 중 ‘3개월 이내’. -/
abbrev bound68p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제69조제1항. 해산의 공고 중 ‘2주 이내’. -/
abbrev bound69p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제74조제1항. 외국보험회사국내지점의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조제2항. 외국보험회사국내지점의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제3항. 외국보험회사국내지점의 허가취소 등 중 ‘7일 이내’. -/
abbrev bound74p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제83조제1항. 모집할 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제84조제2항. 보험설계사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제84조제2항제6호. 보험설계사의 등록 중 ‘2회 이상’. -/
abbrev bound84p2i6 (times : Nat) : Prop :=
  times ≥ 2

/-- 제85조제3항. 보험설계사에 의한 모집의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조제1항제4호. 등록의 취소 등 중 ‘2회 이상’. -/
abbrev bound86p1i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제86조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제86조제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound86p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제86조제2항제5호. 등록의 취소 등 중 ‘2회 이상’. -/
abbrev bound86p2i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제87조제2항. 보험대리점의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제87조의2제1항. 법인보험대리점 임원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제88조제1항. 보험대리점의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제88조제2항. 보험대리점의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제88조제2항. 보험대리점의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound88p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제89조제2항. 보험중개사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제89조의2제1항. 법인보험중개사 임원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제90조제1항. 보험중개사의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제90조제2항. 보험중개사의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제90조제2항. 보험중개사의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound90p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제91조제1항. 금융기관보험대리점 등의 영업기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제93조제1항. 신고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제96조제2항. 통신수단을 이용한 모집ㆍ철회 및 해지 등 관련 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제97조제1항. 보험계약의 체결 또는 모집에 관한 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제97조제3항. 보험계약의 체결 또는 모집에 관한 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제3항제1호. 보험계약의 체결 또는 모집에 관한 금지행위 중 ‘1개월 이내’. -/
abbrev bound97p3i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제97조제3항제1호. 보험계약의 체결 또는 모집에 관한 금지행위 중 ‘1개월 이내’. -/
abbrev bound97p3i1n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제97조제3항제2호. 보험계약의 체결 또는 모집에 관한 금지행위 중 ‘6개월 이내’. -/
abbrev bound97p3i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제97조제3항제2호. 보험계약의 체결 또는 모집에 관한 금지행위 중 ‘6개월 이내’. -/
abbrev bound97p3i2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제97조제4항. 보험계약의 체결 또는 모집에 관한 금지행위 중 ‘6개월 이내’. -/
abbrev bound97p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조. 특별이익의 제공 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제100조제1항. 금융기관보험대리점등의 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제100조제3항. 금융기관보험대리점등의 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조의3. 보험 관계 업무 종사자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem102s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제102조의6제2항. 실손의료보험계약의 보험금 청구를 위한 서류 전송 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation102s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제105조. 금지 또는 제한되는 자산운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem105 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제107조제1항. 자산운용 제한에 대한 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조제1항. 특별계정의 설정ㆍ운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제111조제3항. 대주주와의 거래제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제111조제3항. 대주주와의 거래제한 등 중 ‘7일 이내’. -/
abbrev bound111p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제111조제5항. 대주주와의 거래제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제114조의2제1항. 사채의 발행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem114s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제114조의4제4항. 금융지주회사주식 전환형 조건부자본증권의 발행절차 등 중 ‘20일 이내’. -/
abbrev bound114s4p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제114조의5제2항. 의결권 제한 등 중 ‘1개월 이내’. -/
abbrev bound114s5p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제114조의5제3항. 의결권 제한 등 중 ‘6개월 이내’. -/
abbrev bound114s5p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제115조제1항. 자회사의 소유 중 각 호의 결합(어느 하나). -/
abbrev anyItem115p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제117조제1항. 자회사에 관한 보고의무 등 중 ‘15일 이내’. -/
abbrev bound117p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제117조제2항. 자회사에 관한 보고의무 등 중 ‘3개월 이내’. -/
abbrev bound117p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조제1항. 재무제표 등의 제출 중 ‘3개월 이내’. -/
abbrev bound118p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조제1항. 재무제표 등의 제출 중 ‘매년’의 주기. -/
abbrev annual118p1 (years : Nat) : Prop :=
  years = 1

/-- 제126조. 정관변경의 보고 중 ‘7일 이내’. -/
abbrev bound126 (days : Nat) : Prop :=
  days ≤ 7

/-- 제127조제2항. 기초서류의 작성 및 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p2 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제128조의2제2항. 기초서류 관리기준 중 각 호의 결합(모두). -/
abbrev allItems128s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제130조. 보고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem130 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제130조. 보고사항 중 ‘5일 이내’. -/
abbrev bound130 (days : Nat) : Prop :=
  days ≤ 5

/-- 제130조제5호. 보고사항 중 ‘100분의 1 이상’. -/
abbrev ratio130i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제131조제1항. 금융위원회의 명령권 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제134조제1항. 보험회사에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem134p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제134조제2항. 보험회사에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem134p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제134조제2항. 보험회사에 대한 제재 중 ‘6개월 이내’. -/
abbrev bound134p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제137조제2항. 해산사유 등 중 ‘7일 이내’. -/
abbrev bound137p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제137조제3항. 해산사유 등 중 ‘7일 이내’. -/
abbrev bound137p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제141조제1항. 보험계약 이전 결의의 공고 및 통지와 이의 제기 중 ‘2주 이내’. -/
abbrev bound141p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제141조제2항. 보험계약 이전 결의의 공고 및 통지와 이의 제기 중 ‘1개월 이상’. -/
abbrev bound141p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제145조. 보험계약 이전의 공고 중 ‘7일 이내’. -/
abbrev bound145 (days : Nat) : Prop :=
  days ≤ 7

/-- 제148조제1항. 해산 후의 계약 이전 결의 중 ‘3개월 이내’. -/
abbrev bound148p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제151조제1항. 합병 결의의 공고 중 ‘2주 이내’. -/
abbrev bound151p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제156조제4항. 청산인 중 각 호의 결합(어느 하나). -/
abbrev anyItem156p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제156조제4항제2호. 청산인 중 ‘100분의 5 이상’. -/
abbrev ratio156p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제156조제4항제3호. 청산인 중 ‘100분의 5 이상’. -/
abbrev ratio156p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제158조제1항. 해산 후의 보험금 지급 중 ‘3개월 이내’. -/
abbrev bound158p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제162조제1항. 조사대상 및 방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem162p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제167조제2항. 지급불능의 보고 중 ‘3개월 이내’. -/
abbrev bound167p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제176조제9항. 보험요율 산출기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem176p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제176조제12항. 보험요율 산출기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem176p12 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제184조의2제1항. 선임계리사의 자격 요건 중 각 호의 결합(모두). -/
abbrev allItems184s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제184조의2제1항제2호. 선임계리사의 자격 요건 중 ‘10년 이상’. -/
abbrev bound184s2p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제184조의2제1항제2호. 선임계리사의 자격 요건 중 ‘3년 이상’. -/
abbrev bound184s2p1i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제184조의2제1항제2호. 선임계리사의 자격 요건 중 ‘10년 이상’. -/
abbrev bound184s2p1i2n3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제184조의2제1항제3호. 선임계리사의 자격 요건 중 ‘5년 이내’. -/
abbrev bound184s2p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제185조제5항. 손해사정 중 각 호의 결합(어느 하나). -/
abbrev anyItem185p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제192조제1항. 감독 중 ‘6개월 이내’. -/
abbrev bound192p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제196조제1항제3호. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제196조제1항제3호의2. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio196p1i3s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제196조제1항제4호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio196p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제196조제1항제6호의2. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio196p1i6s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제196조제1항제8호. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p1i8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제196조제1항제9호. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p1i9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제196조제1항제10호. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p1i10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제196조제1항제11호. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p1i11 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제196조제2항. 과징금 중 ‘100분의 50 이하’. -/
abbrev ratio196p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제197조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound197p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제197조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount197p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제198조. 벌칙 중 ‘7년 이하’. -/
abbrev bound198 (years : Nat) : Prop :=
  years ≤ 7

/-- 제198조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount198 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제199조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem199 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제199조. 벌칙 중 ‘7년 이하’. -/
abbrev bound199 (years : Nat) : Prop :=
  years ≤ 7

/-- 제199조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount199 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제200조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem200 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제200조. 벌칙 중 ‘5년 이하’. -/
abbrev bound200 (years : Nat) : Prop :=
  years ≤ 5

/-- 제200조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount200 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제201조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound201p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제201조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount201p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제202조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem202 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제202조. 벌칙 중 ‘3년 이하’. -/
abbrev bound202 (years : Nat) : Prop :=
  years ≤ 3

/-- 제202조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount202 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제203조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound203p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제203조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount203p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제203조제1항제2호. 벌칙 중 ‘100분의 5 이상’. -/
abbrev ratio203p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제203조제1항제2호. 벌칙 중 ‘100분의 5 이상’. -/
abbrev ratio203p1i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제204조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem204p1 (item1 item2 item3 item3s2 item4 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제204조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound204p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제204조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount204p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제208조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare208p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제209조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem209p1 (item1 item1s2 item2 item3 item4 item5 item6 item7s3 item7s4 item8 item9 item10 item10s2 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제209조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount209p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제209조제2항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount209p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제209조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount209p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제209조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem209p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제209조제4항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount209p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제209조제5항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount209p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제209조제6항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount209p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제209조제7항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem209p7 (item1 item2 item2s2 item2s4 item3 item4 item5 item6 item7 item7s2 item9 item10 item11 item11s2 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제209조제7항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount209p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제209조제8항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount209p8 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InsuranceBusiness
