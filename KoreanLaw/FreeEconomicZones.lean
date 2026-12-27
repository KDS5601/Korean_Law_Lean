import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경제자유구역의 지정 및 운영에 관한 특별법 -/

namespace KoreanLaw.FreeEconomicZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경제자유구역» : LegalTerm .freeEconomicZones :=
  ⟨"경제자유구역", "제2조제1호", "“경제자유구역”이란 외국인투자기업 및 국내복귀기업의 경영환경과 외국인의 생활여건을 개선하기 위하여 조성된 지역으로서 제4조에 따라 지정ㆍ고시되는 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .freeEconomicZones :=
  ⟨"외국인", "제2조제3호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .freeEconomicZones :=
  ⟨"외국인투자기업", "제2조제4호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 따른 기업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외국교육기관» : LegalTerm .freeEconomicZones :=
  ⟨"외국교육기관", "제2조제5호", "“외국교육기관”이란 외국의 법령에 근거하여 설립ㆍ운영되는 학교(분교를 포함한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국내복귀기업» : LegalTerm .freeEconomicZones :=
  ⟨"국내복귀기업", "제2조제6호", "“국내복귀기업”이란 「해외진출기업의 국내복귀 지원에 관한 법률」 제7조에 따라 지원대상으로 선정된 기업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«첨단기술 및 첨단제품» : LegalTerm .freeEconomicZones :=
  ⟨"첨단기술 및 첨단제품", "제2조제7호", "“첨단기술 및 첨단제품”이란 「산업발전법」 제5조에 따른 범위에서 산업통상부장관으로부터 확인서를 발급받은 기술 및 제품을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«핵심전략산업» : LegalTerm .freeEconomicZones :=
  ⟨"핵심전략산업", "제2조제8호", "“핵심전략산업”이란 경제자유구역별 특성과 여건을 활용하여 특화시키려는 산업으로서 제7조의7에 따라 선정된 산업을 말한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«경제자유구역위원회» : Institution .freeEconomicZones :=
  ⟨"경제자유구역위원회", "제25조제1항", .required, "경제자유구역에 관한 사무를 수행하기 위하여 산업통상부에 경제자유구역위원회를 둔다."⟩

/-- 제27조의5제2항. 설치 선언. -/
def «설치».«인사위원회» : Institution .freeEconomicZones :=
  ⟨"인사위원회", "제27조의5제2항", .optional, "경제자유구역청장은 「지방공무원법」 제7조제1항에도 불구하고 경제자유구역청에 제1항에 따른 임용권을 행사하기 위하여 필요한 인사위원회(이하 이 조에서 “인사위원회”라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2제1항. 경제자유구역기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제28조의5제1항. 개발사업시행자의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제34조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제30조의2 또는 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 경제자유구역기본계획의 수립 중 ‘10년 이상’. -/
abbrev bound3s2p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조의2제1항. 경제자유구역기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의3. 경제자유구역기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems3s3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제3조의4제1항. 경제자유구역발전계획 수립 등 중 ‘5년마다’. -/
abbrev cycle3s4p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의4제2항. 경제자유구역발전계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제9항. 경제자유구역의 지정 등 중 ‘14일 이상’. -/
abbrev bound4p9 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제1항. 경제자유구역개발계획 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item15s2 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item15s2 ∧ item16

/-- 제7조제3항제2호. 경제자유구역개발계획의 변경 중 ‘100분의 10 이상’. -/
abbrev ratio7p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제7조제3항제2호. 경제자유구역개발계획의 변경 중 ‘100분의 10 이상’. -/
abbrev ratio7p3i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제7조의5제2항. 행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 경제자유구역의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의3제1항. 개발사업시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조의3제2항. 개발사업시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의5제1항. 개발사업시행자의 지정 취소 및 대체 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조의5제1항제5호. 개발사업시행자의 지정 취소 및 대체 지정 등 중 ‘2년 이내’. -/
abbrev bound8s5p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제1항. 경제자유구역개발사업 실시계획의 승인 중 ‘2년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제3항. 경제자유구역개발사업 실시계획의 승인 중 ‘1년 이내’. -/
abbrev bound9p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의8제1항. 개발이익의 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 실시계획 승인의 고시 등 중 ‘14일 이상’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제12조제1항. 개발사업의 착수 중 ‘1년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제4항제1호. 세제 및 자금지원 중 ‘100분의 10 이상’. -/
abbrev ratio16p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제16조제6항제1호. 세제 및 자금지원 중 ‘100분의 10 이상’. -/
abbrev ratio16p6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제17조제6항. 다른 법률의 적용배제 등 중 ‘50년 이내’. -/
abbrev bound17p6 (years : Nat) : Prop :=
  years ≤ 50

/-- 제23조제1항. 외국의료기관 또는 외국인전용 약국의 개설 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조제1항제2호. 외국의료기관 또는 외국인전용 약국의 개설 중 ‘100분의 50 이상’. -/
abbrev ratio23p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제23조의2. 의료기관의 부대사업에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의3제1항. 외국인전용 카지노업 허가 등의 특례 중 각 호의 결합(모두). -/
abbrev allItems23s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조의3제5항. 외국인전용 카지노업 허가 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 설치 및 운영 중 ‘10명 이내’. -/
abbrev bound25p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제27조의3제1항. 기본운영규정 중 ‘1개월 이내’. -/
abbrev bound27s3p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제27조의3제2항. 기본운영규정 중 각 호의 결합(모두). -/
abbrev allItems27s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제27조의6. 공무원 파견기간 중 ‘2년 이상’. -/
abbrev bound27s6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제27조의7제1항. 경제자유구역청의 회계와 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의4제2항. 경제자유구역 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2. 벌칙 중 ‘7년 이하’. -/
abbrev bound30s2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제30조의2. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount30s2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 중 ‘3년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.FreeEconomicZones
