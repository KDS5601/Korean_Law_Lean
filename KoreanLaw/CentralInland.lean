import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중부내륙연계발전지역 지원에 관한 특별법 -/

namespace KoreanLaw.CentralInland

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중부내륙연계발전지역» : LegalTerm .centralInland :=
  ⟨"중부내륙연계발전지역", "제2조제1호", "“중부내륙연계발전지역”이란 인접 시ㆍ도(광역시ㆍ특별자치시ㆍ도ㆍ특별자치도를 말한다. 이하 같다)가 많아 지방자치단체 간 연계ㆍ협력 사업을 공동으로 추진하는 것이 효과적인 충청북도 및 충청북도와 경계를 이루는 주변지역으로서 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중부내륙연계발전사업» : LegalTerm .centralInland :=
  ⟨"중부내륙연계발전사업", "제2조제2호", "“중부내륙연계발전사업”이란 제6조의 중부내륙연계발전지역 발전종합계획 및 제10조의 연도별 사업계획에 따라 시행되는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중부내륙연계발전지구» : LegalTerm .centralInland :=
  ⟨"중부내륙연계발전지구", "제2조제3호", "“중부내륙연계발전지구”란 중부내륙연계발전사업을 추진하기 위하여 조성하는 지구로서 제17조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«중부내륙연계발전지역협의회» : Institution .centralInland :=
  ⟨"중부내륙연계발전지역협의회", "제12조제1항", .required, "중부내륙연계발전지역의 발전에 관한 다음 각 호의 사항을 협의하기 위하여 관계 지방자치단체의 장 등 공무원과 민간 전문가로 구성하는 중부내륙연계발전지역협의회를 둔다.\n1. 중부내륙연계발전지역의 발전에 관한 주요 정책의 개발\n2. 중부내륙연계발전지역을 관할하는 지방자치단체 간의 공동개발사업 발굴 및 협의\n3. 그 밖에 중부내륙연계발전지역의 공동 발전에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제25조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 발전종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제2항. 자연환경의 지속가능한 보전ㆍ이용 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제13조. 사업시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제6항. 사업의 시행승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제6항제1호. 사업의 시행승인 등 중 ‘2년 이내’. -/
abbrev bound14p6i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제2항. 「산지관리법」 및 「산림보호법」에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 ‘5년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.CentralInland
