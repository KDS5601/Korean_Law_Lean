import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방문판매 등에 관한 법률 -/

namespace KoreanLaw.DoorToDoorSales

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방문판매» : LegalTerm .doorToDoorSales :=
  ⟨"방문판매", "제2조제1호", "\"방문판매\"란 재화 또는 용역(일정한 시설을 이용하거나 용역을 제공받을 수 있는 권리를 포함한다. 이하 같다)의 판매(위탁 및 중개를 포함한다. 이하 같다)를 업(業)으로 하는 자(이하 \"판매업자\"라 한다)가 방문을 하는 방법으로 그의 영업소, 대리점, 그 밖에 총리령으로 정하는 영업 장소(이하 \"사업장\"이라 한다) 외의 장소에서 소비자에게 권유하여 계약의 청약을 받거나 계약을 체결(사업장 외의 장소에서 권유 등 총리령으로 정하는 방법으로 소비자를 유인하여 사업장에서 계약의 청약을 받거나 계약을 체결하는 경우를 포함한다)하여 재화 또는 용역(이하 \"재화등\"이라 한다)을 판매하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방문판매자» : LegalTerm .doorToDoorSales :=
  ⟨"방문판매자", "제2조제2호", "\"방문판매자\"란 방문판매를 업으로 하기 위하여 방문판매조직을 개설하거나 관리ㆍ운영하는 자(이하 \"방문판매업자\"라 한다)와 방문판매업자를 대신하여 방문판매업무를 수행하는 자(이하 \"방문판매원\"이라 한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전화권유판매» : LegalTerm .doorToDoorSales :=
  ⟨"전화권유판매", "제2조제3호", "\"전화권유판매\"란 전화를 이용하여 소비자에게 권유를 하거나 전화회신을 유도하는 방법으로 재화등을 판매하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전화권유판매자» : LegalTerm .doorToDoorSales :=
  ⟨"전화권유판매자", "제2조제4호", "\"전화권유판매자\"란 전화권유판매를 업으로 하기 위하여 전화권유판매조직을 개설하거나 관리ㆍ운영하는 자(이하 \"전화권유판매업자\"라 한다)와 전화권유판매업자를 대신하여 전화권유판매업무를 수행하는 자(이하 \"전화권유판매원\"이라 한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«다단계판매» : LegalTerm .doorToDoorSales :=
  ⟨"다단계판매", "제2조제5호", "\"다단계판매\"란 다음 각 목의 요건을 모두 충족하는 판매조직(이하 \"다단계판매조직\"이라 한다)을 통하여 재화등을 판매하는 것을 말한다.\n가. 판매업자에 속한 판매원이 특정인을 해당 판매원의 하위 판매원으로 가입하도록 권유하는 모집방식이 있을 것\n나. 가목에 따른 판매원의 가입이 3단계(다른 판매원의 권유를 통하지 아니하고 가입한 판매원을 1단계 판매원으로 한다. 이하 같다) 이상 단계적으로 이루어질 것. 다만, 판매원의 단계가 2단계 이하라고 하더라도 사실상 3단계 이상으로 관리ㆍ운영되는 경우로서 대통령령으로 정하는 경우를 포함한다.\n다. 판매업자가 판매원에게 제9호나목 또는 다목에 해당하는 후원수당을 지급하는 방식을 가지고 있을 것"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«다단계판매자» : LegalTerm .doorToDoorSales :=
  ⟨"다단계판매자", "제2조제6호", "\"다단계판매자\"란 다단계판매를 업으로 하기 위하여 다단계판매조직을 개설하거나 관리ㆍ운영하는 자(이하 \"다단계판매업자\"라 한다)와 다단계판매조직에 판매원으로 가입한 자(이하 \"다단계판매원\"이라 한다)를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«후원방문판매» : LegalTerm .doorToDoorSales :=
  ⟨"후원방문판매", "제2조제7호", "\"후원방문판매\"란 제1호(다음 각 목의 어느 하나에 해당하는 자가 개설ㆍ운영하는 사이버몰에서 「전자문서 및 전자거래 기본법」 제2조제5호에 따른 전자거래의 방법으로 소비자에게 판매하는 경우를 포함한다) 및 제5호의 요건에 해당하되, 대통령령으로 정하는 바에 따라 특정 판매원의 구매ㆍ판매 등의 실적이 그 직근 상위판매원 1인의 후원수당에만 영향을 미치는 후원수당 지급방식을 가진 경우를 말한다. 이 경우 제1호의 방문판매 및 제5호의 다단계판매에는 해당하지 아니하는 것으로 한다.\n가. 재화등을 생산하는 제8호에 따른 후원방문판매업자\n나. 제8호에 따른 후원방문판매업자가 판매하는 재화등의 주된 공급자"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«후원방문판매자» : LegalTerm .doorToDoorSales :=
  ⟨"후원방문판매자", "제2조제8호", "\"후원방문판매자\"란 후원방문판매를 업으로 하기 위한 조직(이하 \"후원방문판매조직\"이라 한다)을 개설하거나 관리ㆍ운영하는 자(이하 \"후원방문판매업자\"라 한다)와 후원방문판매조직에 판매원으로 가입한 자(이하 \"후원방문판매원\"이라 한다)를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«후원수당» : LegalTerm .doorToDoorSales :=
  ⟨"후원수당", "제2조제9호", "\"후원수당\"이란 판매수당, 알선 수수료, 장려금, 후원금 등 그 명칭 및 지급 형태와 상관없이 판매업자가 다음 각 목의 사항과 관련하여 소속 판매원에게 지급하는 경제적 이익을 말한다.\n가. 판매원 자신의 재화등의 거래실적\n나. 판매원의 수당에 영향을 미치는 다른 판매원들의 재화등의 거래실적\n다. 판매원의 수당에 영향을 미치는 다른 판매원들의 조직관리 및 교육훈련 실적\n라. 그 밖에 가목부터 다목까지의 규정 외에 판매원들의 판매활동을 장려하거나 보상하기 위하여 지급되는 일체의 경제적 이익"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«계속거래» : LegalTerm .doorToDoorSales :=
  ⟨"계속거래", "제2조제10호", "\"계속거래\"란 1개월 이상에 걸쳐 계속적으로 또는 부정기적으로 재화등을 공급하는 계약으로서 중도에 해지할 경우 대금 환급의 제한 또는 위약금에 관한 약정이 있는 거래를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«사업권유거래» : LegalTerm .doorToDoorSales :=
  ⟨"사업권유거래", "제2조제11호", "\"사업권유거래\"란 사업자가 소득 기회를 알선ㆍ제공하는 방법으로 거래 상대방을 유인하여 금품을 수수하거나 재화등을 구입하게 하는 거래를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«소비자» : LegalTerm .doorToDoorSales :=
  ⟨"소비자", "제2조제12호", "\"소비자\"란 사업자가 제공하는 재화등을 소비생활을 위하여 사용하거나 이용하는 자 또는 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«지배주주» : LegalTerm .doorToDoorSales :=
  ⟨"지배주주", "제2조제13호", "\"지배주주\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대통령령으로 정하는 특수관계인과 함께 소유하고 있는 주식 또는 출자액의 합계가 해당 법인의 발행주식총수 또는 출자총액의 100분의 30 이상인 경우로서 그 합계가 가장 많은 주주 또는 출자자\n나. 해당 법인의 경영을 사실상 지배하는 자. 이 경우 사실상 지배의 구체적인 내용은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제10호. ‘계속거래’의 정의 중 ‘1개월 이상’. -/
abbrev bound2i10 (months : Nat) : Prop :=
  months ≥ 1

/-- 제7조의2제1항. 전화권유판매업자의 통화내용 보존 의무 중 ‘3개월 이상’. -/
abbrev bound7s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제8조제2항. 청약철회등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제3항. 청약철회등 중 ‘3개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제3항. 청약철회등 중 ‘30일 이내’. -/
abbrev bound8p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 청약철회등의 효과 중 ‘100분의 40 이내’. -/
abbrev ratio9p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제11조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조제1항제2호. 다단계판매업자의 등록 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount13p1i2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제13조제4항. 다단계판매업자의 등록 등 중 ‘10일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 다단계판매원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제2항제5호. 다단계판매원 중 ‘2회 이상’. -/
abbrev bound15p2i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제2항. 청약철회등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 청약철회등 중 ‘3개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제3항제3호. 후원수당의 지급기준 등 중 ‘1년 미만’. -/
abbrev bound20p3i3 (years : Nat) : Prop :=
  years < 1

/-- 제23조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제24조제1항. 사행적 판매원 확장행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제1항제4호. 사행적 판매원 확장행위 등의 금지 중 ‘10만원 이하’(원 단위). -/
abbrev amount24p1i4 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제27조. 주소 변경 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 후원방문판매자의 의무 중 ‘100분의 70 이상’. -/
abbrev ratio29p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제30조제3항. 계속거래업자등의 소비자에 대한 정보제공의무 등 중 ‘2개월 이내’. -/
abbrev bound30p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제34조제1항. 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제1항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제3항. 공제조합의 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 전화권유판매 수신거부의사 등록시스템 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의2제1항. 포상금의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제1항. 포상금의 환수 등 중 ‘30일 이내’. -/
abbrev bound44s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound48p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제49조제1항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제2항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제4항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제4항. 시정조치 등 중 ‘1년 이내’. -/
abbrev bound49p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제4항제1호. 시정조치 등 중 ‘2회 이상’. -/
abbrev bound49p4i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제50조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems50s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제50조의3제2항. 동의의결 절차 중 ‘30일 이상’. -/
abbrev bound50s3p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제50조의4제1항. 동의의결의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의5제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount50s5p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제58조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound58p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제58조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제59조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound59p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제60조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound60p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제61조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제61조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제62조. 벌칙 중 ‘1년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제65조제1항. 양벌규정 등 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제66조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount66p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제66조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p1n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1n4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제66조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제66조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제3항제3호의2. 과태료 중 ‘3개월 이상’. -/
abbrev bound66p3i3s2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제66조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount66p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DoorToDoorSales
