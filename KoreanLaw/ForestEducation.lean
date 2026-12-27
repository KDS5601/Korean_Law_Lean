import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림교육의 활성화에 관한 법률 -/

namespace KoreanLaw.ForestEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림교육» : LegalTerm .forestEducation :=
  ⟨"산림교육", "제2조제1호", "“산림교육”이란 산림의 다양한 기능을 체계적으로 체험ㆍ탐방ㆍ학습함으로써 산림의 중요성을 이해하고 산림에 대한 지식을 습득하며 올바른 가치관을 가지도록 하는 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산림교육전문가» : LegalTerm .forestEducation :=
  ⟨"산림교육전문가", "제2조제2호", "“산림교육전문가”란 산림교육전문가 양성기관에서 산림교육 전문과정을 이수한 사람으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 숲해설가: 국민이 산림문화ㆍ휴양(「산림문화ㆍ휴양에 관한 법률」 제2조제1호의 산림문화ㆍ휴양을 말한다)에 관한 활동을 통하여 산림에 대한 지식을 습득하고 올바른 가치관을 가질 수 있도록 해설하거나 지도ㆍ교육하는 사람\n나. 유아숲지도사: 유아(「유아교육법」 제2조제1호의 유아를 말한다. 이하 같다)가 산림교육을 통하여 정서를 함양하고 전인적(全人的) 성장을 할 수 있도록 지도ㆍ교육하는 사람\n다. 숲길등산지도사: 국민이 안전하고 쾌적하게 등산 또는 트레킹(길을 걸으면서 지역의 역사ㆍ문화를 체험하고 경관을 즐기며 건강을 증진하는 활동을 말한다)을 할 수 있도록 해설하거나 지도ㆍ교육하는 사람"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산림교육전문가 양성기관» : LegalTerm .forestEducation :=
  ⟨"산림교육전문가 양성기관", "제2조제3호", "“산림교육전문가 양성기관”이란 산림교육전문가를 양성하기 위하여 제7조제1항에 따라 지정된 기관 또는 단체를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«산림교육심의위원회» : Institution .forestEducation :=
  ⟨"산림교육심의위원회", "제6조제1항", .required, "산림교육에 관한 다음 각 호의 사항을 심의하기 위하여 산림청장 소속으로 산림교육심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 종합계획의 수립에 관한 사항\n2. 산림교육의 활성화 및 지원에 관한 사항\n3. 산림교육전문가 양성기관의 지정에 관한 사항\n4. 산림교육프로그램의 인증에 관한 사항\n5. 산림교육센터의 설치 및 지정에 관한 사항\n6. 그 밖에 산림교육의 활성화를 위하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 산림교육종합계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제16조제2항. 한국숲사랑청소년단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제19조. 숲해설가, 유아숲지도사, 숲길등산지도사 및 한국숲사랑청소년단 이외의 자가 숲해설가, 유아숲지도사, 숲길등산지도사 및 한국숲사랑청소년단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제23조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제22조제2항에 따라 위탁받은 업무에 종사하는 관련 법인 또는 단체의 임원과 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제25조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제24조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 산림교육종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제6항. 산림교육종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4p6 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 실태조사 및 정보체계의 구축ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 산림교육심의위원회의 설치ㆍ운영 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제2항. 산림교육전문가 양성기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 산림교육전문가 양성기관의 지정 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3항. 산림교육전문가 양성기관의 지정 및 취소 등 중 ‘1년 이내’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 인증의 변경 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제2항. 산림교육전문가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 산림교육전문가 중 ‘3년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조. 산림교육전문가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 등록ㆍ지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항제2호. 등록ㆍ지정의 취소 등 중 ‘1년 이상’. -/
abbrev bound14p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제2항. 등록ㆍ지정의 취소 등 중 ‘2년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제2항. 시정ㆍ운영정지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조. 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제2항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.ForestEducation
