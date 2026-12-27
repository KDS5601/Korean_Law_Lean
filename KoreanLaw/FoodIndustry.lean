import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품산업진흥법 -/

namespace KoreanLaw.FoodIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품» : LegalTerm .foodIndustry :=
  ⟨"식품", "제2조제1호", "“식품”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제7호의 식품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«식품산업» : LegalTerm .foodIndustry :=
  ⟨"식품산업", "제2조제2호", "“식품산업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제8호의 식품산업을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«농업» : LegalTerm .foodIndustry :=
  ⟨"농업", "제2조제2호의2", "“농업”이란 「농업ㆍ농촌 및 식품산업기본법」 제3조제1호의 농업을 말한다."⟩

/-- 제2조제2호의3. 정의 선언. -/
def «정의».«농산물» : LegalTerm .foodIndustry :=
  ⟨"농산물", "제2조제2호의3", "“농산물”이란 「농업ㆍ농촌 및 식품산업기본법」 제3조제6호가목에 따른 농산물을 말한다."⟩

/-- 제2조제2호의4. 정의 선언. -/
def «정의».«기능성» : LegalTerm .foodIndustry :=
  ⟨"기능성", "제2조제2호의4", "“기능성”이란 「건강기능식품에 관한 법률」 제3조제2호에 따른 기능성을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«식품사업자» : LegalTerm .foodIndustry :=
  ⟨"식품사업자", "제2조제3호", "“식품사업자”란 식품산업을 영위하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전통식품» : LegalTerm .foodIndustry :=
  ⟨"전통식품", "제2조제4호", "“전통식품”이란 국산 농수산물을 주원료 또는 주재료로 하여 예로부터 전승되어 오는 원리에 따라 제조ㆍ가공ㆍ조리되어 우리 고유의 맛ㆍ향 및 색을 내는 식품을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대한민국식품명인» : LegalTerm .foodIndustry :=
  ⟨"대한민국식품명인", "제2조제5호", "“대한민국식품명인”이란 식품의 제조ㆍ가공 및 조리 등 식품 분야에서 우리 식품의 계승ㆍ발전을 위하여 오랜 기간 종사해 온 사람으로서 제14조제1항에 따라 지정된 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국가식품클러스터» : LegalTerm .foodIndustry :=
  ⟨"국가식품클러스터", "제2조제6호", "“국가식품클러스터”란 국가가 식품산업과 관련되어 있는 기업, 연구소, 대학 및 기업지원시설을 일정 지역에 집중시켜 상호연계를 통한 상승효과를 만들어 내기 위하여 형성한 집합체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«우수식품등인증» : LegalTerm .foodIndustry :=
  ⟨"우수식품등인증", "제2조제7호", "“우수식품등인증”이란 제20조제1항에 따른 식품의 산업표준인증, 제22조제1항에 따른 전통식품의 품질인증, 제22조의2제1항에 따른 가공식품 및 음식점등의 원산지인증을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«식품산업진흥심의회» : Institution .foodIndustry :=
  ⟨"식품산업진흥심의회", "제5조제1항", .required, "식품산업의 진흥 등에 관한 사항을 심의하기 위하여 농림축산식품부장관 소속으로 식품산업진흥심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .foodIndustry :=
  ⟨"분과위원회", "제5조제3항", .optional, "심의회의 원활한 운영을 위하여 식품산업진흥심의회 분과위원회(이하 “분과위원회”라 한다)를 둘 수 있다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .foodIndustry :=
  ⟨"사업자단체", "제11조제1항", .optional, "식품사업자는 식품산업의 발전을 위하여 농림축산식품부장관의 인가를 받아 사업자단체를 설립할 수 있다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«한국식품산업클러스터진흥원» : Institution .foodIndustry :=
  ⟨"한국식품산업클러스터진흥원", "제12조의2제1항", .required, "국가식품클러스터의 육성 및 관리와 참여 기업 및 기관들의 활동 지원을 위하여 한국식품산업클러스터진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 식품산업진흥 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제12조의2제2항. 진흥원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제35조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제37조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제36조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 식품산업진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 식품산업진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item3s3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item8s2 ∧ item9

/-- 제4조제6항. 식품산업진흥 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 식품산업 통계의 조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의2제4항. 식품산업 정보분석 전문기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 국가식품클러스터의 지원ㆍ육성 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제14조제6항. 대한민국식품명인의 지정 및 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item2s2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제6항제2호의2. 대한민국식품명인의 지정 및 지원 등 중 ‘3회 이상’. -/
abbrev bound14p6i2s2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제14조제7항. 대한민국식품명인의 지정 및 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의3제4항. 식품수출 지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의3제4항제3호. 식품수출 지원기관 중 ‘1년 이상’. -/
abbrev bound17s3p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조의3. 우수식품등인증 신청의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제1항. 우수식품등인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조의2제1항. 우수식품등인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound24s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의2제1항제6호. 우수식품등인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound24s2p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조. 부정행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제27조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item1s2 item1s3 item1s4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item5 ∨ item6

/-- 제28조제1항. 표시변경 등의 명령 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 우수식품등인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제32조. 인증표시가 된 식품의 우선구매 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item1s2 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제33조의2제1항. 청문 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item1s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item1s3 item2 item2s2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item7

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제38조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FoodIndustry
