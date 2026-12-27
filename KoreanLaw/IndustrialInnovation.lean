import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업기술혁신 촉진법 -/

namespace KoreanLaw.IndustrialInnovation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업기술» : LegalTerm .industrialInnovation :=
  ⟨"산업기술", "제2조제1호", "“산업기술”이란 「산업발전법」 제2조에 따른 산업, 「광업법」 제3조제2호에 따른 광업, 「에너지법」 제2조제1호에 따른 에너지와 관련한 산업과 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지와 관련한 산업, 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호 및 제11호에 따른 연료전지등에 활용되는 에너지 및 수소에너지와 관련한 산업의 발전에 관련된 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업기술혁신» : LegalTerm .industrialInnovation :=
  ⟨"산업기술혁신", "제2조제2호", "“산업기술혁신” 이란 산업기술과 관련하여 기술혁신주체가 기술혁신 자원을 활용하여 기술혁신[제품 및 서비스를 기획ㆍ디자인ㆍ개발ㆍ개량하는 제품ㆍ서비스혁신과 제품ㆍ서비스생산의 과정ㆍ관리 및 관련 장비 등을 효율화하는 공정혁신(工程革新)을 포함한다]활동을 수행하고, 그 성과물을 사업화함으로써 새로운 부가가치를 창출하여 나가는 일련의 과정을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기술혁신주체» : LegalTerm .industrialInnovation :=
  ⟨"기술혁신주체", "제2조제3호", "“기술혁신주체” 란 산업기술혁신을 수행하는 기업ㆍ대학 및 연구기관 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기술혁신자원» : LegalTerm .industrialInnovation :=
  ⟨"기술혁신자원", "제2조제4호", "“기술혁신자원” 이란 산업기술혁신에 필요한 산업기술인력, 연구장비ㆍ시설, 지식재산권 및 기술ㆍ산업정보 등 유형ㆍ무형의 자산을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대학» : LegalTerm .industrialInnovation :=
  ⟨"대학", "제2조제5호", "“대학” 이란 「고등교육법」 제2조에 따른 대학ㆍ산업대학ㆍ전문대학 또는 기술대학을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .industrialInnovation :=
  ⟨"연구기관", "제2조제6호", "“연구기관” 이란 국공립연구기관, 「특정연구기관육성법」의 적용을 받는 연구기관, 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조제1호에 따른 과학기술분야 정부출연연구기관, 제42조에 따른 전문생산기술연구소 및 「민법」 또는 다른 법률에 따라 설립된 산업기술 분야의 법인인 연구기관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산업기술혁신사업» : LegalTerm .industrialInnovation :=
  ⟨"산업기술혁신사업", "제2조제7호", "“산업기술혁신사업” 이란 제11조에 따른 산업기술개발사업, 제15조제2항에 따른 개발기술사업화촉진사업, 제19조에 따른 산업기술기반조성사업, 제27조에 따른 국제산업기술협력사업, 그 밖에 산업기술혁신을 촉진하기 위하여 정부 및 기술혁신주체 등이 참여하여 추진하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기술혁신성과물» : LegalTerm .industrialInnovation :=
  ⟨"기술혁신성과물", "제2조제8호", "“기술혁신성과물” 이란 산업기술혁신의 과정에서 얻어지거나 결과로 도출되는 제품[시제품(試製品)과 시작품(試作品)을 포함한다], 연구장비 및 시설, 연구노트 등 유형적 성과와 기술데이터, 지식재산권, 연구보고서의 판권 등 무형적 성과를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«사업화» : LegalTerm .industrialInnovation :=
  ⟨"사업화", "제2조제9호", "“사업화” 란 개발된 기술을 이용하여 제품ㆍ서비스의 개발ㆍ생산 및 판매를 수행하거나 그 과정의 관련 기술의 향상에 적용하는 것을 말한다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«전략기획단» : Institution .industrialInnovation :=
  ⟨"전략기획단", "제6조제3항", .required, "제1항 각 호의 업무를 전문적으로 지원하기 위하여 제38조에 따른 한국산업기술진흥원에 전략기획단을 둔다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«한국산업기술진흥원» : Institution .industrialInnovation :=
  ⟨"한국산업기술진흥원", "제38조제1항", .required, "산업기술혁신을 촉진하기 위한 사업을 효율적이고 체계적으로 추진하고 산업기술혁신 관련 정책의 개발을 지원하기 위하여 한국산업기술진흥원(이하 “기술진흥원”이라 한다)을 설립한다."⟩

/-- 제39조제1항. 설치 선언. -/
def «설치».«한국산업기술기획평가원» : Institution .industrialInnovation :=
  ⟨"한국산업기술기획평가원", "제39조제1항", .required, "산업기술혁신사업의 과제기획ㆍ관리 및 평가 등을 효율적으로 지원하기 위하여 한국산업기술기획평가원(이하 “기획평가원”이라 한다)을 설립한다."⟩

/-- 제39조의2제1항. 설치 선언. -/
def «설치».«한국세라믹기술원» : Institution .industrialInnovation :=
  ⟨"한국세라믹기술원", "제39조의2제1항", .required, "세라믹 연구개발, 시험ㆍ분석ㆍ평가, 기술지원 및 세라믹산업 정책지원 등을 위하여 한국세라믹기술원(이하 “세라믹기술원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 산업기술혁신계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8

/-- 제6조제4항. 혁신계획 등의 추진체계 중 ‘7명 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 7

/-- 제6조제5항. 혁신계획 등의 추진체계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제5항제1호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제5항제2호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제5항제3호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2항. 산업기술혁신을 위한 재원의 확충 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 산업기술혁신을 위한 재원의 확충 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제1항. 국가연구개발사업의 참여제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제11조의3제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound11s3p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제11조의3제2항. 제재부가금의 부과ㆍ징수 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의5제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2제4항. 공공구매책임자의 지정 등 중 ‘1개월 이내’. -/
abbrev bound17s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제37조의4제2항. 산업기술혁신계정의 재원과 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제37조의5제2항. 특정물질사용합리화계정의 재원과 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제8항. 전문생산기술연구소의 설립 및 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p8 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제8항제7호. 전문생산기술연구소의 설립 및 지원 등 중 ‘6개월 이내’. -/
abbrev bound42p8i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제8항제7호. 전문생산기술연구소의 설립 및 지원 등 중 ‘1년 이상’. -/
abbrev bound42p8i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.IndustrialInnovation
