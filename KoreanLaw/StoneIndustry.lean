import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석재산업 진흥에 관한 법률 -/

namespace KoreanLaw.StoneIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석재» : LegalTerm .stoneIndustry :=
  ⟨"석재", "제2조제1호", "“석재(石材)”란 건축용, 공예용, 조경용, 쇄골재용(碎骨材用) 및 토목용으로 사용하기 위한 암석(채취 또는 가공된 것을 포함한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석재산업» : LegalTerm .stoneIndustry :=
  ⟨"석재산업", "제2조제2호", "“석재산업”이란 석재의 채취ㆍ가공ㆍ유통ㆍ판매ㆍ수출입과 석재를 활용한 전시ㆍ체험ㆍ연구ㆍ관광 및 그 밖에 석재와 관련된 재화나 용역을 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«석재사업자» : LegalTerm .stoneIndustry :=
  ⟨"석재사업자", "제2조제3호", "“석재사업자”란 석재산업을 영위하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전통 석재제품» : LegalTerm .stoneIndustry :=
  ⟨"전통 석재제품", "제2조제4호", "“전통 석재제품”이란 국산 석재를 주재료로 하여 전통적인 원리에 따라 제조ㆍ가공되어 우리 고유의 석재기술을 계승ㆍ발전하는 제품을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제25조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제24조제2항에 따라 산림청장등으로부터 위탁받은 업무에 종사하는 한국임업진흥원 및 한국산림토석협회 등의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제27조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제26조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제3항. 종합계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 종합계획 등의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조. 우수사업자 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2호. 우수사업자 인증의 취소 중 ‘3회 이상’. -/
abbrev bound15i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제16조제5항. 전통 석재제품 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 자료 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조. 벌칙 중 ‘1년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.StoneIndustry
