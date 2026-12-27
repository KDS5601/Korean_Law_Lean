import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양치유자원의 관리 및 활용에 관한 법률 -/

namespace KoreanLaw.MarineHealing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양치유» : LegalTerm .marineHealing :=
  ⟨"해양치유", "제2조제1호", "“해양치유”란 해양치유자원을 활용하여 체질 개선, 면역력 향상, 항노화 등 국민의 건강을 증진시키기 위한 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양치유자원» : LegalTerm .marineHealing :=
  ⟨"해양치유자원", "제2조제2호", "“해양치유자원”이란 갯벌, 소금, 해양심층수, 해조류, 해양경관, 해양기후 등 해양치유에 활용될 수 있는 해양자원을 말한다"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양치유시설» : LegalTerm .marineHealing :=
  ⟨"해양치유시설", "제2조제3호", "“해양치유시설”이란 해양과 연안 등에서 해양치유에 지속적으로 활용되는 시설과 그 부대시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양치유지구» : LegalTerm .marineHealing :=
  ⟨"해양치유지구", "제2조제4호", "“해양치유지구”란 해양치유자원을 갖추고 국민에게 해양치유서비스를 효과적으로 제공하기 위하여 제9조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양치유서비스» : LegalTerm .marineHealing :=
  ⟨"해양치유서비스", "제2조제5호", "“해양치유서비스”란 해양치유자원과 해양치유시설을 기반으로 하여 제공하는 서비스를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 해양치유자원 관리ㆍ활용 기본계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제34조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제33조제2항에 따라 해양수산부장관이 위탁한 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제36조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제35조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 해양치유자원 관리ㆍ활용 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 해양치유자원 관리ㆍ활용 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제5항. 해양치유자원 관리ㆍ활용 기본계획의 수립ㆍ시행 중 ‘30일 이내’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 해양치유자원의 조사 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 해양치유자원 정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 해양치유지구의 지정ㆍ변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 해양치유지구의 지정ㆍ변경 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 해양치유지구의 지정ㆍ변경 고시 중 ‘14일 이상’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제12조제1항. 해양치유지구의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항제1호. 해양치유지구의 해제 중 ‘3년 이내’. -/
abbrev bound12p1i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제2항. 해양치유지구 조성계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제14조제4항. 해양치유지구 조성계획의 수립 중 ‘30일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 조성계획의 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항제2호. 조성계획의 승인 취소 중 ‘2년 이내’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항제2호. 조성계획의 승인 취소 중 ‘1년 이상’. -/
abbrev bound16p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제3항. 실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제18조제3항. 인가ㆍ허가등의 의제 중 ‘30일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조. 부담금 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 해양치유관리단의 설립ㆍ지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2호. 해양치유관리단의 설립ㆍ지정 취소 등 중 ‘1년 이상’. -/
abbrev bound23i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 벌칙 중 ‘2년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제37조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MarineHealing
