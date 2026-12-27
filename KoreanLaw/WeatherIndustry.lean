import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기상산업진흥법 -/

namespace KoreanLaw.WeatherIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기상산업» : LegalTerm .weatherIndustry :=
  ⟨"기상산업", "제2조제1호", "“기상산업”이란 기상 관련 상품을 제조ㆍ공급하거나 용역을 공급하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기상예보» : LegalTerm .weatherIndustry :=
  ⟨"기상예보", "제2조제2호", "“기상예보”란 기상현상에 관하여 관측된 결과를 바탕으로 미래의 기상상태를 예상하여 제공하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기상감정» : LegalTerm .weatherIndustry :=
  ⟨"기상감정", "제2조제3호", "“기상감정(氣象鑑定)”이란 기상현상에 관하여 관측된 결과를 바탕으로 특정 지점의 기상현상을 추정하거나 그 기상현상이 특정 사건에 미친 영향의 정도 등을 판단하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기상예보업» : LegalTerm .weatherIndustry :=
  ⟨"기상예보업", "제2조제4호", "“기상예보업”이란 일반ㆍ특정 수요자를 대상으로 기상예보를 하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기상감정업» : LegalTerm .weatherIndustry :=
  ⟨"기상감정업", "제2조제5호", "“기상감정업”이란 특정 수요자를 대상으로 기상감정을 제공하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기상컨설팅업» : LegalTerm .weatherIndustry :=
  ⟨"기상컨설팅업", "제2조제6호", "“기상컨설팅업”이란 기상정보를 분석ㆍ평가하여 경영활동에 관한 조언을 제공하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기상장비업» : LegalTerm .weatherIndustry :=
  ⟨"기상장비업", "제2조제7호", "“기상장비업”이란 기상측기를 제작ㆍ수입ㆍ설치하거나 수리하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기상예보사» : LegalTerm .weatherIndustry :=
  ⟨"기상예보사", "제2조제8호", "“기상예보사”란 기상예보 업무를 담당하는 사람으로서 제18조에 따라 기상청장으로부터 면허를 받은 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기상감정사» : LegalTerm .weatherIndustry :=
  ⟨"기상감정사", "제2조제9호", "“기상감정사”란 기상감정 업무를 담당하는 사람으로서 제18조에 따라 기상청장으로부터 면허를 받은 사람을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«기상사업자» : LegalTerm .weatherIndustry :=
  ⟨"기상사업자", "제2조제10호", "“기상사업자”란 제6조에 따라 기상예보업, 기상감정업, 기상컨설팅업 또는 기상장비업의 등록을 한 자를 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«한국기상산업기술원» : Institution .weatherIndustry :=
  ⟨"한국기상산업기술원", "제17조제1항", .required, "기상산업의 지원ㆍ육성, 기상기술의 개발ㆍ지원과 기상정보의 활용 촉진을 위하여 한국기상산업기술원(이하 “기술원”이라 한다)을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 기상사업자 변경등록과 부령상 경미한 변경의 기상청장 신고. -/
abbrev amendment (intendsChange minor amendedRegistration notified : Prop) : Prop :=
  (intendsChange ∧ ¬minor → amendedRegistration) ∧ (intendsChange ∧ minor → notified)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기상산업진흥 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기상산업진흥 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제8조제1항. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제1항제3호. 등록의 취소 등 중 ‘3회 이상’. -/
abbrev bound8p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제8조제1항제6호. 등록의 취소 등 중 ‘2개월 이내’. -/
abbrev bound8p1i6 (months : Nat) : Prop :=
  months ≤ 2

/-- 제11조의2제2항. 해외진출 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 기상정보지원기관의 지정 등 중 ‘2개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제16조제2항. 기상정보지원기관의 지정 등 중 ‘3회 이상’. -/
abbrev bound16p2n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제1항. 기상예보사 등의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항제2호. 기상예보사 등의 면허 중 ‘2년 이상’. -/
abbrev bound18p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제18조제3항. 기상예보사 등의 면허 중 ‘1년 이내’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조. 기상예보사 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제20조제1항. 면허의 취소ㆍ정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.WeatherIndustry
