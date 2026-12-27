import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융소비자 보호에 관한 법률 -/

namespace KoreanLaw.FinancialConsumers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융상품» : LegalTerm .financialConsumers :=
  ⟨"금융상품", "제2조제1호", "\"금융상품\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「은행법」에 따른 예금 및 대출\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자상품\n다. 「보험업법」에 따른 보험상품\n라. 「상호저축은행법」에 따른 예금 및 대출\n마. 「여신전문금융업법」에 따른 신용카드, 시설대여, 연불판매, 할부금융\n바. 그 밖에 가목부터 마목까지의 상품과 유사한 것으로서 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융상품판매업» : LegalTerm .financialConsumers :=
  ⟨"금융상품판매업", "제2조제2호", "\"금융상품판매업\"이란 이익을 얻을 목적으로 계속적 또는 반복적인 방법으로 하는 행위로서 다음 각 목의 어느 하나에 해당하는 업(業)을 말한다. 다만, 해당 행위의 성격 및 금융소비자 보호의 필요성을 고려하여 금융상품판매업에서 제외할 필요가 있는 것으로서 대통령령으로 정하는 것은 제외한다.\n가. 금융상품직접판매업: 자신이 직접 계약의 상대방으로서 금융상품에 관한 계약의 체결을 영업으로 하는 것 또는 「자본시장과 금융투자업에 관한 법률」 제6조제3항에 따른 투자중개업\n나. 금융상품판매대리ㆍ중개업: 금융상품에 관한 계약의 체결을 대리하거나 중개하는 것을 영업으로 하는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융상품판매업자» : LegalTerm .financialConsumers :=
  ⟨"금융상품판매업자", "제2조제3호", "\"금융상품판매업자\"란 금융상품판매업을 영위하는 자로서 대통령령으로 정하는 금융 관계 법률(이하 \"금융관계법률\"이라 한다)에서 금융상품판매업에 해당하는 업무에 대하여 인허가 또는 등록을 하도록 규정한 경우에 해당 법률에 따른 인허가를 받거나 등록을 한 자(금융관계법률에서 금융상품판매업에 해당하는 업무에 대하여 해당 법률에 따른 인허가를 받거나 등록을 하지 아니하여도 그 업무를 영위할 수 있도록 규정한 경우에는 그 업무를 영위하는 자를 포함한다) 및 제12조제1항에 따라 금융상품판매업의 등록을 한 자를 말하며, 다음 각 목에 따라 구분한다.\n가. 금융상품직접판매업자: 금융상품판매업자 중 금융상품직접판매업을 영위하는 자\n나. 금융상품판매대리ㆍ중개업자: 금융상품판매업자 중 금융상품판매대리ㆍ중개업을 영위하는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«금융상품자문업» : LegalTerm .financialConsumers :=
  ⟨"금융상품자문업", "제2조제4호", "\"금융상품자문업\"이란 이익을 얻을 목적으로 계속적 또는 반복적인 방법으로 금융상품의 가치 또는 취득과 처분결정에 관한 자문(이하 \"금융상품자문\"이라 한다)에 응하는 것을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 간행물ㆍ출판물ㆍ통신물 또는 방송 등을 통하여 개별 금융소비자를 상정하지 아니하고 다수인을 대상으로 일방적으로 이루어지는 조언을 하는 것. 다만, 본문의 조언과 관련하여 온라인상에서 일정한 대가를 지급한 고객과 의견을 교환할 수 있는 경우에는 그러하지 아니하다.\n나. 그 밖에 변호사, 변리사, 세무사가 해당 법률에 따라 자문업무를 수행하는 경우 등 해당 행위의 성격 및 금융소비자 보호의 필요성을 고려하여 금융상품자문업에서 제외할 필요가 있는 것으로서 대통령령으로 정하는 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«금융상품자문업자» : LegalTerm .financialConsumers :=
  ⟨"금융상품자문업자", "제2조제5호", "\"금융상품자문업자\"란 금융상품자문업을 영위하는 자로서 금융관계법률에서 금융상품자문업에 해당하는 업무에 대하여 인허가 또는 등록을 하도록 규정한 경우에 해당 법률에 따른 인허가를 받거나 등록을 한 자 및 제12조제1항에 따라 금융상품자문업의 등록을 한 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .financialConsumers :=
  ⟨"금융회사", "제2조제6호", "\"금융회사\"란 다음 각 목의 어느 하나에 해당하는 회사를 말한다.\n가. 「은행법」에 따른 은행(「중소기업은행법」 제3조제3항, 「한국산업은행법」 제3조제1항, 「신용협동조합법」 제6조제3항, 「농업협동조합법」 제161조의11제8항, 「수산업협동조합법」 제141조의4제2항, 「상호저축은행법」 제36조제4항에 따라 「은행법」의 적용을 받는 중소기업은행, 한국산업은행, 신용협동조합중앙회의 신용사업 부문, 농협은행, 수협은행 및 상호저축은행중앙회를 포함한다. 이하 같다)\n나. 「자본시장과 금융투자업에 관한 법률」 제8조에 따른 투자매매업자, 투자중개업자, 투자자문업자, 투자일임업자, 신탁업자 또는 같은 법 제336조에 따른 종합금융회사\n다. 「보험업법」에 따른 보험회사(「농업협동조합법」 제161조의12제1항에 따른 농협생명보험 및 농협손해보험을 포함한다. 이하 같다)\n라. 「상호저축은행법」에 따른 상호저축은행\n마. 「여신전문금융업법」에 따른 여신전문금융회사\n바. 그 밖에 가목부터 마목까지의 자와 유사한 자로서 금융소비자 보호의 필요성을 고려하여 대통령령으로 정하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .financialConsumers :=
  ⟨"금융회사등", "제2조제7호", "\"금융회사등\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 금융회사\n나. 「자본시장과 금융투자업에 관한 법률」 제51조제9항에 따른 투자권유대행인\n다. 「보험업법」 제2조제9호에 따른 보험설계사\n라. 「보험업법」 제2조제10호에 따른 보험대리점\n마. 「보험업법」 제2조제11호에 따른 보험중개사\n바. 「여신전문금융업법」 제2조제16호에 따른 겸영여신업자\n사. 「여신전문금융업법」 제14조의2제1항제2호에 따른 모집인\n아. 그 밖에 가목부터 사목까지의 자와 유사한 자로서 금융소비자 보호의 필요성을 고려하여 대통령령으로 정하는 자"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«금융소비자» : LegalTerm .financialConsumers :=
  ⟨"금융소비자", "제2조제8호", "\"금융소비자\"란 금융상품에 관한 계약의 체결 또는 계약 체결의 권유를 하거나 청약을 받는 것(이하 \"금융상품계약체결등\"이라 한다)에 관한 금융상품판매업자의 거래상대방 또는 금융상품자문업자의 자문업무의 상대방인 전문금융소비자 또는 일반금융소비자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전문금융소비자» : LegalTerm .financialConsumers :=
  ⟨"전문금융소비자", "제2조제9호", "\"전문금융소비자\"란 금융상품에 관한 전문성 또는 소유자산규모 등에 비추어 금융상품 계약에 따른 위험감수능력이 있는 금융소비자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다. 다만, 전문금융소비자 중 대통령령으로 정하는 자가 일반금융소비자와 같은 대우를 받겠다는 의사를 금융상품판매업자 또는 금융상품자문업자(이하 \"금융상품판매업자등\"이라 한다)에게 서면으로 통지하는 경우 금융상품판매업자등은 정당한 사유가 있는 경우를 제외하고는 이에 동의하여야 하며, 금융상품판매업자등이 동의한 경우에는 해당 금융소비자는 일반금융소비자로 본다.\n가. 국가\n나. 「한국은행법」에 따른 한국은행\n다. 대통령령으로 정하는 금융회사\n라. 「자본시장과 금융투자업에 관한 법률」 제9조제15항제3호에 따른 주권상장법인(투자성 상품 중 대통령령으로 정하는 금융상품계약체결등을 할 때에는 전문금융소비자와 같은 대우를 받겠다는 의사를 금융상품판매업자등에게 서면으로 통지하는 경우만 해당한다)\n마. 그 밖에 금융상품의 유형별로 대통령령으로 정하는 자"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«일반금융소비자» : LegalTerm .financialConsumers :=
  ⟨"일반금융소비자", "제2조제10호", "\"일반금융소비자\"란 전문금융소비자가 아닌 금융소비자를 말한다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«금융교육협의회» : Institution .financialConsumers :=
  ⟨"금융교육협의회", "제31조제1항", .required, "금융교육에 대한 정책을 심의ㆍ의결하기 위하여 금융위원회에 금융교육협의회(이하 \"협의회\"라 한다)를 둔다."⟩

/-- 제33조. 설치 선언. -/
def «설치».«금융분쟁조정위원회» : Institution .financialConsumers :=
  ⟨"금융분쟁조정위원회", "제33조", .required, "「금융위원회의 설치 등에 관한 법률」 제38조 각 호의 기관(이하 \"조정대상기관\"이라 한다), 금융소비자 및 그 밖의 이해관계인 사이에 발생하는 금융 관련 분쟁의 조정에 관한 사항을 심의ㆍ의결하기 위하여 금융감독원에 금융분쟁조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 금융상품판매업자등의 등록 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제12조제3항. 금융상품판매업자등의 등록 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제20조제1항. 불공정영업행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조. 부당권유행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제3항. 금융상품등에 관한 광고 관련 준수사항 중 각 호의 결합(모두). -/
abbrev allItems22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조제1항. 금융상품판매대리ㆍ중개업자의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제5항. 금융상품자문업자의 영업행위준칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 자료의 기록 및 유지ㆍ관리 등 중 ‘10일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제28조제5항. 자료의 기록 및 유지ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제4항. 금융교육 중 ‘3년마다’. -/
abbrev cycle30p4 (years : Nat) : Prop :=
  years = 3

/-- 제31조제3항. 금융교육협의회 중 ‘25명 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제34조제1항. 조정위원회의 구성 중 ‘35명 이내’. -/
abbrev bound34p1 (people : Nat) : Prop :=
  people ≤ 35

/-- 제34조제3항. 조정위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제3항제2호. 조정위원회의 구성 중 ‘15년 이상’. -/
abbrev bound34p3i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제34조제3항제3호. 조정위원회의 구성 중 ‘15년 이상’. -/
abbrev bound34p3i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제35조. 조정위원회 위원의 지명철회ㆍ위촉해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제4항. 분쟁의 조정 중 ‘30일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제5항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound36p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제36조제7항. 분쟁의 조정 중 ‘20일 이내’. -/
abbrev bound36p7 (days : Nat) : Prop :=
  days ≤ 20

/-- 제37조제1항. 조정위원회의 회의 중 ‘6명 이상 10명 이하’. -/
abbrev bound37p1 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 10

/-- 제38조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항제3호. 위원의 제척ㆍ기피 및 회피 중 ‘5년 이내’. -/
abbrev bound38p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제2항. 시효의 중단 중 ‘1개월 이내’. -/
abbrev bound40p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조제3항. 시효의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2호. 소액분쟁사건에 관한 특례 중 ‘2천만원 이내’(원 단위). -/
abbrev amount42i2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제3항. 청약의 철회 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 위법계약의 해지 중 ‘5년 이내’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 위법계약의 해지 중 ‘10일 이내’. -/
abbrev bound47p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제48조제3항. 금융상품판매업자등에 대한 감독 중 ‘1개월 이내’. -/
abbrev bound48p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제1항. 금융상품판매업자등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제2항. 금융상품판매업자등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제52조제1항. 금융상품판매업자등의 임직원에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제2항. 금융상품판매업자등의 임직원에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound55p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제55조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제57조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 과징금 중 ‘100분의 50 이내’. -/
abbrev ratio57p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제57조제2항. 과징금 중 ‘100분의 50 이내’. -/
abbrev ratio57p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제59조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound59p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제60조제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조. 벌칙 중 ‘5년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제67조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제69조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제69조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount69p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FinancialConsumers
