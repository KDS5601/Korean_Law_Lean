import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양수산과학기술 육성법 -/

namespace KoreanLaw.MarineTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양» : LegalTerm .marineTechnology :=
  ⟨"해양", "제2조제1호", "“해양”이란 「해양수산발전 기본법」 제3조제1호에 따른 해양을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양수산자원» : LegalTerm .marineTechnology :=
  ⟨"해양수산자원", "제2조제2호", "“해양수산자원”이란 개발ㆍ이용이 가능한 해양수산동식물 등 해양수산생명자원ㆍ해양광물자원ㆍ해양에너지ㆍ해양관광자원 및 해양공간자원 등 국가경제 및 국민생활에 유용한 자원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양수산과학기술» : LegalTerm .marineTechnology :=
  ⟨"해양수산과학기술", "제2조제3호", "“해양수산과학기술”이란 해양 및 해양수산자원의 관리ㆍ보전과 개발ㆍ이용에 관련된 과학기술을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구개발성과» : LegalTerm .marineTechnology :=
  ⟨"연구개발성과", "제2조제4호", "“연구개발성과”란 해양수산과학기술 연구개발과제의 수행 과정에서 또는 그 결과로 인하여 창출되거나 파생되는 제품, 연구 장비ㆍ시설, 지식재산권 등 대통령령으로 정하는 유형ㆍ무형의 성과를 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«해양수산과학기술진흥원» : Institution .marineTechnology :=
  ⟨"해양수산과학기술진흥원", "제23조제1항", .required, "해양수산과학기술 육성을 위한 연구개발사업등의 기획ㆍ관리ㆍ평가 등을 효율적으로 지원하기 위하여 해양수산과학기술진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 해양수산과학기술 육성 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제8조의2제5항. 센터의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제23조제2항. 진흥원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제26조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
해양수산부장관이 제25조제2항에 따라 위탁한 업무에 종사하는 기관ㆍ단체의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제28조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제27조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 해양수산과학기술 육성 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 해양수산과학기술 육성 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 해양수산과학기술 육성 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제3항. 기본계획 및 시행계획의 국회제출 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 연구개발사업등의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조의2제4항. 해양한국발전프로그램센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 해양수산과학기술 정보의 수집ㆍ관리 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제3항. 해양수산신기술 인증 중 ‘5년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제1항. 신기술 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.MarineTechnology
