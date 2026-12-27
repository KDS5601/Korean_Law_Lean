import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연구개발특구의 육성에 관한 특별법 -/

namespace KoreanLaw.ResearchZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연구개발특구» : LegalTerm .researchZones :=
  ⟨"연구개발특구", "제2조제1호", "“연구개발특구”(이하 “특구”라 한다)란 연구개발을 통한 신기술의 창출 및 연구개발 성과의 확산과 사업화 촉진을 위하여 조성된 지역으로서 제4조에 따른 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업화» : LegalTerm .researchZones :=
  ⟨"사업화", "제2조제2호", "“사업화”란 「기술의 이전 및 사업화 촉진에 관한 법률」 제2조제3호에 따른 사업화를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«첨단기술기업» : LegalTerm .researchZones :=
  ⟨"첨단기술기업", "제2조제3호", "“첨단기술기업”이란 특구에 입주한 기업 가운데 정보통신기술, 생명공학기술, 나노기술 등 기술집약도가 높고 기술혁신 속도가 빠른 기술분야의 제품을 생산ㆍ판매하는 기업으로서 제9조에 따라 지정을 받은 기업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정부출연연구기관» : LegalTerm .researchZones :=
  ⟨"정부출연연구기관", "제2조제4호", "“정부출연연구기관”이란 「특정연구기관 육성법」의 적용을 받는 연구기관 및 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 연구기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공연구기관» : LegalTerm .researchZones :=
  ⟨"공공연구기관", "제2조제5호", "“공공연구기관”이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 국립연구기관\n나. 정부출연연구기관\n다. 그 밖에 다른 법률에 따라 설립된 연구개발과 관련된 법인으로서 대통령령으로 정하는 기관"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연구소기업» : LegalTerm .researchZones :=
  ⟨"연구소기업", "제2조제6호", "“연구소기업”이란 공공연구기관의 기술을 직접 사업화하기 위하여 특구 안에 설립된 기업으로서 제9조의3제2항에 따라 등록된 기업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .researchZones :=
  ⟨"외국인", "제2조제7호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .researchZones :=
  ⟨"외국인투자기업", "제2조제8호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 따른 기업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«외국연구기관» : LegalTerm .researchZones :=
  ⟨"외국연구기관", "제2조제9호", "“외국연구기관”이란 연구개발을 수행하기 위하여 「외국인투자 촉진법」에 따라 외국투자가 또는 외국인투자기업이 출자한 연구기관을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«입주기관» : LegalTerm .researchZones :=
  ⟨"입주기관", "제2조제10호", "“입주기관”이란 제37조에 따라 관리기관과 입주계약을 체결한 자 및 「산업집적활성화 및 공장설립에 관한 법률」 제38조에 따라 관리기관과 입주계약을 체결한 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«신기술» : LegalTerm .researchZones :=
  ⟨"신기술", "제2조제11호", "“신기술”이란 국내에서 최초로 개발된 기술 또는 기존 기술을 혁신적으로 개선ㆍ개량한 우수한 기술을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«테스트베드» : LegalTerm .researchZones :=
  ⟨"테스트베드", "제2조제12호", "“테스트베드”란 신기술 및 이를 활용한 새로운 서비스ㆍ제품의 성능 및 효과를 시험할 수 있는 환경, 시스템 또는 설비를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«실증을 위한 규제특례» : LegalTerm .researchZones :=
  ⟨"실증을 위한 규제특례", "제2조제13호", "“실증을 위한 규제특례”란 신기술을 창출할 목적으로 하는 연구개발 과정에서 다른 법령에 따라 허가ㆍ승인ㆍ인증ㆍ검증ㆍ인가ㆍ등록ㆍ신고ㆍ지정ㆍ동의ㆍ협의 등(이하 “허가등”이라 한다)을 신청하는 것이 불가능하거나 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 불명확하거나 불합리하여 시행이 어려운 경우 해당 신기술의 안전성 등을 확인하기 위하여 현장에서 직접 실시하는 제한적 시험, 평가 및 기술적 검증(이하 “실증”이라 한다)에 대하여 규제의 전부 또는 일부를 적용하지 아니하도록 하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«임시허가» : LegalTerm .researchZones :=
  ⟨"임시허가", "제2조제14호", "“임시허가”란 신기술을 활용한 새로운 서비스ㆍ제품(이하 “신기술 서비스ㆍ제품”이라 한다)에 대한 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 불명확하거나 불합리한 경우로서 안전성 측면에서 검증된 경우 일정한 기간 동안 임시로 허가등을 하는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«연구개발특구위원회» : Institution .researchZones :=
  ⟨"연구개발특구위원회", "제7조제1항", .required, "특구의 육성에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 과학기술정보통신부에 연구개발특구위원회(이하 “위원회”라 한다)를 둔다.\n1. 특구에 관한 주요정책과 제도에 관한 사항\n2. 특구육성종합계획의 수립 및 변경에 관한 사항\n3. 특구개발계획의 수립 및 변경에 관한 사항\n4. 특구의 지정, 지정해제 및 변경에 관한 사항\n5. 특구의 육성에 필요한 재정 지원 및 인력 양성에 관한 사항\n6. 특구와 관련하여 관계 중앙행정기관의 장 및 시ㆍ도지사와의 의견 조정에 관한 사항\n6의2. 실증을 위한 규제특례 및 임시허가에 관한 사항\n7. 위원회 세부 운영에 관한 사항\n8. 그 밖에 특구의 육성에 관한 사항"⟩

/-- 제7조제7항. 설치 선언. -/
def «설치».«전문위원회» : Institution .researchZones :=
  ⟨"전문위원회", "제7조제7항", .optional, "제1항제6호의2에 관한 위원회의 업무를 효율적으로 수행ㆍ지원하기 위하여 대통령령으로 정하는 바에 따라 위원회에 전문위원회를 둘 수 있다."⟩

/-- 제36조제2항. 설치 선언. -/
def «설치».«소위원회» : Institution .researchZones :=
  ⟨"소위원회", "제36조제2항", .optional, "특구에 건축되는 건축물이 특구의 기능에 적합하도록 하기 위하여 관할 지방자치단체의 장은 「건축법」 제4조에 따른 건축위원회에 대통령령으로 정하는 규모 이상의 건축물의 설계를 심사하기 위한 소위원회를 둘 수 있다."⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«연구개발특구진흥재단» : Institution .researchZones :=
  ⟨"연구개발특구진흥재단", "제46조제1항", .required, "특구 육성을 위한 사업을 효율적으로 추진하기 위하여 특구에 연구개발특구진흥재단을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제2항. 첨단기술기업의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제46조제3항. 진흥재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제54조제4항. 이사회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제75조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제74조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제8항. 특구의 지정 등 중 ‘14일 이상’. -/
abbrev bound4p8 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조제1항. 특구의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항. 특구의 지정해제 중 ‘14일 이상’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조의2제1항. 특구 지정해제의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제4항. 특구 지정해제의 의제 중 ‘14일 이상’. -/
abbrev bound5s2p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제1항. 특구육성종합계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 특구육성종합계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item5s3 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제6조의2제1항. 특구개발계획 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의2제2항. 특구개발계획 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제7조제2항. 연구개발특구위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제2항. 연구개발특구위원회 중 ‘7명 이상’. -/
abbrev bound7p2n2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제9조제1항. 첨단기술기업의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조의2제1항. 첨단기술기업의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제3항. 첨단기술기업의 지정 취소 중 ‘2년 이내’. -/
abbrev bound9s2p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조의3제1항. 연구소기업의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의3제3항. 연구소기업의 설립 등 중 각 호의 결합(모두). -/
abbrev allItems9s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조의3제4항. 연구소기업의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의3제5항. 연구소기업의 설립 등 중 ‘100분의 50 이상’. -/
abbrev ratio9s3p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제9조의3제5항. 연구소기업의 설립 등 중 ‘100분의 10 이상’. -/
abbrev ratio9s3p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제9조의4제1항. 연구소기업의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조의4제3항. 연구소기업의 등록 취소 등 중 ‘2년 이내’. -/
abbrev bound9s4p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조의5제2항. 공공연구기관 연구원의 휴직 및 겸직 허용 등 중 ‘3년 이내’. -/
abbrev bound9s5p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조의5제3항. 공공연구기관 연구원의 휴직 및 겸직 허용 등 중 ‘6개월 이상’. -/
abbrev bound9s5p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제12조제1항. 특구육성사업의 추진 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 국유ㆍ공유 재산의 사용ㆍ수익ㆍ대부 및 매각 등의 특례 중 ‘50년 이내’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 50

/-- 제16조의2제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제5항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound16s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2제5항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound16s2p5n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제16조의3제3항. 실증특례의 관리 및 감독 등 중 ‘30일 이내’. -/
abbrev bound16s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의5제1항. 실증특례 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의6제3항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound16s6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의6제3항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound16s6p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의7제1항. 임시허가의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의7제3항. 임시허가의 신청 등 중 ‘30일 이내’. -/
abbrev bound16s7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의7제3항. 임시허가의 신청 등 중 ‘90일 이내’. -/
abbrev bound16s7p3n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제16조의8제1항. 임시허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의2제1항. 사업시행자의 지정취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항. 실시계획의 승인 중 ‘2년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제3항. 실시계획의 승인 중 ‘10일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제28조제2항. 실시계획 승인의 고시 등 중 ‘14일 이상’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제30조제1항. 특구개발사업의 시작 중 ‘1년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조의2제1항. 개발이익의 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제3항. 특구의 관리권자 등 중 각 호의 결합(모두). -/
abbrev allItems34p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제39조. 경매 등에 따른 건축물등의 취득 등 중 ‘6개월 이내’. -/
abbrev bound39 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제1항. 입주계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 입주계약의 해지 등 중 ‘6개월 이내’. -/
abbrev bound40p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제1항제1호. 입주계약의 해지 등 중 ‘1년 이내’. -/
abbrev bound40p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항제3호. 입주계약의 해지 등 중 ‘6개월 이내’. -/
abbrev bound40p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제1항제3호. 입주계약의 해지 등 중 ‘6개월 이상’. -/
abbrev bound40p1i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제41조제1항. 건축물등의 양도명령 중 ‘6개월 이상’. -/
abbrev bound41p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제42조. 건축 허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems47p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제49조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound49p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제53조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조. 비밀누설 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제1항. 이행강제금 중 ‘6개월 이내’. -/
abbrev bound70p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제70조제2항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual70p2 (years : Nat) : Prop :=
  years = 1

/-- 제71조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual71 (years : Nat) : Prop :=
  years = 1

/-- 제73조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제74조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound74p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제74조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount74p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제75조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare75 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제76조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제76조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제76조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount76p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조제3항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount76p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ResearchZones
