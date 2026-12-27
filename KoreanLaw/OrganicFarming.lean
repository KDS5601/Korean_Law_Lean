import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 친환경농어업 육성 및 유기식품 등의 관리ㆍ지원에 관한 법률 -/

namespace KoreanLaw.OrganicFarming

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«친환경농어업» : LegalTerm .organicFarming :=
  ⟨"친환경농어업", "제2조제1호", "“친환경농어업”이란 생물의 다양성을 증진하고, 토양에서의 생물적 순환과 활동을 촉진하며, 농어업생태계를 건강하게 보전하기 위하여 합성농약, 화학비료, 항생제 및 항균제 등 화학자재를 사용하지 아니하거나 사용을 최소화한 건강한 환경에서 농산물ㆍ수산물ㆍ축산물ㆍ임산물(이하 “농수산물”이라 한다)을 생산하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«친환경농수산물» : LegalTerm .organicFarming :=
  ⟨"친환경농수산물", "제2조제2호", "“친환경농수산물”이란 친환경농어업을 통하여 얻는 것으로 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 유기농수산물\n나. 무농약농산물\n다. 무항생제수산물 및 활성처리제 비사용 수산물(이하 “무항생제수산물등”이라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유기» : LegalTerm .organicFarming :=
  ⟨"유기", "제2조제3호", "“유기”(Organic)란 생물의 다양성을 증진하고, 토양의 비옥도를 유지하여 환경을 건강하게 보전하기 위하여 허용물질을 최소한으로 사용하고, 제19조제2항의 인증기준에 따라 유기식품 및 비식용유기가공품(이하 “유기식품등”이라 한다)을 생산, 제조ㆍ가공 또는 취급하는 일련의 활동과 그 과정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«유기식품» : LegalTerm .organicFarming :=
  ⟨"유기식품", "제2조제4호", "“유기식품”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제7호의 식품과 「수산식품산업의 육성 및 지원에 관한 법률」 제2조제3호의 수산식품 중에서 유기적인 방법으로 생산된 유기농수산물과 유기가공식품(유기농수산물을 원료 또는 재료로 하여 제조ㆍ가공ㆍ유통되는 식품 및 수산식품을 말한다. 이하 같다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«비식용유기가공품» : LegalTerm .organicFarming :=
  ⟨"비식용유기가공품", "제2조제5호", "“비식용유기가공품”이란 사람이 직접 섭취하지 아니하는 방법으로 사용하거나 소비하기 위하여 유기농수산물을 원료 또는 재료로 사용하여 유기적인 방법으로 생산, 제조ㆍ가공 또는 취급되는 가공품을 말한다. 다만, 「식품위생법」에 따른 기구, 용기ㆍ포장, 「약사법」에 따른 의약외품 및 「화장품법」에 따른 화장품은 제외한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«무농약원료가공식품» : LegalTerm .organicFarming :=
  ⟨"무농약원료가공식품", "제2조제5호의2", "“무농약원료가공식품”이란 무농약농산물을 원료 또는 재료로 하거나 유기식품과 무농약농산물을 혼합하여 제조ㆍ가공ㆍ유통되는 식품을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«유기농어업자재» : LegalTerm .organicFarming :=
  ⟨"유기농어업자재", "제2조제6호", "“유기농어업자재”란 유기농수산물을 생산, 제조ㆍ가공 또는 취급하는 과정에서 사용할 수 있는 허용물질을 원료 또는 재료로 하여 만든 제품을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«허용물질» : LegalTerm .organicFarming :=
  ⟨"허용물질", "제2조제7호", "“허용물질”이란 유기식품등, 무농약농산물ㆍ무농약원료가공식품 및 무항생제수산물등 또는 유기농어업자재를 생산, 제조ㆍ가공 또는 취급하는 모든 과정에서 사용 가능한 것으로서 농림축산식품부령 또는 해양수산부령으로 정하는 물질을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«취급» : LegalTerm .organicFarming :=
  ⟨"취급", "제2조제8호", "“취급”이란 농수산물, 식품, 비식용가공품 또는 농어업용자재를 저장, 포장[소분(小分) 및 재포장을 포함한다. 이하 같다], 운송, 수입 또는 판매하는 활동을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .organicFarming :=
  ⟨"사업자", "제2조제9호", "“사업자”란 친환경농수산물, 유기식품등ㆍ무농약원료가공식품 또는 유기농어업자재를 생산, 제조ㆍ가공하거나 취급하는 것을 업(業)으로 하는 개인 또는 법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조제1항. 공시일부터 공시 유효기간. -/
abbrev duration (years : Nat) : Prop :=
  years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 흙의 날 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 친환경농어업 육성계획 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 친환경농어업 육성계획 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제14조의2제1항. 교육훈련기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의2제1항. 교육훈련기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound14s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의2제1항제2호. 교육훈련기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound14s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제2항. 유기식품등의 인증 신청 및 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제20조제2항제1호. 유기식품등의 인증 신청 및 심사 등 중 ‘3회 이상’. -/
abbrev bound20p2i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제23조의2제3항. 수입 유기식품등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의2제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제1항. 과징금 중 ‘2회 이상’. -/
abbrev bound24s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제24조의2제1항. 과징금 중 ‘100분의 50 이내’. -/
abbrev ratio24s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제26조의2제3항. 인증심사원 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조의2제3항. 인증심사원 중 ‘6개월 이내’. -/
abbrev bound26s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조의3. 인증기관 임직원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의3제3호. 인증기관 임직원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount26s3i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제29조제1항. 인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제29조제1항. 인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항제1호의2. 인증기관의 지정취소 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount29p1i1s2 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제29조제1항제4호. 인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound29p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제30조제1항. 인증 등에 관한 부정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제31조제1항. 인증품등 및 인증사업자등의 사후관리 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제7항제1호. 인증품등 및 인증사업자등의 사후관리 중 ‘1년 이내’. -/
abbrev bound31p7i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제7항제2호. 인증품등 및 인증사업자등의 사후관리 중 ‘1년 이내’. -/
abbrev bound31p7i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제2항. 인증기관에 대한 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 인증기관 등의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제3항. 인증기관 등의 승계 중 ‘1개월 이내’. -/
abbrev bound33p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제41조제5항. 유기농어업자재 시험연구기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제5항. 유기농어업자재 시험연구기관의 지정 중 ‘6개월 이내’. -/
abbrev bound41p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조제5항제4호. 유기농어업자재 시험연구기관의 지정 중 ‘1년 이내’. -/
abbrev bound41p5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제5항제4호. 유기농어업자재 시험연구기관의 지정 중 ‘2년 이상’. -/
abbrev bound41p5i4n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제43조제1항. 공시의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항. 공시기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제47조제1항. 공시기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제1항제4호. 공시기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound47p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조. 공시에 관한 부정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제49조제1항. 유기농어업자재 및 공시사업자등의 사후관리 중 ‘매년’의 주기. -/
abbrev annual49p1 (years : Nat) : Prop :=
  years = 1

/-- 제50조제2항. 공시기관의 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 공시기관 등의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제3항. 공시기관 등의 승계 중 ‘1개월 이내’. -/
abbrev bound51p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제54조제2항. 인증제도 활성화 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제2항. 우선구매 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제57조제1항. 청문 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조. 벌칙 적용 시의 공무원 의제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제60조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제60조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound60p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제60조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제61조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare61 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제62조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제62조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제62조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제62조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OrganicFarming
