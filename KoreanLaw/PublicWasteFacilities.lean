import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공폐자원관리시설의 설치ㆍ운영 및 주민지원 등에 관한 특별법 -/

namespace KoreanLaw.PublicWasteFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐자원» : LegalTerm .publicWasteFacilities :=
  ⟨"폐자원", "제2조제1호", "“폐자원”이란 「폐기물관리법」 제2조제1호에 따른 폐기물을 「순환경제사회 전환 촉진법」 제3조에 따른 순환경제의 기본원칙을 준수하여 같은 조 제4호에 따라 사람의 건강과 환경에 미치는 영향이 최소화되도록 순환이용하기 전 또는 그 과정에 있는 폐기물 및 처분되기 전의 폐기물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방치폐기물» : LegalTerm .publicWasteFacilities :=
  ⟨"방치폐기물", "제2조제2호", "“방치폐기물”이란 「폐기물관리법」 제40조제4항 본문에 따른 방치폐기물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부적정처리폐기물» : LegalTerm .publicWasteFacilities :=
  ⟨"부적정처리폐기물", "제2조제3호", "“부적정처리폐기물”이란 「폐기물관리법」 제13조에 따른 폐기물의 처리 기준과 방법 또는 같은 법 제13조의2에 따른 폐기물 재활용 원칙 및 준수사항에 맞지 아니하게 처리되거나 같은 법 제8조제1항 또는 제2항을 위반하여 버려지거나 매립되는 폐기물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재난폐기물» : LegalTerm .publicWasteFacilities :=
  ⟨"재난폐기물", "제2조제4호", "“재난폐기물”이란 「재난 및 안전관리 기본법」 제3조제1호가목 및 나목에 따른 재난으로 발생한 것 중 「폐기물관리법」 제2조제1호에 해당하는 폐기물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«처리» : LegalTerm .publicWasteFacilities :=
  ⟨"처리", "제2조제5호", "“처리”란 「폐기물관리법」 제2조제5호의3에 따른 처리를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«폐기물처리시설» : LegalTerm .publicWasteFacilities :=
  ⟨"폐기물처리시설", "제2조제6호", "“폐기물처리시설”이란 「폐기물관리법」 제2조제8호에 따른 폐기물처리시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공공처리대상폐기물» : LegalTerm .publicWasteFacilities :=
  ⟨"공공처리대상폐기물", "제2조제7호", "“공공처리대상폐기물”이란 다음 각 목의 어느 하나에 해당하는 폐기물을 말한다.\n가. 방치폐기물\n나. 부적정처리폐기물\n다. 재난폐기물\n라. 「폐기물관리법」 제2조제3호에 따른 사업장폐기물 중 국민건강과 재산에 대한 피해가 발생할 우려가 있어 대통령령으로 정하는 폐기물"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공폐자원관리시설» : LegalTerm .publicWasteFacilities :=
  ⟨"공공폐자원관리시설", "제2조제8호", "“공공폐자원관리시설”이란 공공처리대상폐기물을 처리하기 위해 설치ㆍ운영하는 폐기물처리시설을 말한다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«주민협의체» : Institution .publicWasteFacilities :=
  ⟨"주민협의체", "제28조제1항", .qualified, "설치ㆍ운영기관은 주민대표 및 주민대표와 공공폐자원관리시설의 관할 지방자치단체의 장이 추천한 전문가로 주민협의체(이하 “주민협의체”라 한다)를 구성할 수 있다. 다만, 다음 각 호의 어느 하나에 해당하는 사람은 주민협의체의 구성원이 될 수 없다.\n1. 피성년후견인 또는 파산선고를 받고 복권되지 아니한 사람\n2. 금고 이상의 실형을 선고받고 그 집행이 끝나거나(집행이 끝난 것으로 보는 경우를 포함한다) 집행이 면제된 날부터 2년이 지나지 아니한 사람\n3. 금고 이상의 형의 집행유예를 선고받고 그 유예기간 중에 있는 사람\n4. 법률 또는 법원의 판결에 따라 자격이 정지되거나 상실된 사람\n5. 주민협의체 구성원으로 활동하는 기간 중 직무와 관련하여 「형법」 제355조부터 제357조까지의 규정을 위반하여 100만원 이상의 벌금형을 선고받고 그 형이 확정된 후 2년이 지나지 아니한 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 공공폐자원관리시설 설치ㆍ운영기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 공공폐자원관리시설 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제2항. 공공폐자원관리시설의 설치ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제2항. 공공폐자원관리시설의 설치ㆍ운영 등 중 ‘6개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제5항. 공공폐자원관리시설 입지후보지 선정계획의 수립ㆍ공고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 공공폐자원관리시설의 입지 결정ㆍ고시 중 ‘1개월 이상’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제13조제1항. 공공폐자원관리시설 입지 안에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제4항. 공공폐자원관리시설 설치계획의 수립 및 승인 등 중 ‘30일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 토지 등의 수용ㆍ사용 중 ‘3년 이내’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항제5호. 주민협의체의 구성기준 및 기능 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount28p1i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제40조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PublicWasteFacilities
