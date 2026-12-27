import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석유 및 석유대체연료 사업법 -/

namespace KoreanLaw.Petroleum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석유» : LegalTerm .petroleum :=
  ⟨"석유", "제2조제1호", "“석유”란 원유, 천연가스[액화(液化)한 것을 포함한다. 이하 같다] 및 석유제품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석유제품» : LegalTerm .petroleum :=
  ⟨"석유제품", "제2조제2호", "“석유제품”이란 휘발유, 등유, 경유, 중유, 윤활유와 이에 준하는 탄화수소유 및 석유가스(액화한 것을 포함한다. 이하 같다)로서 다음 각 목의 것을 말한다.\n가. 탄화수소유: 항공유, 용제(溶劑), 아스팔트, 나프타, 윤활기유, 석유중간제품[석유제품 생산공정에 원료용으로 투입되는 잔사유(殘渣油) 및 유분(溜分)을 말한다] 및 부생연료유(副生燃料油: 등유나 중유를 대체하여 연료유로 사용되는 부산물인 석유제품을 말한다)\n나. 석유가스: 프로판ㆍ부탄 및 이를 혼합한 연료용 가스"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부산물인 석유제품» : LegalTerm .petroleum :=
  ⟨"부산물인 석유제품", "제2조제3호", "“부산물인 석유제품”이란 석유제품 외의 물품을 제조할 때 그 제조공정에서 부산물로 생기는 석유제품을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«친환경정제원료» : LegalTerm .petroleum :=
  ⟨"친환경정제원료", "제2조제3호의2", "“친환경정제원료”란 석유에서 유래한 것을 재활용하거나 생물유기체에서 유래한 것으로 석유정제원료로 사용할 수 있도록 산업통상부령으로 정한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«석유정제업» : LegalTerm .petroleum :=
  ⟨"석유정제업", "제2조제4호", "“석유정제업”이란 석유(친환경정제원료를 혼합한 것을 포함한다)를 정제하여 석유제품(부산물인 석유제품은 제외한다)을 제조하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«석유수출입업» : LegalTerm .petroleum :=
  ⟨"석유수출입업", "제2조제5호", "“석유수출입업”이란 석유를 수출하거나 수입하는 사업을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«국제석유거래업» : LegalTerm .petroleum :=
  ⟨"국제석유거래업", "제2조제5호의2", "“국제석유거래업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 「관세법」 제154조에 따른 보세구역(이하 이 법에서 “보세구역”이라 한다)에서 석유를 거래하는 사업\n나. 「관세법」 제197조에 따라 관세청장이 지정한 종합보세구역(이하 이 법에서 “종합보세구역”이라 한다)에서 대통령령으로 정하는 방법으로 석유제품 등을 혼합하여 석유제품을 제조(종합보세구역에서 종합보세사업장을 설치ㆍ운영하는 자에게 위탁하여 제조하는 경우를 포함한다)하여 그 제품을 보세구역에서 거래하는 사업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«석유판매업» : LegalTerm .petroleum :=
  ⟨"석유판매업", "제2조제6호", "“석유판매업”이란 석유 판매를 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«석유정제업자» : LegalTerm .petroleum :=
  ⟨"석유정제업자", "제2조제7호", "“석유정제업자”란 제5조에 따라 등록을 하거나 신고를 하고 석유정제업을 하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«석유수출입업자» : LegalTerm .petroleum :=
  ⟨"석유수출입업자", "제2조제8호", "“석유수출입업자”란 제9조에 따라 등록(등록이 면제되는 경우를 포함한다)을 하고 석유수출입업을 하는 자를 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«국제석유거래업자» : LegalTerm .petroleum :=
  ⟨"국제석유거래업자", "제2조제8호의2", "“국제석유거래업자”란 제9조의2에 따라 신고를 하고 국제석유거래업을 하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«석유판매업자» : LegalTerm .petroleum :=
  ⟨"석유판매업자", "제2조제9호", "“석유판매업자”란 제10조에 따라 등록 또는 신고를 하고 석유판매업을 하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«가짜석유제품» : LegalTerm .petroleum :=
  ⟨"가짜석유제품", "제2조제10호", "“가짜석유제품”이란 조연제(助燃劑), 첨가제(다른 법률에서 규정하는 경우를 포함한다), 그 밖에 어떠한 명칭이든 다음 각 목의 어느 하나의 방법으로 제조된 것으로서 「자동차관리법」 제2조제1호에 따른 자동차 및 대통령령으로 정하는 차량ㆍ기계(휘발유 또는 경유를 연료로 사용하는 것만을 말한다)의 연료로 사용하거나 사용하게 할 목적으로 제조된 것(제11호의 석유대체연료는 제외한다)을 말한다.\n가. 석유제품에 다른 석유제품(등급이 다른 석유제품을 포함한다)을 혼합하는 방법\n나. 석유제품에 석유화학제품(석유로부터 물리ㆍ화학적 공정을 거쳐 제조되는 제품 중 석유제품을 제외한 유기화학제품으로서 산업통상부령으로 정하는 것을 말한다. 이하 같다)을 혼합하는 방법\n다. 석유화학제품에 다른 석유화학제품을 혼합하는 방법\n라. 석유제품이나 석유화학제품에 탄소와 수소가 들어 있는 물질을 혼합하는 방법"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«석유대체연료» : LegalTerm .petroleum :=
  ⟨"석유대체연료", "제2조제11호", "“석유대체연료”란 석유제품 연소 설비의 근본적인 구조 변경 없이 석유제품을 대체하거나 석유제품에 혼합하여 사용할 수 있는 연료(석탄과 천연가스는 제외한다)로서 바이오연료(생물유기체를 변환시켜 생산한 연료를 말한다), 재생합성연료(수소와 재생탄소를 합성하여 생산한 연료를 말한다) 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«석유대체연료 제조ㆍ수출입업» : LegalTerm .petroleum :=
  ⟨"석유대체연료 제조ㆍ수출입업", "제2조제12호", "“석유대체연료 제조ㆍ수출입업”이란 석유대체연료를 제조하거나 수출ㆍ수입하는 사업을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«석유대체연료 판매업» : LegalTerm .petroleum :=
  ⟨"석유대체연료 판매업", "제2조제13호", "“석유대체연료 판매업”이란 석유대체연료 판매를 업으로 하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«석유대체연료 제조ㆍ수출입업자» : LegalTerm .petroleum :=
  ⟨"석유대체연료 제조ㆍ수출입업자", "제2조제14호", "“석유대체연료 제조ㆍ수출입업자”란 제32조에 따라 등록(등록이 면제되는 경우를 포함한다)을 하고 석유대체연료 제조ㆍ수출입업을 하는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«석유대체연료 판매업자» : LegalTerm .petroleum :=
  ⟨"석유대체연료 판매업자", "제2조제15호", "“석유대체연료 판매업자”란 제33조에 따라 등록을 하고 석유대체연료 판매업을 하는 자를 말한다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .petroleum :=
  ⟨"공제조합", "제12조의2제1항", .optional, "석유판매업자 중 대통령령으로 정하는 자는 상호협동과 자주적인 경제활동 및 경제적 지위향상을 도모하는 데 필요한 보증과 융자 등을 위하여 산업통상부장관의 인가를 받아 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

/-- 제25조의2제1항. 설치 선언. -/
def «설치».«한국석유관리원» : Institution .petroleum :=
  ⟨"한국석유관리원", "제25조의2제1항", .required, "석유 및 석유대체연료의 유통ㆍ품질관리사업과 탄소중립화에 기여하는 사업 등을 효율적이고 체계적으로 추진하기 위하여 한국석유관리원을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조의2제4항. 한국석유관리원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제25조의8. 한국석유관리원 이외의 자가 한국석유관리원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제41조의3제4항. 자료의 요청. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 석유 수급 상황에 관한 예측 중 ‘매년’의 주기. -/
abbrev annual3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 석유정제업의 등록 등 중 ‘7일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제1항. 석유정제업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 석유정제업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 석유판매업의 등록 등 중 ‘7일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15

/-- 제13조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제4호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제5호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제2항제4호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p2i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제2항제5호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p2i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제3항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제3항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제3항제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p3i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제3항제4호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제4항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조제4항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제4항제5호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p4i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제4항제6호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p4i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제14조제1항. 과징금 중 ‘20억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제14조의2제1항. 가짜석유제품 제조 등에 대한 게시문 부착 중 ‘2회 이상’. -/
abbrev bound14s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조제2항. 석유비축계획 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제17조제1항. 석유비축의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제4항. 품질검사 중 각 호의 결합(모두). -/
abbrev allItems25p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조제4항제3호. 품질검사 중 ‘2년 이내’. -/
abbrev bound25p4i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제5항. 품질검사 중 각 호의 결합(모두). -/
abbrev allItems25p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조제5항제2호. 품질검사 중 ‘2년 이내’. -/
abbrev bound25p5i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조의4. 임원 중 ‘9명 이내’. -/
abbrev bound25s4 (people : Nat) : Prop :=
  people ≤ 9

/-- 제28조제1항. 품질검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항. 품질검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항제3호. 품질검사기관의 지정취소 등 중 ‘6개월 이상’. -/
abbrev bound28p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제28조제2항. 품질검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제2항. 품질검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound28p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item1s2 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제34조. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound34 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제6호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound34i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제7호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound34i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제35조제1항. 과징금 중 ‘5억원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제38조의4제1항. 비밀유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제39조제4항. 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2. 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의3제1항. 자료의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의3제3항. 자료의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의3제4항. 자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item3 item5 item6 : Prop) : Prop :=
  item3 ∨ item5 ∨ item6

/-- 제44조. 벌칙 중 ‘5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제44조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound44s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조의2. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount44s2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제45조. 벌칙 중 ‘3년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound45s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조의2. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount45s2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제46조. 벌칙 중 ‘2년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제49조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Petroleum
