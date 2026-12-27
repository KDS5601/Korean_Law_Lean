import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통시장 및 상점가 육성을 위한 특별법 -/

namespace KoreanLaw.TraditionalMarkets

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전통시장» : LegalTerm .traditionalMarkets :=
  ⟨"전통시장", "제2조제1호", "“전통시장”이란 자연발생적으로 또는 사회적ㆍ경제적 필요에 의하여 조성되고, 상품이나 용역의 거래가 상호신뢰에 기초하여 주로 전통적 방식으로 이루어지는 장소로서 다음 각 목의 요건을 모두 충족한다고 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장(구청장은 자치구의 구청장을 말한다. 이하 “시장ㆍ군수ㆍ구청장”이라 한다)이 인정하는 곳을 말한다.\n가. 해당 구역 및 건물에 대통령령으로 정하는 수 이상의 점포가 밀집한 곳일 것\n나. 「유통산업발전법 시행령」 제2조에 따른 용역제공장소의 범위에 해당하는 점포수가 전체 점포수의 2분의 1 미만일 것\n다. 그 밖에 대통령령으로 정하는 기준에 맞을 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«상점가» : LegalTerm .traditionalMarkets :=
  ⟨"상점가", "제2조제2호", "“상점가”란 「유통산업발전법」 제2조제7호에 따른 상점가를 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«골목형상점가» : LegalTerm .traditionalMarkets :=
  ⟨"골목형상점가", "제2조제2호의2", "“골목형상점가”란 「소상공인기본법」 제2조에 따른 소상공인이 운영하는 점포가 대통령령으로 정하는 수준으로 밀집하여 있는 구역 중 특별자치도ㆍ특별자치시ㆍ시ㆍ군ㆍ구(구는 자치구를 말한다. 이하 “시ㆍ군ㆍ구”라 한다)의 조례로 정하는 곳을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«상인조직» : LegalTerm .traditionalMarkets :=
  ⟨"상인조직", "제2조제3호", "“상인조직”이란 전통시장(이하 “시장”이라 한다)ㆍ상점가 또는 골목형상점가의 점포에서 상시적으로 직접 사업을 하는 상인들로 구성된 법인ㆍ단체 등으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«문화관광형시장» : LegalTerm .traditionalMarkets :=
  ⟨"문화관광형시장", "제2조제3호의2", "“문화관광형시장”이란 지역의 역사ㆍ문화ㆍ관광자원 등을 연계하여 상품ㆍ용역의 거래뿐만 아니라 그 고유의 특성을 즐기고 관광할 수 있는 곳으로 육성하기 위하여 제13조제1항에 따라 시장ㆍ군수ㆍ구청장이 지정한 시장ㆍ상점가 또는 골목형상점가를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«상권활성화구역» : LegalTerm .traditionalMarkets :=
  ⟨"상권활성화구역", "제2조제4호", "“상권활성화구역”이란 다음 각 목의 요건에 해당되는 곳으로서 시장ㆍ군수ㆍ구청장이 지정한 구역을 말한다.\n가. 시장ㆍ상점가 또는 골목형상점가가 하나 이상 포함된 곳\n나. 「국토의 계획 및 이용에 관한 법률」에 따른 상업지역이 100분의 50 이상 포함된 곳\n다. 해당 구역 안에 대통령령으로 정하는 수 이상의 도매점포ㆍ소매점포 또는 용역점포가 밀집하여 하나의 상권을 형성하고 있는 곳\n라. 제9조에 따른 실태조사를 실시한 결과 매출액 감소 등 대통령령으로 정하는 기준에 따라 해당 구역의 주요 상업활동이 위축되었거나 위축될 우려가 있다고 판단되는 곳"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«상업기반시설» : LegalTerm .traditionalMarkets :=
  ⟨"상업기반시설", "제2조제5호", "“상업기반시설”이란 시장ㆍ상점가ㆍ골목형상점가 또는 상권활성화구역(이하 “시장등”이라 한다)의 상인이 직접 사용하거나 고객이 이용하는 상업시설, 공동이용시설 및 편의시설 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«시장정비사업» : LegalTerm .traditionalMarkets :=
  ⟨"시장정비사업", "제2조제6호", "“시장정비사업”이란 제41조에 따른 시장정비사업시행자가 시장의 현대화를 촉진하기 위하여 상업기반시설 및 「도시 및 주거환경정비법」 제2조제4호에 따른 정비기반시설을 정비하고, 대규모점포가 포함된 건축물을 건설하기 위하여 이 법과 「도시 및 주거환경정비법」 등에서 정하는 바에 따라 시장을 정비하는 모든 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«시장정비사업추진계획» : LegalTerm .traditionalMarkets :=
  ⟨"시장정비사업추진계획", "제2조제7호", "“시장정비사업추진계획”이란 제33조제2항 각 호의 어느 하나에 해당하는 자가 시장정비사업을 추진하기 위하여 수립한 계획을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«시장정비구역» : LegalTerm .traditionalMarkets :=
  ⟨"시장정비구역", "제2조제8호", "“시장정비구역”이란 시장정비사업을 추진하기 위하여 제37조에 따라 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)가 승인ㆍ고시한 구역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«시장정비사업조합» : LegalTerm .traditionalMarkets :=
  ⟨"시장정비사업조합", "제2조제9호", "“시장정비사업조합”이란 제32조제1항에 따른 토지등 소유자가 시장정비사업을 추진하기 위하여 「도시 및 주거환경정비법」 제35조에 따라 설립한 조합을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«상가건물» : LegalTerm .traditionalMarkets :=
  ⟨"상가건물", "제2조제10호", "“상가건물”이란 같은 건축물 안에 판매 및 영업시설을 갖추고 그 밖에 근린생활시설을 갖춘 건축물을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«복합형 상가건물» : LegalTerm .traditionalMarkets :=
  ⟨"복합형 상가건물", "제2조제11호", "“복합형 상가건물”이란 같은 건축물 안에 판매 및 영업시설 외에 공동주택이나 업무시설을 갖추고 그 밖에 근린생활시설 등을 갖춘 건축물을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«온누리상품권» : LegalTerm .traditionalMarkets :=
  ⟨"온누리상품권", "제2조제12호", "“온누리상품권”이란 그 사용자가 제13호가목에 따른 개별가맹점에게 이를 제시 또는 교부하거나 그 밖의 방법으로 사용함으로써 그 권면금액(券面金額)에 상당하는 물품 또는 용역을 해당 개별가맹점으로부터 제공받을 수 있는 유가증권으로서 중소벤처기업부장관이 발행한 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«가맹점» : LegalTerm .traditionalMarkets :=
  ⟨"가맹점", "제2조제13호", "“가맹점”이란 제26조의4에 따라 등록한 자로서 다음 각 목의 자를 말한다.\n가. 온누리상품권을 사용한 거래에 의하여 물품의 판매 또는 용역의 제공을 하는 시장등의 상인(이하 “개별가맹점”이라 한다)\n나. 온누리상품권을 수취한 개별가맹점을 위하여 제26조의3제2항 단서에 따라 온누리상품권의 환전을 대행(代行)하는 상인조직(이하 “환전대행가맹점”이라 한다)"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«온누리상품권 사용자» : LegalTerm .traditionalMarkets :=
  ⟨"온누리상품권 사용자", "제2조제14호", "“온누리상품권 사용자”란 온누리상품권을 사용하여 물품 또는 용역을 개별가맹점으로부터 제공받는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«판매대행자» : LegalTerm .traditionalMarkets :=
  ⟨"판매대행자", "제2조제15호", "“판매대행자”란 중소벤처기업부장관 또는 제71조제2항에 따라 온누리상품권 발행업무를 위탁받은 기관(이하 “발행업무수탁기관”이라 한다)의 장과 제26조의10제1항에 따른 협약을 체결하여 온누리상품권의 보관ㆍ판매ㆍ회수ㆍ환전 등의 업무를 대행하는 「전자금융거래법」 제2조제3호에 따른 금융회사와 같은 조 제4호에 따른 전자금융업자를 말한다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«시장정비사업 심의위원회» : Institution .traditionalMarkets :=
  ⟨"시장정비사업 심의위원회", "제36조제1항", .required, "시장정비사업에 관한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도에 시장정비사업 심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 사업추진계획\n2. 제35조제1항 각 호의 사항\n3. 그 밖에 심의위원회의 심의가 필요하다고 대통령령으로 정한 사항"⟩

/-- 제58조. 설치 선언. -/
def «설치».«시장분쟁조정위원회» : Institution .traditionalMarkets :=
  ⟨"시장분쟁조정위원회", "제58조", .optional, "시장정비사업, 시장과 상점가의 시설현대화사업 등 상권의 활성화사업과 관련된 이해관계자 간의 다음 각 호의 분쟁을 조정하기 위하여 시ㆍ도에 시장분쟁조정위원회(이하 “조정위원회”라 한다)를 둘 수 있다.\n1. 시장정비사업과 관련된 동의 등에 관한 분쟁\n2. 시장정비사업의 입점상인 보호대책과 관련한 점포소유자와 임차상인 간의 분쟁\n3. 그 밖에 위원장이 조정위원회의 회의에 부치는 사항"⟩

/-- 제66조제1항. 설치 선언. -/
def «설치».«상인연합회» : Institution .traditionalMarkets :=
  ⟨"상인연합회", "제66조제1항", .optional, "상인회, 상점가진흥조합, 상인을 회원으로 설립한 법인ㆍ조합ㆍ단체 및 「상법」상 회사인 시장의 전부 또는 일부를 회원으로 하는 상인연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

/-- 제70조의3제2항. 설치 선언. -/
def «설치».«신고포상금심의위원회» : Institution .traditionalMarkets :=
  ⟨"신고포상금심의위원회", "제70조의3제2항", .required, "제70조의2에 따른 포상금 지급에 관한 다음 각 호의 사항을 심의하기 위하여 공단에 신고포상금심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다.\n1. 포상금 지급대상자 해당 여부\n2. 포상금 지급요건 충족 여부\n3. 포상금액\n4. 그 밖에 포상금 지급에 관한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 시장 및 상점가 활성화 기본계획의 수립. 3년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 3 ∧ drawnUp ∧ implemented

/-- 제10조의2제2항. 시장의 인정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제65조제2항. 상인회를 법인으로 설립하려는 경우 상인회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제73조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제72조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 시장 및 상점가 활성화 기본계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제1항. 시장 및 상점가 실태조사 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 시장 및 상점가 실태조사 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조의2제1항. 시장의 인정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제1항제3호. 시장의 인정 취소 중 ‘1년 이상’. -/
abbrev bound10s2p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조. 주말시장의 지원 중 ‘5일마다’. -/
abbrev cycle12 (days : Nat) : Prop :=
  days = 5

/-- 제13조의2제1항. 문화관광형시장 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제1항제1호. 문화관광형시장 지정의 해제 중 ‘3개월 이내’. -/
abbrev bound13s2p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조의2제1항제2호. 문화관광형시장 지정의 해제 중 ‘2년 이내’. -/
abbrev bound13s2p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제1항. 임시시장의 개설 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제2항. 임시시장의 개설 중 ‘5일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제14조의2제1항. 임시시장의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2제1항제2호. 임시시장의 폐쇄 중 ‘1년 이상’. -/
abbrev bound14s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조의2제2항. 임시시장의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제2항제3호. 임시시장의 폐쇄 중 ‘1년 이상’. -/
abbrev bound14s2p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제5항. 청년상인의 육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의2제1항. 공유재산의 사용ㆍ수익허가 및 대부에 관한 특례 중 ‘10년 이내’. -/
abbrev bound17s2p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제2항. 국ㆍ공유지 사용료등 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제1항. 상권활성화구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의6제1항. 사업계획의 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제5항제1호. 상업기반시설 현대화사업의 지원 중 ‘5분의 4 이상’. -/
abbrev ratio20p5i1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제20조제5항제2호. 상업기반시설 현대화사업의 지원 중 ‘10분의 9 이상’. -/
abbrev ratio20p5i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 9 * base

/-- 제26조. 공동사업의 활성화 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조의4제6항. 가맹점의 등록 등 중 ‘7일 이내’. -/
abbrev bound26s4p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조의4제6항. 가맹점의 등록 등 중 ‘30일 이내’. -/
abbrev bound26s4p6n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조의5제1항. 가맹점 등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의5제3항. 가맹점 등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의6제1항. 가맹점 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의6제3항. 가맹점 등록의 취소 등 중 ‘5년 이내’. -/
abbrev bound26s6p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조의6제4항. 가맹점 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s6p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의8제1항. 온누리상품권의 유통 실태조사 중 ‘3년마다’. -/
abbrev cycle26s8p1 (years : Nat) : Prop :=
  years = 3

/-- 제26조의8제2항. 온누리상품권의 유통 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의12제1항. 위반행위의 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항제2호. 시장정비사업 대상 시장 중 ‘5년 이상’. -/
abbrev bound31p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제31조제2항. 시장정비사업 대상 시장 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 시장정비사업 대상 시장 중 ‘2분의 1 이상’. -/
abbrev ratio31p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제32조제2항. 시장정비사업 추진위원회 중 ‘5명 이상’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제33조제2항. 시장정비사업추진계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제1항. 동의에 관한 특례 중 ‘5분의 3 이상’. -/
abbrev ratio34p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제34조제1항. 동의에 관한 특례 중 ‘5분의 3 이상’. -/
abbrev ratio34p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제36조제2항. 시장정비사업 심의위원회 중 ‘15명 이내’. -/
abbrev bound36p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제37조제3항. 사업추진계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems37p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제38조제2항. 사업추진계획의 승인 취소 등 중 ‘3년 이내’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조제5항. 사업추진계획의 승인 취소 등 중 ‘2년 이내’. -/
abbrev bound38p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제2항. 사업시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제3항. 사업시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제3항제4호. 사업시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio41p3i4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제41조제3항제5호. 사업시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio41p3i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제44조제1항. 대규모점포의 등록 중 ‘6개월 이내’. -/
abbrev bound44p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조의2. 대규모점포의 등록에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems44s2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제45조제1항. 인접지역을 포함한 시장정비사업에 관한 특례 중 ‘4분의 3 이상’. -/
abbrev ratio45p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제45조제1항. 인접지역을 포함한 시장정비사업에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio45p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제47조제1항. 공설시장의 시장정비사업 특례 중 ‘2분의 1 이상’. -/
abbrev ratio47p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제47조제2항. 공설시장의 시장정비사업 특례 중 ‘5분의 3 이상’. -/
abbrev ratio47p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제53조. 일조 등의 확보를 위한 건축물의 높이제한에 관한 특례 중 ‘4배 이하’. -/
abbrev bound53 (multiple : Nat) : Prop :=
  multiple ≤ 4

/-- 제54조제1항. 도시ㆍ군계획시설 결정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 조정위원회의 구성 등 중 ‘11명 이상 15명 이하’. -/
abbrev bound59p1 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제59조제3항. 조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조제2항. 분쟁의 조정 중 ‘45일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 45

/-- 제62조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound62p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제65조제8항. 상인회 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제8항제4호. 상인회 중 ‘2분의 1 이상’. -/
abbrev ratio65p8i4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제65조제8항제4호. 상인회 중 ‘2분의 1 이상’. -/
abbrev ratio65p8i4n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제67조제2항. 시장관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제68조제1항. 시장관리자의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제68조제1항제2호. 시장관리자의 지정 취소 중 ‘2분의 1 이상’. -/
abbrev ratio68p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제70조의2제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조의3제3항. 온누리상품권 부정유통 신고센터 등 중 ‘1회 이상’. -/
abbrev bound70s3p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제72조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound72p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제72조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제72조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제72조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount72p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제73조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare73 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제74조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제74조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제74조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount74p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TraditionalMarkets
