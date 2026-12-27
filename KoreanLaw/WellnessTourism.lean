import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 치유관광산업 육성에 관한 법률 -/

namespace KoreanLaw.WellnessTourism

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«치유관광» : LegalTerm .wellnessTourism :=
  ⟨"치유관광", "제2조제1호", "\"치유관광\"이란 치유관광자원을 활용하여 건강의 회복과 증진을 도모하고, 삶의 질 향상을 추구하는 관광 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«치유관광자원» : LegalTerm .wellnessTourism :=
  ⟨"치유관광자원", "제2조제2호", "\"치유관광자원\"이란 경관, 온천, 음식, 맨발걷기길 등 치유관광에 활용될 수 있는 유형 또는 무형의 자원으로서 대통령령으로 정하는 자원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«치유관광시설» : LegalTerm .wellnessTourism :=
  ⟨"치유관광시설", "제2조제3호", "\"치유관광시설\"이란 치유관광에 활용되는 시설과 그 부대시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«치유관광산업» : LegalTerm .wellnessTourism :=
  ⟨"치유관광산업", "제2조제4호", "\"치유관광산업\"이란 치유관광의 육성과 진흥을 위하여 치유관광자원과 치유관광시설을 이용하여 사회적 또는 경제적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«치유관광서비스» : LegalTerm .wellnessTourism :=
  ⟨"치유관광서비스", "제2조제5호", "\"치유관광서비스\"란 치유관광자원과 치유관광시설을 기반으로 하여 제공하는 서비스를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«치유관광사업» : LegalTerm .wellnessTourism :=
  ⟨"치유관광사업", "제2조제6호", "\"치유관광사업\"이란 관광객을 위하여 치유관광서비스를 제공하거나 치유관광시설을 갖추어 이를 이용하게 하는 업(業)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«치유관광사업자» : LegalTerm .wellnessTourism :=
  ⟨"치유관광사업자", "제2조제7호", "\"치유관광사업자\"란 치유관광사업을 하기 위하여 제8조에 따라 등록한 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«치유관광산업지구» : LegalTerm .wellnessTourism :=
  ⟨"치유관광산업지구", "제2조제8호", "\"치유관광산업지구\"란 치유관광자원, 치유관광시설 및 치유관광서비스를 상호 연계하거나 융복합을 촉진함으로써 특화된 치유관광산업을 육성할 필요가 있다고 인정되는 지역으로서 제19조에 따라 지정ㆍ고시된 지역을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 치유관광산업 육성 기본계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제25조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제24조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 치유관광산업 육성 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 치유관광산업 육성 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 치유관광산업 육성 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 치유관광산업 육성 시행계획의 수립ㆍ시행 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 등록 취소 등 중 ‘3개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제2항. 치유관광사업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 치유관광사업자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제5항. 치유관광산업 전문지원기관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제5항. 치유관광산업 전문지원기관 등 중 ‘6개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항제2호. 치유관광산업 전문지원기관 등 중 ‘1년 이상’. -/
abbrev bound15p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제2항. 전문인력의 양성 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제17조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제4항제2호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound17p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제3항. 치유관광산업지구 지정 등 중 각 호의 결합(모두). -/
abbrev allItems19p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제20조제1항. 치유관광산업지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WellnessTourism
