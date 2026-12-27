import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정보통신산업 진흥법 -/

namespace KoreanLaw.DigitalIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보통신» : LegalTerm .digitalIndustry :=
  ⟨"정보통신", "제2조제1호", "“정보통신”이란 정보의 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신ㆍ수신 및 그 활용과 관련되는 기기(器機)ㆍ기술ㆍ서비스 등 정보화를 촉진하기 위한 일련의 활동과 수단을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정보통신산업» : LegalTerm .digitalIndustry :=
  ⟨"정보통신산업", "제2조제2호", "“정보통신산업”이란 정보통신과 관련한 제품(이하 “정보통신제품”이라 한다)을 개발ㆍ제조ㆍ생산 또는 유통하거나 이에 관련한 서비스(이하 “정보통신 관련 서비스”라 한다)를 제공하는 산업으로서 다음 각 목의 산업을 말한다. 다만, 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제2호에 따른 정보통신서비스를 제공하는 산업은 제외한다.\n가. 컴퓨터 및 정보통신기기와 관련한 산업\n나. 「소프트웨어 진흥법」 제2조제2호에 따른 소프트웨어산업\n다. 「전자문서 및 전자거래 기본법」 제2조제1호 및 제5호에 따른 전자문서 및 전자거래와 관련한 산업\n라. 「산업발전법」 제8조제2항에 따른 지식서비스산업 중 대통령령으로 정하는 정보통신과 관련된 산업\n마. 「이러닝(전자학습)산업 발전 및 이러닝 활용 촉진에 관한 법률」 제2조제3호에 따른 이러닝산업\n바. 「정보보호산업의 진흥에 관한 법률」 제2조제1항제2호에 따른 정보보호산업\n사. 그 밖에 정보통신을 활용하여 부가가치를 창출하는 산업으로서 대통령령으로 정하는 산업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정보통신기업» : LegalTerm .digitalIndustry :=
  ⟨"정보통신기업", "제2조제3호", "“정보통신기업”이란 정보통신제품을 개발ㆍ제조ㆍ생산 또는 유통하거나 정보통신 관련 서비스를 제공하는 사업을 행하는 기업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정보통신망» : LegalTerm .digitalIndustry :=
  ⟨"정보통신망", "제2조제4호", "“정보통신망”이란 「전기통신기본법」 제2조제2호에 따른 전기통신설비를 이용하거나 전기통신설비와 컴퓨터 및 컴퓨터의 이용기술을 활용하여 정보를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신 또는 수신하는 정보통신체제를 말한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«정보통신산업진흥원» : Institution .digitalIndustry :=
  ⟨"정보통신산업진흥원", "제26조제1항", .required, "정보통신산업을 효율적으로 지원하기 위하여 정보통신산업진흥원(이하 “산업진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 정보통신산업진흥원이 아닌 자의 동일ㆍ유사 명칭 사용 금지. -/
abbrev nameProtection (isAgency sameName similarName : Prop) : Prop :=
  ¬isAgency → ¬sameName ∧ ¬similarName

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정보통신기술진흥 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 연구개발부담금의 부과ㆍ징수 등 중 ‘100분의 1 이내’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제43조제4항. 연구개발부담금의 부과ㆍ징수 등 중 ‘15일 이상’. -/
abbrev bound43p4 (days : Nat) : Prop :=
  days ≥ 15

/-- 제43조제4항. 연구개발부담금의 부과ㆍ징수 등 중 ‘100분의 80 이내’. -/
abbrev ratio43p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 80 * base

/-- 제44조제1항. 기금의 용도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제46조제1항. 정보통신산업의 진흥에 관한 연차보고 중 ‘매년’의 주기. -/
abbrev annual46p1 (years : Nat) : Prop :=
  years = 1

/-- 제46조제2항. 정보통신산업의 진흥에 관한 연차보고 중 각 호의 결합(모두). -/
abbrev allItems46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제50조. 벌칙 중 ‘3년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DigitalIndustry
