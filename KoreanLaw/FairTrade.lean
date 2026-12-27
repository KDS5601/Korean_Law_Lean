import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독점규제 및 공정거래에 관한 법률 -/

namespace KoreanLaw.FairTrade

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .fairTrade :=
  ⟨"사업자", "제2조제1호", "\"사업자\"란 제조업, 서비스업 또는 그 밖의 사업을 하는 자를 말한다. 이 경우 사업자의 이익을 위한 행위를 하는 임원, 종업원(계속하여 회사의 업무에 종사하는 사람으로서 임원 외의 사람을 말한다. 이하 같다), 대리인 및 그 밖의 자는 사업자단체에 관한 규정을 적용할 때에는 사업자로 본다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업자단체» : LegalTerm .fairTrade :=
  ⟨"사업자단체", "제2조제2호", "\"사업자단체\"란 그 형태가 무엇이든 상관없이 둘 이상의 사업자가 공동의 이익을 증진할 목적으로 조직한 결합체 또는 그 연합체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«시장지배적사업자» : LegalTerm .fairTrade :=
  ⟨"시장지배적사업자", "제2조제3호", "\"시장지배적사업자\"란 일정한 거래분야의 공급자나 수요자로서 단독으로 또는 다른 사업자와 함께 상품이나 용역의 가격, 수량, 품질, 그 밖의 거래조건을 결정ㆍ유지 또는 변경할 수 있는 시장지위를 가진 사업자를 말한다. 이 경우 시장지배적사업자를 판단할 때에는 시장점유율, 진입장벽의 존재 및 정도, 경쟁사업자의 상대적 규모 등을 종합적으로 고려한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«일정한 거래분야» : LegalTerm .fairTrade :=
  ⟨"일정한 거래분야", "제2조제4호", "\"일정한 거래분야\"란 거래의 객체별ㆍ단계별 또는 지역별로 경쟁관계에 있거나 경쟁관계가 성립될 수 있는 분야를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«경쟁을 실질적으로 제한하는 행위» : LegalTerm .fairTrade :=
  ⟨"경쟁을 실질적으로 제한하는 행위", "제2조제5호", "\"경쟁을 실질적으로 제한하는 행위\"란 일정한 거래분야의 경쟁이 감소하여 특정 사업자 또는 사업자단체의 의사에 따라 어느 정도 자유로이 가격, 수량, 품질, 그 밖의 거래조건 등의 결정에 영향을 미치거나 미칠 우려가 있는 상태를 초래하는 행위를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임원» : LegalTerm .fairTrade :=
  ⟨"임원", "제2조제6호", "\"임원\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 이사\n나. 대표이사\n다. 업무집행을 하는 무한책임사원\n라. 감사\n마. 가목부터 라목까지의 규정 중 어느 하나에 준하는 사람\n바. 지배인 등 본점이나 지점의 영업 전반을 총괄적으로 처리할 수 있는 상업사용인"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지주회사» : LegalTerm .fairTrade :=
  ⟨"지주회사", "제2조제7호", "\"지주회사\"란 주식(지분을 포함한다. 이하 같다)의 소유를 통하여 국내 회사의 사업내용을 지배하는 것을 주된 사업으로 하는 회사로서 자산총액이 대통령령으로 정하는 금액 이상인 회사를 말한다. 이 경우 주된 사업의 기준은 대통령령으로 정한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자회사» : LegalTerm .fairTrade :=
  ⟨"자회사", "제2조제8호", "\"자회사\"란 지주회사로부터 대통령령으로 정하는 기준에 따라 그 사업내용을 지배받는 국내 회사를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«손자회사» : LegalTerm .fairTrade :=
  ⟨"손자회사", "제2조제9호", "\"손자회사\"란 자회사로부터 대통령령으로 정하는 기준에 따라 그 사업내용을 지배받는 국내 회사를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«금융업 또는 보험업» : LegalTerm .fairTrade :=
  ⟨"금융업 또는 보험업", "제2조제10호", "\"금융업 또는 보험업\"이란 「통계법」 제22조제1항에 따라 국가데이터처장이 고시하는 한국표준산업분류상 금융 및 보험업을 말한다. 다만, 제18조제2항제5호에 따른 일반지주회사는 금융업 또는 보험업을 영위하는 회사로 보지 아니한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기업집단» : LegalTerm .fairTrade :=
  ⟨"기업집단", "제2조제11호", "\"기업집단\"이란 동일인이 다음 각 목의 구분에 따라 대통령령으로 정하는 기준에 따라 사실상 그 사업내용을 지배하는 회사의 집단을 말한다.\n가. 동일인이 회사인 경우: 그 동일인과 그 동일인이 지배하는 하나 이상의 회사의 집단\n나. 동일인이 회사가 아닌 경우: 그 동일인이 지배하는 둘 이상의 회사의 집단"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«계열회사» : LegalTerm .fairTrade :=
  ⟨"계열회사", "제2조제12호", "\"계열회사\"란 둘 이상의 회사가 동일한 기업집단에 속하는 경우에 이들 각각의 회사를 서로 상대방의 계열회사라 한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«계열출자» : LegalTerm .fairTrade :=
  ⟨"계열출자", "제2조제13호", "\"계열출자\"란 기업집단 소속 회사가 계열회사의 주식을 취득 또는 소유하는 행위를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«계열출자회사» : LegalTerm .fairTrade :=
  ⟨"계열출자회사", "제2조제14호", "\"계열출자회사\"란 계열출자를 통하여 다른 계열회사의 주식을 취득 또는 소유하는 계열회사를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«계열출자대상회사» : LegalTerm .fairTrade :=
  ⟨"계열출자대상회사", "제2조제15호", "\"계열출자대상회사\"란 계열출자를 통하여 계열출자회사가 취득 또는 소유하는 계열회사 주식을 발행한 계열회사를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«순환출자» : LegalTerm .fairTrade :=
  ⟨"순환출자", "제2조제16호", "\"순환출자\"란 세 개 이상의 계열출자로 연결된 계열회사 모두가 계열출자회사 및 계열출자대상회사가 되는 계열출자 관계를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«순환출자회사집단» : LegalTerm .fairTrade :=
  ⟨"순환출자회사집단", "제2조제17호", "\"순환출자회사집단\"이란 기업집단 소속 회사 중 순환출자 관계에 있는 계열회사의 집단을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«채무보증» : LegalTerm .fairTrade :=
  ⟨"채무보증", "제2조제18호", "\"채무보증\"이란 기업집단에 속하는 회사가 다음 각 목의 어느 하나에 해당하는 국내 금융기관의 여신과 관련하여 국내 계열회사에 대하여 하는 보증을 말한다.\n가. 「은행법」에 따른 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「한국수출입은행법」에 따른 한국수출입은행\n라. 「중소기업은행법」에 따른 중소기업은행\n마. 「보험업법」에 따른 보험회사\n바. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자ㆍ투자중개업자 및 종합금융회사\n사. 그 밖에 대통령령으로 정하는 금융기관"⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«여신» : LegalTerm .fairTrade :=
  ⟨"여신", "제2조제19호", "\"여신\"이란 국내 금융기관이 하는 대출 및 회사채무의 보증 또는 인수를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«재판매가격유지행위» : LegalTerm .fairTrade :=
  ⟨"재판매가격유지행위", "제2조제20호", "\"재판매가격유지행위\"란 사업자가 상품 또는 용역을 거래할 때 거래상대방인 사업자 또는 그 다음 거래단계별 사업자에 대하여 거래가격을 정하여 그 가격대로 판매 또는 제공할 것을 강제하거나 그 가격대로 판매 또는 제공하도록 그 밖의 구속조건을 붙여 거래하는 행위를 말한다."⟩

/-- 제18조제1항제1호. 정의 선언. -/
def «정의».«공동출자법인» : LegalTerm .fairTrade :=
  ⟨"공동출자법인", "제18조제1항제1호", "\"공동출자법인\"이란 경영에 영향을 미칠 수 있는 상당한 지분을 소유하고 있는 2인 이상의 출자자(특수관계인의 관계에 있는 출자자 중 대통령령으로 정하는 자 외의 자는 1인으로 본다)가 계약 또는 이에 준하는 방법으로 출자지분의 양도를 현저히 제한하고 있어 출자자 간 지분변동이 어려운 법인을 말한다."⟩

/-- 제18조제1항제2호. 정의 선언. -/
def «정의».«벤처지주회사» : LegalTerm .fairTrade :=
  ⟨"벤처지주회사", "제18조제1항제2호", "\"벤처지주회사\"란 벤처기업 또는 대통령령으로 정하는 중소기업을 자회사로 하는 지주회사로서 대통령령으로 정하는 기준에 해당하는 지주회사를 말한다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«공정거래위원회» : Institution .fairTrade :=
  ⟨"공정거래위원회", "제54조제1항", .required, "이 법에 따른 사무를 독립적으로 수행하기 위하여 국무총리 소속으로 공정거래위원회를 둔다."⟩

/-- 제73조제1항. 설치 선언. -/
def «설치».«공정거래분쟁조정협의회» : Institution .fairTrade :=
  ⟨"공정거래분쟁조정협의회", "제73조제1항", .required, "제45조제1항을 위반한 혐의가 있는 행위와 관련된 분쟁을 조정하기 위하여 조정원에 공정거래분쟁조정협의회(이하 \"협의회\"라 한다)를 둔다."⟩

/-- 제96조의2제3항. 설치 선언. -/
def «설치».«심사위원회» : Institution .fairTrade :=
  ⟨"심사위원회", "제96조의2제3항", .required, "제2항에 따른 재조사 요청을 심사하기 위하여 공정거래위원회에 공무원인 위원과 공무원이 아닌 위원으로 구성되는 신고인 재조사 요청 심사위원회(이하 이 조에서 \"심사위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 시장지배적지위의 남용금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조. 시장지배적사업자의 추정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조. 시장지배적사업자의 추정 중 ‘80억원 미만’(원 단위). -/
abbrev amount6 (won : Nat) : Prop :=
  won < 8000000000

/-- 제6조제1호. 시장지배적사업자의 추정 중 ‘100분의 50 이상’. -/
abbrev ratio6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제6조제2호. 시장지배적사업자의 추정 중 ‘100분의 75 이상’. -/
abbrev ratio6i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제6조제2호. 시장지배적사업자의 추정 중 ‘100분의 10 미만’. -/
abbrev ratio6i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제7조제3항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 기업결합의 신고 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제3항. 기업결합의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제6항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제7항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제10항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p10 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 기업결합 신고절차 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제1호. 지주회사 등의 행위제한 등 중 ‘2인 이상’. -/
abbrev bound18p1i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 지주회사 등의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항제3호. 지주회사 등의 행위제한 등 중 ‘100분의 15 미만’. -/
abbrev ratio18p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 15 * base

/-- 제18조제3항. 지주회사 등의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항제1호. 지주회사 등의 행위제한 등 중 ‘2년 이내’. -/
abbrev bound18p4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제4항제2호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제4항제3호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p4i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제4항제5호. 지주회사 등의 행위제한 등 중 ‘100분의 50 이상’. -/
abbrev ratio18p4i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제18조제5항제1호. 지주회사 등의 행위제한 등 중 ‘2년 이내’. -/
abbrev bound18p5i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제5항제2호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p5i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제5항제3호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제1호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제1호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제2호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제2호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제4항. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘4개월 이내’. -/
abbrev bound20p4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제21조제2항. 상호출자의 금지 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 대규모내부거래의 이사회 의결 및 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제5항. 대규모내부거래의 이사회 의결 및 공시 중 ‘3분의 2 이상’. -/
abbrev ratio26p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제1항. 비상장회사 등의 중요사항 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 기업집단현황 등에 관한 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항제3호. 기업집단현황 등에 관한 공시 중 ‘100분의 50 이상’. -/
abbrev ratio28p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제28조제2항. 기업집단현황 등에 관한 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항제1호. 기업집단현황 등에 관한 공시 중 ‘100분의 20 이상’. -/
abbrev ratio28p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제29조제1항. 특수관계인인 공익법인의 이사회 의결 및 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 상호출자제한기업집단 등의 지정 등 중 ‘1년 이상’. -/
abbrev bound31p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제4항. 계열회사 등의 편입 및 제외 등 중 ‘30일 이내’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조. 관계 기관에 대한 자료의 확인요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제3항제5호. 과징금 중 ‘100분의 50 미만’. -/
abbrev ratio38p3i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제40조제1항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제40조제2항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제5항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 자진신고자 등에 대한 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 자진신고자 등에 대한 감면 등 중 ‘5년 이내’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제1항. 불공정거래행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조제1항. 특수관계인에 대한 부당한 이익제공 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 특수관계인에 대한 부당한 이익제공 등 금지 중 ‘100분의 20 이상’. -/
abbrev ratio47p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제48조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 사업자단체의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제2항. 공정거래위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제2항제2호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제57조제2항제3호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제57조제2항제4호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제62조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제73조제2항. 공정거래분쟁조정협의회의 설치 및 구성 중 ‘9명 이내’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제73조제4항. 공정거래분쟁조정협의회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제4항. 공정거래분쟁조정협의회의 설치 및 구성 중 ‘1명 이상’. -/
abbrev bound73p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제74조제2항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes74p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제75조제1항. 협의회 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조제6항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제8항. 위반행위의 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound88p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제89조제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems89p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제90조제2항. 동의의결의 절차 중 ‘30일 이상’. -/
abbrev bound90p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제91조제1항. 동의의결의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 이행강제금 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제95조. 자료열람요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound96p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제96조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound96p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제96조의2제2항. 신고인에 대한 통지 및 재조사 중 ‘30일 이내’. -/
abbrev bound96s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제98조의2제5항. 전자정보처리조직을 통한 문서의 제출 및 송달 중 ‘2주 이내’. -/
abbrev bound98s2p5 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제98조의2제5항. 전자정보처리조직을 통한 문서의 제출 및 송달 중 ‘7일 이내’. -/
abbrev bound98s2p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제99조제1항. 소의 제기 중 ‘30일 이내’. -/
abbrev bound99p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제102조제3항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조제1항. 과징금 납부기한의 연기 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제103조제2항. 과징금 납부기한의 연기 및 분할납부 중 ‘30일 이내’. -/
abbrev bound103p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제103조제3항. 과징금 납부기한의 연기 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제119조. 비밀엄수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem119 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제120조의3제2항. 자율준수평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem120s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제120조의3제2항. 자율준수평가기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound120s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제123조제2항. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem123p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제124조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제124조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound124p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제124조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount124p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제125조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem125 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제125조. 벌칙 중 ‘2년 이하’. -/
abbrev bound125 (years : Nat) : Prop :=
  years ≤ 2

/-- 제126조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem126 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제126조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount126 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제127조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount127p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제127조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount127p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제128조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare128 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제130조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제130조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount130p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제130조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount130p1n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제130조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount130p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FairTrade
