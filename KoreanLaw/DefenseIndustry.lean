import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방위산업 발전 및 지원에 관한 법률 -/

namespace KoreanLaw.DefenseIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«방위산업물자등» : LegalTerm .defenseIndustry :=
  ⟨"방위산업물자등", "제2조제1항제1호", "“방위산업물자등”이란 다음 각 목의 어느 하나에 해당하는 물자를 말한다.\n가. 「방위사업법」 제3조제7호에 따른 방위산업물자\n나. 「방위사업법」 제3조제3호에 따른 무기체계\n다. 「대외무역법」 제19조에 따라 지정ㆍ고시된 전략물자 중 방위사업청장의 수출허가대상 전략물자\n라. 그 밖에 방위사업청장이 방위산업의 투자촉진과 수출시장의 확대를 위하여 지정ㆍ고시한 물자"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«방위산업» : LegalTerm .defenseIndustry :=
  ⟨"방위산업", "제2조제1항제2호", "“방위산업”이란 방위산업물자등(이하 “방산물자등”이라 한다)의 연구개발 또는 생산(제조ㆍ수리ㆍ가공ㆍ조립ㆍ시험ㆍ정비ㆍ재생ㆍ개량 또는 개조를 말한다. 이하 같다)과 관련된 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«방위산업체등» : LegalTerm .defenseIndustry :=
  ⟨"방위산업체등", "제2조제1항제3호", "“방위산업체등”이란 다음 각 목의 어느 하나에 해당하는 업체를 말한다.\n가. 「방위사업법」 제3조제9호에 따른 방위산업체\n나. 「방위사업법」 제3조제9호의2에 따른 일반업체"⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«국방중소ㆍ벤처기업» : LegalTerm .defenseIndustry :=
  ⟨"국방중소ㆍ벤처기업", "제2조제1항제4호", "“국방중소ㆍ벤처기업”이란 방위산업을 영위하는 기업 중 「중소기업기본법」 제2조제1항에 따른 중소기업 또는 「벤처기업육성에 관한 특별법」 제2조에 따른 벤처기업에 해당하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«수출산업협력» : LegalTerm .defenseIndustry :=
  ⟨"수출산업협력", "제2조제1항제5호", "“수출산업협력”이란 「방위사업법」 제3조제9호에 따른 방위산업체(이하 “방산업체”라 한다)가 국외에 방산물자등을 수출할 때 계약상대자에게 관련 지식 또는 기술 등을 이전하거나, 계약상대자로부터 무기ㆍ장비 또는 부품 등을 수입하거나, 계약상대국과 경제협력을 하는 등 일정한 반대급부를 제공할 것을 조건으로 하는 협력관계를 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .defenseIndustry :=
  ⟨"공제조합", "제20조제1항", .optional, "방산업체등은 자율적인 경제활동을 도모하고 방위산업의 건전한 발전을 위하여 방위사업청장의 인가를 받아 방위산업 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 방위산업발전 기본계획 등의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제20조제2항. 공제조합의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제28조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제27조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 방위산업발전 기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 방위산업발전 기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제3항. 방위산업발전 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 방위산업발전 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 방위산업 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 부품관리 정책 수립 및 부품 국산화개발 촉진 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의2제2항. 국방중소ㆍ벤처기업 지원 선도연구기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제2항제3호. 국방중소ㆍ벤처기업 지원 선도연구기관 지정 등 중 ‘1년 이상’. -/
abbrev bound10s2p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제1항. 사업조정제도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항제1호. 사업조정제도 등 중 ‘3년 이하’. -/
abbrev bound11p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제1항. 금융지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제15조제2항. 수출지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제3항. 수출지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2제1항. 방위산업의 날 중 ‘매년’의 주기. -/
abbrev annual17s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제3항. 공제조합의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 공제조합의 지분취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제27조제1항. 벌칙 중 ‘10배 이하’. -/
abbrev bound27p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 10

/-- 제27조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.DefenseIndustry
