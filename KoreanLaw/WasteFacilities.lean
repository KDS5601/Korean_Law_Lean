import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 폐기물처리시설 설치촉진 및 주변지역지원 등에 관한 법률 -/

namespace KoreanLaw.WasteFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐기물처리시설» : LegalTerm .wasteFacilities :=
  ⟨"폐기물처리시설", "제2조제1호", "“폐기물처리시설”이란 「폐기물관리법」 제2조에 따른 폐기물처리시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«폐기물처리시설 설치기관» : LegalTerm .wasteFacilities :=
  ⟨"폐기물처리시설 설치기관", "제2조제2호", "“폐기물처리시설 설치기관”이란 다음 각 목의 자를 말한다.\n가. 다음의 폐기물처리시설을 설치ㆍ운영하려는 기후에너지환경부장관 또는 지방자치단체(「지방자치법」 제176조에 따라 설립된 지방자치단체조합을 포함한다. 이하 같다)의 장\n(1) 하루 매립량 300톤 이상으로서 조성면적 15만제곱미터 이상인 폐기물매립시설\n(2) 하루 처리능력 50톤 이상인 폐기물소각시설\n(3) 그 밖의 폐기물처리시설로서 주변지역의 환경에 미칠 영향을 고려하여 기후에너지환경부장관이 정하여 고시하는 시설(기후에너지환경부장관이 설치하는 시설만을 말한다)이나 지방자치단체의 조례로 정하는 시설(지방자치단체가 설치하는 시설만을 말한다)\n나. 가목의 (1) 또는 (2)의 폐기물처리시설을 설치ㆍ운영하려는 「수도권매립지관리공사의 설립 및 운영 등에 관한 법률」에 따른 수도권매립지관리공사의 장(이하 “수도권매립지관리공사의 장”이라 한다)"⟩

/-- 제9조제8항. 설치 선언. -/
def «설치».«입지선정위원회» : Institution .wasteFacilities :=
  ⟨"입지선정위원회", "제9조제8항", .required, "폐기물처리시설 설치기관이 제3항에 따라 선정된 입지의 부지면적 등 대통령령으로 정하는 중요한 사항을 변경하려면 입지선정위원회의 동의를 받아야 한다. 이 경우 입지선정위원회가 설치되어 있지 아니하면 제3항을 준용하여 입지선정위원회를 설치하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제3항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제2항에 따라 기후에너지환경부장관이나 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사로부터 업무를 위탁받은 기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 산업단지조성 등에 따른 폐기물처리시설의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제1항. 산업단지조성 등에 따른 폐기물처리시설의 설치ㆍ운영 중 ‘3년 이내’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조제2항. 산업단지조성 등에 따른 폐기물처리시설의 설치ㆍ운영 중 ‘3년 이내’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조제3항. 산업단지조성 등에 따른 폐기물처리시설의 설치ㆍ운영 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조의2제2항. 지방자치단체 등의 산업단지조성 등에 따른 폐기물처리시설의 설치 중 ‘3년 이내’. -/
abbrev bound5s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조의2제2항. 지방자치단체 등의 산업단지조성 등에 따른 폐기물처리시설의 설치 중 ‘3년 이내’. -/
abbrev bound5s2p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조제2항. 폐기물처리시설의 입지 선정 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제7항. 폐기물처리시설의 입지 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 폐기물처리시설 입지의 결정ㆍ고시 등 중 ‘1개월 이상’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제11조의2제1항. 폐기물처리시설 입지 안에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제2항. 토지 등의 수용ㆍ사용 중 ‘3년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조의2제1항. 지원협의체의 구성기준 및 기능 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의2제1항제5호. 지원협의체의 구성기준 및 기능 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount17s2p1i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제25조의2. 주민감시요원의 자격 중 ‘2년 이상’. -/
abbrev bound25s2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제29조의2. 시정명령 중 ‘3년 이내’. -/
abbrev bound29s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조의3제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조의3제2항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual29s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.WasteFacilities
