import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림기술 진흥 및 관리에 관한 법률 -/

namespace KoreanLaw.ForestTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림사업» : LegalTerm .forestTechnology :=
  ⟨"산림사업", "제2조제1호", "“산림사업”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제3호에 따른 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산림기술» : LegalTerm .forestTechnology :=
  ⟨"산림기술", "제2조제2호", "“산림기술”이란 다음 각 목의 사항에 관한 기술을 말한다.\n가. 산림사업에 관한 계획ㆍ조사ㆍ설계ㆍ시행ㆍ감리\n나. 산림사업의 안전점검 및 안전성 분석\n다. 대통령령으로 정하는 임업기계장비의 개발 및 운용\n라. 그 밖에 산림사업에 관한 기술로서 대통령령으로 정하는 사항"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산림기술자» : LegalTerm .forestTechnology :=
  ⟨"산림기술자", "제2조제3호", "“산림기술자”란 제9조제2항에 따라 산림기술자 자격증을 발급받은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산림기술용역» : LegalTerm .forestTechnology :=
  ⟨"산림기술용역", "제2조제4호", "“산림기술용역”이란 산림기술을 응용하여 산림사업을 설계ㆍ감리하고 안전성을 분석하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산림사업시행» : LegalTerm .forestTechnology :=
  ⟨"산림사업시행", "제2조제5호", "“산림사업시행”이란 산림기술용역 외에 산림사업을 시행하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산림기술용역업자» : LegalTerm .forestTechnology :=
  ⟨"산림기술용역업자", "제2조제6호", "“산림기술용역업자”란 산림기술용역을 영업의 수단으로 하려는 자로서 제15조제1항에 따라 등록한 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산림사업시행업자» : LegalTerm .forestTechnology :=
  ⟨"산림사업시행업자", "제2조제7호", "“산림사업시행업자”란 산림사업시행을 영업의 수단으로 하려는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 산림조합 또는 산림조합중앙회\n나. 「산림자원의 조성 및 관리에 관한 법률」 제23조의2에 따른 국유림영림단\n다. 「산림자원의 조성 및 관리에 관한 법률」 제24조에 따라 등록한 산림사업법인\n라. 「목재의 지속가능한 이용에 관한 법률」 제24조에 따라 등록한 목재생산업자 중 원목생산업자"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«발주청» : LegalTerm .forestTechnology :=
  ⟨"발주청", "제2조제8호", "“발주청”이란 산림기술용역 또는 산림사업시행을 발주하는 국가, 지방자치단체, 국가 또는 지방자치단체가 납입자본금의 2분의 1 이상을 출자한 기관, 그 밖에 대통령령으로 정하는 기관ㆍ단체의 장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 산림기술진흥계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제8호. ‘발주청’의 정의 중 ‘2분의 1 이상’. -/
abbrev ratio2i8 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제3조제1항. 산림기술진흥계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 산림기술진흥계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제5항. 산림기술 연구ㆍ개발사업 중 ‘6개월 이내’. -/
abbrev bound4p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제6항. 산림기술 연구ㆍ개발사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제7항. 산림기술 연구ㆍ개발사업 중 ‘1년 이내’. -/
abbrev bound4p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제2항. 산림기술정보체계의 구축 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제4항. 산림기술정보체계의 구축 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제4항. 산림기술자의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제3항. 산림기술자등의 경력증명서 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 산림기술자의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제1항. 산림기술자의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제4항. 산림기술자의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound12p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제1항. 산림기술용역업의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조제4항. 산림기술용역업의 등록 등 중 ‘30일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 산림기술용역업자 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 산림기술용역업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 산림기술용역업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제3항. 산림기술용역업의 등록취소 등 중 ‘7일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제4항. 산림기술용역업의 등록취소 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제8항. 산림기술용역업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제8항제1호. 산림기술용역업의 등록취소 등 중 ‘30일 이내’. -/
abbrev bound18p8i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제8항제2호. 산림기술용역업의 등록취소 등 중 ‘30일 이내’. -/
abbrev bound18p8i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 산림기술용역업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 산림사업 등의 부실 측정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 산림기술자의 배치 등 중 ‘1명 이상’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제28조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ForestTechnology
