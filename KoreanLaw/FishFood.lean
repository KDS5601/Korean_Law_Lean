import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산식품산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.FishFood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산업» : LegalTerm .fishFood :=
  ⟨"수산업", "제2조제1호", "“수산업”이란 「수산업ㆍ어촌 발전 기본법」 제3조제1호의 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산물» : LegalTerm .fishFood :=
  ⟨"수산물", "제2조제2호", "“수산물”이란 「수산업ㆍ어촌 발전 기본법」 제3조제7호의 수산업 활동으로 생산되는 산물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산식품» : LegalTerm .fishFood :=
  ⟨"수산식품", "제2조제3호", "“수산식품”이란 사람이 직접 먹거나 마실 수 있는 수산물 또는 수산물을 주원료 또는 주재료로 하는 모든 음식물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수산식품산업» : LegalTerm .fishFood :=
  ⟨"수산식품산업", "제2조제4호", "“수산식품산업”이란 수산식품을 생산ㆍ가공ㆍ제조ㆍ조리ㆍ포장ㆍ보관ㆍ수송 또는 판매하는 산업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기능성» : LegalTerm .fishFood :=
  ⟨"기능성", "제2조제5호", "“기능성”이란 「건강기능식품에 관한 법률」 제3조제2호에 따른 기능성을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수산식품사업자» : LegalTerm .fishFood :=
  ⟨"수산식품사업자", "제2조제6호", "“수산식품사업자”란 수산식품산업을 영위하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수산전통식품» : LegalTerm .fishFood :=
  ⟨"수산전통식품", "제2조제7호", "“수산전통식품”이란 국산 수산물을 주원료 또는 주재료로 하여 예로부터 전승되는 원리에 따라 제조ㆍ가공ㆍ조리되어 우리 고유의 맛ㆍ향 및 색을 내는 수산식품을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«대한민국수산식품명인» : LegalTerm .fishFood :=
  ⟨"대한민국수산식품명인", "제2조제8호", "“대한민국수산식품명인”이란 수산식품의 제조ㆍ가공 및 조리 등 수산식품 분야에서 우리 수산식품의 계승ㆍ발전을 위하여 종사해 온 사람으로서 제25조제1항에 따라 지정된 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수산식품클러스터» : LegalTerm .fishFood :=
  ⟨"수산식품클러스터", "제2조제9호", "“수산식품클러스터”란 수산식품산업과 관련 있는 기업, 연구소, 대학 및 기업지원시설을 일정 지역에 집중시켜 상호연계를 통한 상승효과를 만들어 내기 위하여 형성한 집합체를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«우수수산식품등인증» : LegalTerm .fishFood :=
  ⟨"우수수산식품등인증", "제2조제10호", "“우수수산식품등인증”이란 제27조제1항에 따른 수산식품의 산업표준인증, 제29조제1항에 따른 수산전통식품의 품질인증, 제30조제1항에 따른 수산가공식품 및 음식점등의 원산지인증을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .fishFood :=
  ⟨"사업자단체", "제11조제1항", .optional, "수산식품사업자는 수산식품산업의 발전을 위하여 해양수산부장관의 인가를 받아 사업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 수산식품산업육성 기본계획 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제44조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제46조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제45조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수산식품산업육성 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 수산식품산업육성 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제7항. 수산식품산업육성 기본계획 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제4항. 수산식품산업 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제3항. 수산식품산업 통계의 조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제4항. 수산식품산업 정보분석 전문기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제4항. 수산식품 수출 지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 수산식품클러스터의 지원ㆍ육성 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조제1항. 수산물가공업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 수산물가공업의 정지 등 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제5항. 대한민국수산식품명인의 지정 및 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 대한민국수산식품명인 제품의 사후관리 중 ‘5년마다’. -/
abbrev cycle26p1 (years : Nat) : Prop :=
  years = 5

/-- 제32조제1항. 우수수산식품등인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제1항. 우수수산식품등인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제6호. 우수수산식품등인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound32p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제33조. 부정행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제36조제1항. 우수수산식품등인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제2항. 승계 중 ‘1개월 이내’. -/
abbrev bound37p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제38조. 인증표시가 된 수산식품의 우선구매 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제1항. 청문 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제45조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제47조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FishFood
