import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외진출기업의 국내복귀 지원에 관한 법률 -/

namespace KoreanLaw.ReturningCompanies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해외진출기업» : LegalTerm .returningCompanies :=
  ⟨"해외진출기업", "제2조제1호", "“해외진출기업”이란 다음 각 목의 요건을 모두 갖춘 기업을 말한다.\n가. 대한민국 국민(「재외동포의 출입국과 법적 지위에 관한 법률」 제5조에 따른 재외동포체류자격을 부여받은 재외동포를 포함한다) 또는 대한민국 법률에 따라 설립된 법인(「외국인투자 촉진법」 제2조제6호에 따른 외국인투자기업을 포함한다)이 대통령령으로 정하는 바에 따라 실질적으로 지배하는 기업일 것\n나. 기업 자신 또는 자신이 실질적으로 지배하는 다른 기업이 소유한 해외사업장을 통하여 2년 이상 계속하여 「통계법」 제22조에 따라 국가데이터처장이 고시하는 한국표준산업분류상의 제조업ㆍ정보통신업, 「산업발전법」 제8조제2항에 따른 지식서비스산업 및 방역ㆍ면역 관련 산업 등 대통령령으로 정하는 산업을 하고 있을 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업장» : LegalTerm .returningCompanies :=
  ⟨"사업장", "제2조제2호", "“사업장”이란 제1호나목의 사업을 하기 위하여 필요한 생산시설을 갖추고 생산활동이 이루어지는 장소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국내복귀» : LegalTerm .returningCompanies :=
  ⟨"국내복귀", "제2조제3호", "“국내복귀”란 다음 각 목의 어느 하나에 해당하는 경우로서 대통령령으로 정하는 바에 따라 해외사업장에서 생산하는 제품 또는 서비스와 같거나 유사한 제품 또는 서비스를 생산하는 사업장을 국내에 신설ㆍ증설하는 것을 말한다.\n가. 해외진출기업이 해외사업장을 청산ㆍ양도 또는 축소한 경우\n나. 첨단산업에 해당하거나 국내 공급망 안정에 필수적인 경우로서 대통령령으로 정하는 경우"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국내복귀기업» : LegalTerm .returningCompanies :=
  ⟨"국내복귀기업", "제2조제4호", "“국내복귀기업”이란 다음 각 목의 기업을 말한다.\n가. 국내복귀를 통하여 신설ㆍ증설된 사업장을 보유한 기업\n나. 국내복귀를 진행 중인 기업으로서 해외사업장을 청산ㆍ양도 또는 축소하는 등 대통령령으로 정하는 절차를 진행 중인 기업"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국내복귀기업지원위원회» : Institution .returningCompanies :=
  ⟨"국내복귀기업지원위원회", "제6조제1항", .optional, "산업통상부장관은 해외진출기업의 국내복귀 지원에 관한 중요 사항을 심의ㆍ의결하기 위하여 필요한 경우 국내복귀기업지원위원회(이하 “위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«국내복귀기업지원센터» : Institution .returningCompanies :=
  ⟨"국내복귀기업지원센터", "제17조제1항", .required, "국내복귀기업과 관련된 상담ㆍ안내ㆍ홍보ㆍ조사ㆍ연구와 그 밖의 지원업무를 종합적으로 수행하기 위하여 대한무역투자진흥공사에 국내복귀기업지원센터를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국내복귀기업 지원계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제5조제4항. 국내복귀기업 지원계획의 수립ㆍ시행. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제8조제3항. 선정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제20조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제19조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국내복귀기업 지원계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국내복귀기업 지원계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 국내복귀기업 지원계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의2제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 국내복귀기업지원위원회 중 ‘20명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제1항제1호. 지원대상 국내복귀기업의 선정 중 ‘10년 이상’. -/
abbrev bound7p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항. 지원대상 국내복귀기업 선정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제1항제6호. 지원대상 국내복귀기업 선정의 취소 중 ‘2년 이상’. -/
abbrev bound8p1i6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제9조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의2제1항. 국유ㆍ공유재산의 임대 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조의3제2항. 국유ㆍ공유재산의 임대료 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의5제1항. 국유ㆍ공유재산의 매각 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 동반복귀기업에 대한 지원 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조. 벌칙 중 ‘3년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ReturningCompanies
