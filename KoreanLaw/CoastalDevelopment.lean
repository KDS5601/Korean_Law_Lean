import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동ㆍ서ㆍ남해안 및 내륙권 발전 특별법 -/

namespace KoreanLaw.CoastalDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동ㆍ서ㆍ남해안권» : LegalTerm .coastalDevelopment :=
  ⟨"동ㆍ서ㆍ남해안권", "제2조제1호", "“동ㆍ서ㆍ남해안권(이하 \"해안권\"이라 한다)”이란 동해안ㆍ서해안ㆍ남해안선에 연접한 기초자치단체로서 제5조제3항 및 제6조의 해안권발전종합계획에서 지정한 지역을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«내륙권» : LegalTerm .coastalDevelopment :=
  ⟨"내륙권", "제2조제1호의2", "“내륙권”이란 해안권과는 별도로 지역 경쟁력 향상을 위하여 지방자치단체 간 연계ㆍ협력 사업을 공동으로 추진하는 데 적합한 권역으로서 제5조 및 제6조에 따라 입안ㆍ결정된 내륙권발전종합계획에서 지정한 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해안권 및 내륙권 발전종합계획» : LegalTerm .coastalDevelopment :=
  ⟨"해안권 및 내륙권 발전종합계획", "제2조제2호", "“해안권 및 내륙권 발전종합계획(이하 \"종합계획\"이라 한다)”이란 제1조의 목적을 달성하기 위하여 제5조에 따라 해당 광역시장ㆍ도지사(이하 “시ㆍ도지사”라 한다)가 해안권 및 내륙권별로 공동 입안하여 제6조에 따라 결정된 종합적이며 기본적인 계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개발구역» : LegalTerm .coastalDevelopment :=
  ⟨"개발구역", "제2조제3호", "“개발구역”이란 해안권 또는 내륙권 개발사업을 시행하기 위하여 제7조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«해양관광진흥지구» : LegalTerm .coastalDevelopment :=
  ⟨"해양관광진흥지구", "제2조제3호의2", "“해양관광진흥지구”란 해안경관을 활용한 관광ㆍ휴양거점 육성 및 이에 필요한 민간투자를 활성화하기 위하여 제7조 및 제20조의2에 따라 지정ㆍ고시된 개발구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해안권 또는 내륙권 개발사업» : LegalTerm .coastalDevelopment :=
  ⟨"해안권 또는 내륙권 개발사업", "제2조제4호", "“해안권 또는 내륙권 개발사업(이하 \"개발사업\"이라 한다)”이란 종합계획에 따라 시행되는 사업을 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«내륙권발전공동협의회» : Institution .coastalDevelopment :=
  ⟨"내륙권발전공동협의회", "제22조제1항", .required, "해안권 또는 내륙권 발전에 관한 다음 각 호의 사항을 심의하기 위하여 해안권별로 해안권발전공동협의회를, 내륙권별로 내륙권발전공동협의회를 각각 둔다.\n1. 해안권 또는 내륙권 발전에 관한 주요 정책 개발\n2. 해안권 또는 내륙권 공동개발사업 발굴 및 협의\n3. 그 밖의 해안권 또는 내륙권 공동 발전에 필요한 사항"⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«동ㆍ서ㆍ남해안 및 내륙권 발전기획단» : Institution .coastalDevelopment :=
  ⟨"동ㆍ서ㆍ남해안 및 내륙권 발전기획단", "제23조제1항", .required, "해안권 또는 내륙권 발전과 관련된 업무를 수행하기 위하여 국토교통부장관 소속으로 동ㆍ서ㆍ남해안 및 내륙권 발전기획단(이하 “기획단”이라 한다)을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제38조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제37조, 제37조의2 또는 제37조의3 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 개발구역의 지정 등 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제1항. 개발구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 사업시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제3항. 사업시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항제1호. 사업시행자 등 중 ‘2년 이내’. -/
abbrev bound11p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제2항. 개발계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제16조제1항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio16p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제1항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio16p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제17조제1항. 토지의 직접 사용 중 ‘100분의 30 이상’. -/
abbrev ratio17p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제18조제3항. 국ㆍ공유지의 처분제한 중 ‘90일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제20조의3제1항. 해양관광진흥지구에서의 관계 법률의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제37조. 벌칙 중 ‘5년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound37s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound37s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CoastalDevelopment
