import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국토교통과학기술 육성법 -/

namespace KoreanLaw.TransportResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국토교통과학기술» : LegalTerm .transportResearch :=
  ⟨"국토교통과학기술", "제2조", "이 법에서 “국토교통과학기술”이란 미래 성장동력 창출 및 국민의 삶의 질 향상을 위하여 필요한 국토교통분야 산업의 발전에 관한 과학기술로서 다음 각 호의 기술을 말한다.\n1. 「건설기술 진흥법」 제2조, 「건설산업기본법」 제2조, 「시설물의 안전 및 유지관리에 관한 특별법」 제2조, 「해외건설 촉진법」 제2조 등에 따른 건설산업 관련 기술\n2. 「건축기본법」 제3조, 「공간정보산업 진흥법」 제13조, 「국토의 계획 및 이용에 관한 법률」 제2조 등에 따른 건축ㆍ도시ㆍ공간 관련 기술\n3. 「국가통합교통체계효율화법」 제2조, 「교통안전법」 제2조, 「물류정책기본법」 제2조, 「항공법」 제2조 등에 따른 교통ㆍ물류ㆍ항공 관련 기술\n4. 「철도산업발전기본법」 제3조, 「철도안전법」 제68조, 「도시철도법」 제2조 등에 따른 철도 관련 기술\n5. 그 밖에 국토교통분야에 관한 기술로서 대통령령으로 정하는 기술"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국토교통과학기술위원회» : Institution .transportResearch :=
  ⟨"국토교통과학기술위원회", "제6조제1항", .required, "국토교통과학기술의 발전 및 육성에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 국토교통부 소속으로 국토교통과학기술위원회(이하 “위원회”라 한다)를 둔다.\n1. 종합계획 및 시행계획에 관한 사항\n2. 국토교통과학기술의 예산투자 방향에 관한 사항\n3. 국토교통과학기술 연구개발사업의 성과관리에 관한 사항\n4. 국토교통과학기술 연구개발사업의 신규과제 추진에 관한 사항\n5. 그 밖에 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«국토교통과학기술진흥원» : Institution .transportResearch :=
  ⟨"국토교통과학기술진흥원", "제16조제1항", .required, "연구개발사업의 기획ㆍ관리ㆍ평가 등을 효율적으로 지원하기 위하여 국토교통과학기술진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 종합계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제16조제2항. 진흥원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제19조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 종합계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.TransportResearch
