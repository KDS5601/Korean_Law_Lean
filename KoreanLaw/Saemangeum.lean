import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 새만금사업 추진 및 지원에 관한 특별법 -/

namespace KoreanLaw.Saemangeum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«새만금사업지역» : LegalTerm .saemangeum :=
  ⟨"새만금사업지역", "제2조제1호", "“새만금사업지역”이란 새만금방조제의 완성으로 형성되는 방조제와 방조제 안쪽 토지, 호소(湖沼), 그 밖에 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«새만금사업» : LegalTerm .saemangeum :=
  ⟨"새만금사업", "제2조제2호", "“새만금사업”이란 새만금사업지역을 종합적이고 체계적으로 개발ㆍ관리 및 정비하기 위하여 제11조에 따라 용도별 개발실시계획 승인을 받아 시행하는 사업을 말한다.\n가. 삭제\n나. 삭제\n다. 삭제\n라. 삭제\n마. 삭제\n바. 삭제\n사. 삭제\n아. 삭제"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기본계획» : LegalTerm .saemangeum :=
  ⟨"기본계획", "제2조제3호", "“기본계획”이란 새만금사업지역을 개발하기 위한 장기계획으로 장래의 수요예측을 토대로 토지용도를 정하고 개발을 위한 종합개발계획을 수립하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지용도» : LegalTerm .saemangeum :=
  ⟨"토지용도", "제2조제4호", "“토지용도”란 새만금사업지역의 토지에 대한 용도로서 농업, 산업ㆍ연구, 관광ㆍ레저 및 배후도시 등 대통령령으로 정하는 용지로 구분한 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«새만금호» : LegalTerm .saemangeum :=
  ⟨"새만금호", "제2조제5호", "“새만금호”란 새만금방조제의 완성으로 형성되는 호소를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .saemangeum :=
  ⟨"외국인", "제2조제6호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 따른 외국인을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .saemangeum :=
  ⟨"외국인투자기업", "제2조제7호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 따른 외국인투자기업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공시설» : LegalTerm .saemangeum :=
  ⟨"공공시설", "제2조제8호", "“공공시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제13호에 따른 공공시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«원형지» : LegalTerm .saemangeum :=
  ⟨"원형지", "제2조제9호", "“원형지”란 새만금개발사업의 실시계획 승인을 받아 매립한 토지로서 부지조성공사를 하지 아니한 상태의 토지를 말한다."⟩

/-- 제11조의3제1항. 설치 선언. -/
def «설치».«새만금개발통합심의위원회» : Institution .saemangeum :=
  ⟨"새만금개발통합심의위원회", "제11조의3제1항", .optional, "제11조의2에 따른 통합계획의 승인과 관련하여 도시계획ㆍ교통ㆍ재해 등 다음 각 호의 사항을 검토 및 심의하기 위하여 새만금개발청에 새만금개발통합심의위원회(이하 “통합심의위원회”라 한다)를 둘 수 있다.\n1. 「국토의 계획 및 이용에 관한 법률」에 따른 도시ㆍ군관리계획 관련 사항\n2. 「도시교통정비 촉진법」 제16조에 따른 교통영향평가서\n3. 「에너지이용 합리화법」 제10조에 따른 에너지사용계획\n4. 「자연재해대책법」 제4조에 따른 재해영향평가등\n5. 「교육환경 보호에 관한 법률」 제6조에 따른 교육환경평가서\n6. 그 밖에 새만금청장이 필요하다고 인정하여 통합심의위원회에 부치는 사항"⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«새만금위원회» : Institution .saemangeum :=
  ⟨"새만금위원회", "제33조제1항", .required, "새만금사업지역의 효율적인 개발ㆍ관리 및 환경보전 등 중요 사항을 심의하기 위하여 국무총리 소속으로 새만금위원회를 둔다."⟩

/-- 제33조제7항. 설치 선언. -/
def «설치».«분과위원회» : Institution .saemangeum :=
  ⟨"분과위원회", "제33조제7항", .optional, "새만금위원회는 그 효율적 운영을 위하여 필요한 경우에는 제2항에 따른 심의사항 중 대통령령으로 정하는 사항을 심의하기 위하여 분과위원회를 둘 수 있다."⟩

/-- 제36조의2. 설치 선언. -/
def «설치».«새만금개발공사» : Institution .saemangeum :=
  ⟨"새만금개발공사", "제36조의2", .required, "새만금사업의 효율적이고 신속한 추진을 위하여 새만금개발공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제69조제4항. 설치 선언. -/
def «설치».«도시계획위원회» : Institution .saemangeum :=
  ⟨"도시계획위원회", "제69조제4항", .required, "새만금사업지역에서는 「국토의 계획 및 이용에 관한 법률」에 따른 지방도시계획위원회를 갈음하여 새만금청에 새만금사업지역 도시계획위원회를 둔다. 이 경우 같은 법을 적용할 때에 “시ㆍ도지사, 시장ㆍ군수 또는 구청장”은 “새만금청장”으로 보며, “시ㆍ도 또는 시ㆍ군ㆍ구”는 “새만금청”으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의3제5항. 새만금개발통합심의위원회의 설치 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제36조의6제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제36조의15. 공사 이외의 자가 새만금개발공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제36조의18제2항. 자료제공의 요청 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제36조의19. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
「공공기관의 운영에 관한 법률」 제53조에 해당하는 임직원과 임원추천위원회의 위원으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제76조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제75조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제3항. 사업시행자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의2제1항. 사업시행자의 지정 취소 및 대체 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조의2제1항제2호. 사업시행자의 지정 취소 및 대체 지정 등 중 ‘2년 이내’. -/
abbrev bound8s2p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조의2제1항제3호. 사업시행자의 지정 취소 및 대체 지정 등 중 ‘2년 이내’. -/
abbrev bound8s2p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조의2제1항제4호. 사업시행자의 지정 취소 및 대체 지정 등 중 ‘1년 이내’. -/
abbrev bound8s2p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제3항. 용도별 개발기본계획의 승인 등 중 ‘20일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조제2항. 용도별 개발실시계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제11조의3제2항. 새만금개발통합심의위원회의 설치 등 중 ‘30명 이하’. -/
abbrev bound11s3p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제11조의3제4항. 새만금개발통합심의위원회의 설치 등 중 ‘7일 이내’. -/
abbrev bound11s3p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조의3제5항. 새만금개발통합심의위원회의 설치 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11s3p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제11조의6제1항. 투자진흥지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 다른 법률에 따른 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제18조제1항. 토지등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio18p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항. 토지등의 수용ㆍ사용 중 ‘2분의 1 이상’. -/
abbrev ratio18p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제22조제3항. 조성토지등의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제4항. 조성토지등의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제3항. 국공유지의 처분제한 등 중 ‘60일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제1항. 수질오염 개선 연차별 투자계획 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 물사용부담금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 물사용부담금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제3항. 새만금위원회의 설치 및 운영 중 ‘30명 이내’. -/
abbrev bound33p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제33조제5항. 새만금위원회의 설치 및 운영 중 ‘3분의 1 이상’. -/
abbrev ratio33p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제36조의5제1항. 현물출자 재산의 상환 중 ‘20년 이내’. -/
abbrev bound36s5p1 (years : Nat) : Prop :=
  years ≤ 20

/-- 제36조의7제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems36s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제36조의11제6항. 공사채의 발행 중 ‘매년’의 주기. -/
abbrev annual36s11p6 (years : Nat) : Prop :=
  years = 1

/-- 제36조의12제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio36s12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제36조의12제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio36s12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제36조의18제2항. 자료제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36s18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조. 보조금 교부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제2항. 민자유치사업의 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조의3제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems53s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제53조의3제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio53s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제53조의5제1항. 임직원 중 ‘5명 이내’. -/
abbrev bound53s5p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제53조의8제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조의10제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio53s10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제62조제1항. 외국의료기관 또는 외국인전용 약국의 개설 중 각 호의 결합(모두). -/
abbrev allItems62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제62조제1항제2호. 외국의료기관 또는 외국인전용 약국의 개설 중 ‘100분의 50 이상’. -/
abbrev ratio62p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제63조제1항. 외국인전용 카지노업 허가 등의 특례 중 각 호의 결합(모두). -/
abbrev allItems63p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제63조제5항. 외국인전용 카지노업 허가 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제7항. 외국인전용 카지노업 허가 등의 특례 중 ‘6개월 이내’. -/
abbrev bound63p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제63조제7항. 외국인전용 카지노업 허가 등의 특례 중 ‘3개월 이내’. -/
abbrev bound63p7n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제75조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound75p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제75조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount75p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제75조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound75p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제75조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount75p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제75조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제75조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound75p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount75p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제75조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound75p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제75조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount75p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제75조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound75p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제75조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare76 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제77조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount77p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제77조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount77p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제77조제3항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount77p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Saemangeum
