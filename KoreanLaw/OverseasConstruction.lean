import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외건설 촉진법 -/

namespace KoreanLaw.OverseasConstruction

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해외공사» : LegalTerm .overseasConstruction :=
  ⟨"해외공사", "제2조제1호", "“해외공사”란 해외건설공사, 해외건설 엔지니어링활동 및 해외인프라ㆍ도시개발사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해외건설공사» : LegalTerm .overseasConstruction :=
  ⟨"해외건설공사", "제2조제2호", "“해외건설공사”란 해외에서 시행되는 토목공사ㆍ건축공사ㆍ산업설비공사ㆍ조경공사와 전기공사ㆍ정보통신공사 또는 그 밖에 이와 유사한 것으로서 대통령령으로 정하는 공사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해외건설 엔지니어링활동» : LegalTerm .overseasConstruction :=
  ⟨"해외건설 엔지니어링활동", "제2조제3호", "“해외건설 엔지니어링활동”이란 해외건설공사에 관한 기획ㆍ타당성조사ㆍ설계ㆍ분석ㆍ구매ㆍ조달(調達)ㆍ시험ㆍ감리ㆍ시운전(試運轉)ㆍ평가ㆍ자문ㆍ지도 또는 그 밖에 이와 유사한 것으로서 대통령령으로 정하는 활동을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«해외인프라ㆍ도시개발사업» : LegalTerm .overseasConstruction :=
  ⟨"해외인프라ㆍ도시개발사업", "제2조제3호의2", "“해외인프라ㆍ도시개발사업”이란 해외에서 시행되는 다음 각 목의 사업을 말한다.\n가. 「사회기반시설에 대한 민간투자법」 제2조제1호의 사회기반시설 개발, 「도시개발법」 제2조제1항제2호의 도시개발사업\n나. 그 밖에 가목과 관련된 사업으로 국토교통부장관이 정하는 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해외건설업» : LegalTerm .overseasConstruction :=
  ⟨"해외건설업", "제2조제4호", "“해외건설업”이란 해외건설공사나 해외건설 엔지니어링활동을 수행하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해외건설사업자» : LegalTerm .overseasConstruction :=
  ⟨"해외건설사업자", "제2조제5호", "“해외건설사업자”란 해외건설업의 신고를 하고, 직접 또는 현지법인을 통하여 해외건설업을 영위하는 개인 또는 법인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«현지법인» : LegalTerm .overseasConstruction :=
  ⟨"현지법인", "제2조제6호", "“현지법인”이란 해외건설사업자가 해외건설업을 영위하기 위하여 「외국환거래법」 제3조제18호에 따른 해외직접투자를 한 법인을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해외파견 건설근로자» : LegalTerm .overseasConstruction :=
  ⟨"해외파견 건설근로자", "제2조제7호", "“해외파견 건설근로자”란 「건설근로자의 고용개선 등에 관한 법률」 제2조에 따른 건설근로자로서 해외건설사업자가 해외건설공사에 근로시키기 위하여 파견하는 자를 말한다."⟩

/-- 제15조의2제2항. 설치 선언. -/
def «설치».«수주지원센터» : Institution .overseasConstruction :=
  ⟨"수주지원센터", "제15조의2제2항", .optional, "국토교통부장관은 제1항에 따른 업무를 수행하기 위하여 중소기업 수주지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제15조의4제2항. 설치 선언. -/
def «설치».«해외건설정책지원센터» : Institution .overseasConstruction :=
  ⟨"해외건설정책지원센터", "제15조의4제2항", .optional, "국토교통부장관은 제1항 각 호의 업무를 수행하기 위하여 해외건설정책지원센터를 설치ㆍ운영할 수 있다. 이 경우 국토교통부장관은 업무의 효율적 집행을 위하여 제15조의2에 따른 중소기업 수주지원센터의 업무와 상호 연계ㆍ통합될 수 있도록 하여야 한다."⟩

/-- 제17조의3제1항. 설치 선언. -/
def «설치».«해외건설진흥위원회» : Institution .overseasConstruction :=
  ⟨"해외건설진흥위원회", "제17조의3제1항", .optional, "국토교통부장관은 해외건설 진흥을 위한 다음 각 호의 사항을 심의하기 위하여 해외건설진흥위원회를 설치ㆍ운영할 수 있다.\n1. 제5조에 따른 장기 해외건설진흥기본계획, 연도별 해외건설추진계획 및 각 분야별 진흥계획의 수립\n2. 제6조제6항에 따라 해외건설사업자로 인정되는 공공기관의 해외건설시장 진출 전략 및 사업계획\n3. 제17조의2제1항에 따른 공공기관의 출자 또는 투자와 같은 조 제3항에 따른 사업 발굴을 위하여 필요한 지원\n4. 그 밖에 해외건설에 관한 중요 정책으로 대통령령으로 정하는 사항"⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«해외건설협회» : Institution .overseasConstruction :=
  ⟨"해외건설협회", "제23조제1항", .optional, "해외건설사업자는 그 권익 보호와 해외건설업의 건전한 발전 및 해외공사의 효율적인 수행을 위하여 국토교통부장관의 인가를 받아 해외건설협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제28조의7제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .overseasConstruction :=
  ⟨"운영위원회", "제28조의7제1항", .required, "지원공사에 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제28조의6. 지원공사 이외의 자가 한국해외인프라ㆍ도시개발지원공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제28조의9제5항. 운영위원회의 운영의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제34조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
지원공사의 임직원(제28조의8에 따른 위원 및 제28조의13에 따른 파견직원을 포함한다). -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조의5. 해외공사 관련 국제협력 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의7제2항. 정보체계의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 우수 해외건설사업자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 합작 수주ㆍ시공의 권고 등 중 ‘2인 이상’. -/
abbrev bound17p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조의2제1항. 공공기관의 해외공사 투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제5항. 해외건설전문인력의 육성 및 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의3제1항. 존립기간 중 ‘30년 이내’. -/
abbrev bound19s3p1 (years : Nat) : Prop :=
  years ≤ 30

/-- 제19조의3제1항. 존립기간 중 ‘30년 이내’. -/
abbrev bound19s3p1n2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제19조의5제1항. 집합투자업에 대한 특례 등 중 ‘10억원 이상’(원 단위). -/
abbrev amount19s5p1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제19조의6제2항. 자산운용의 범위 중 ‘6개월 이상’. -/
abbrev bound19s6p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제19조의6제2항. 자산운용의 범위 중 ‘100분의 10 이상’. -/
abbrev ratio19s6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제23조의2제1항. 협회의 설립인가 등 중 ‘5분의 1 이상’. -/
abbrev ratio23s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제23조의2제1항. 협회의 설립인가 등 중 ‘3분의 1 이상’. -/
abbrev ratio23s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제28조의9제4항. 운영위원회의 운영 중 ‘3분의 1 이상’. -/
abbrev ratio28s9p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제28조의9제5항. 운영위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes28s9p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제28조의10제1항. 임원 및 직원 중 ‘3명 이내’. -/
abbrev bound28s10p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제28조의10제1항. 임원 및 직원 중 ‘3명 이상’. -/
abbrev bound28s10p1n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제28조의12제1항. 임직원 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘10년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 10

/-- 제37조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제38조. 벌칙 중 ‘5년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 ‘1년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OverseasConstruction
