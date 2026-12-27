import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유통산업발전법 -/

namespace KoreanLaw.Retail

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유통산업» : LegalTerm .retail :=
  ⟨"유통산업", "제2조제1호", "“유통산업”이란 농산물ㆍ임산물ㆍ축산물ㆍ수산물(가공물 및 조리물을 포함한다) 및 공산품의 도매ㆍ소매 및 이를 경영하기 위한 보관ㆍ배송ㆍ포장과 이와 관련된 정보ㆍ용역의 제공 등을 목적으로 하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«매장» : LegalTerm .retail :=
  ⟨"매장", "제2조제2호", "“매장”이란 상품의 판매와 이를 지원하는 용역의 제공에 직접 사용되는 장소를 말한다. 이 경우 매장에 포함되는 용역의 제공 장소의 범위는 대통령령으로 정한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대규모점포» : LegalTerm .retail :=
  ⟨"대규모점포", "제2조제3호", "“대규모점포”란 다음 각 목의 요건을 모두 갖춘 매장을 보유한 점포의 집단으로서 별표에 규정된 것을 말한다.\n가. 하나 또는 대통령령으로 정하는 둘 이상의 연접되어 있는 건물 안에 하나 또는 여러 개로 나누어 설치되는 매장일 것\n나. 상시 운영되는 매장일 것\n다. 매장면적의 합계가 3천제곱미터 이상일 것"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«준대규모점포» : LegalTerm .retail :=
  ⟨"준대규모점포", "제2조제4호", "“준대규모점포”란 다음 각 목의 어느 하나에 해당하는 점포로서 대통령령으로 정하는 것을 말한다.\n가. 대규모점포를 경영하는 회사 또는 그 계열회사(「독점규제 및 공정거래에 관한 법률」에 따른 계열회사를 말한다)가 직영하는 점포\n나. 「독점규제 및 공정거래에 관한 법률」에 따른 상호출자제한기업집단의 계열회사가 직영하는 점포\n다. 가목 및 나목의 회사 또는 계열회사가 제6호가목에 따른 직영점형 체인사업 및 같은 호 나목에 따른 프랜차이즈형 체인사업의 형태로 운영하는 점포"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«임시시장» : LegalTerm .retail :=
  ⟨"임시시장", "제2조제5호", "“임시시장”이란 다수(多數)의 수요자와 공급자가 일정한 기간 동안 상품을 매매하거나 용역을 제공하는 일정한 장소를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«체인사업» : LegalTerm .retail :=
  ⟨"체인사업", "제2조제6호", "“체인사업”이란 같은 업종의 여러 소매점포를 직영(자기가 소유하거나 임차한 매장에서 자기의 책임과 계산하에 직접 매장을 운영하는 것을 말한다. 이하 같다)하거나 같은 업종의 여러 소매점포에 대하여 계속적으로 경영을 지도하고 상품ㆍ원재료 또는 용역을 공급하는 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 직영점형 체인사업\n체인본부가 주로 소매점포를 직영하되, 가맹계약을 체결한 일부 소매점포(이하 이 호에서 “가맹점”이라 한다)에 대하여 상품의 공급 및 경영지도를 계속하는 형태의 체인사업\n나. 프랜차이즈형 체인사업\n독자적인 상품 또는 판매ㆍ경영 기법을 개발한 체인본부가 상호ㆍ판매방법ㆍ매장운영 및 광고방법 등을 결정하고, 가맹점으로 하여금 그 결정과 지도에 따라 운영하도록 하는 형태의 체인사업\n다. 임의가맹점형 체인사업\n체인본부의 계속적인 경영지도 및 체인본부와 가맹점 간의 협업에 의하여 가맹점의 취급품목ㆍ영업방식 등의 표준화사업과 공동구매ㆍ공동판매ㆍ공동시설활용 등 공동사업을 수행하는 형태의 체인사업\n라. 조합형 체인사업\n같은 업종의 소매점들이 「중소기업협동조합법」 제3조에 따른 중소기업협동조합, 「협동조합 기본법」 제15조에 따른 협동조합, 같은 법 제71조에 따른 협동조합연합회, 같은 법 제85조에 따른 사회적협동조합 또는 같은 법 제114조에 따른 사회적협동조합연합회를 설립하여 공동구매ㆍ공동판매ㆍ공동시설활용 등 사업을 수행하는 형태의 체인사업"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«상점가» : LegalTerm .retail :=
  ⟨"상점가", "제2조제7호", "“상점가”란 일정 범위의 가로(街路) 또는 지하도에 대통령령으로 정하는 수 이상의 도매점포ㆍ소매점포 또는 용역점포가 밀집하여 있는 지구를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전문상가단지» : LegalTerm .retail :=
  ⟨"전문상가단지", "제2조제8호", "“전문상가단지”란 같은 업종을 경영하는 여러 도매업자 또는 소매업자가 일정 지역에 점포 및 부대시설 등을 집단으로 설치하여 만든 상가단지를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«무점포판매» : LegalTerm .retail :=
  ⟨"무점포판매", "제2조제9호", "“무점포판매”란 상시 운영되는 매장을 가진 점포를 두지 아니하고 상품을 판매하는 것으로서 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«유통표준코드» : LegalTerm .retail :=
  ⟨"유통표준코드", "제2조제10호", "“유통표준코드”란 상품ㆍ상품포장ㆍ포장용기 또는 운반용기의 표면에 표준화된 체계에 따라 표기된 숫자와 바코드 등으로서 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«유통표준전자문서» : LegalTerm .retail :=
  ⟨"유통표준전자문서", "제2조제11호", "“유통표준전자문서”란 「전자문서 및 전자거래 기본법」 제2조제1호에 따른 전자문서 중 유통부문에 관하여 표준화되어 있는 것으로서 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«판매시점 정보관리시스템» : LegalTerm .retail :=
  ⟨"판매시점 정보관리시스템", "제2조제12호", "“판매시점 정보관리시스템”이란 상품을 판매할 때 활용하는 시스템으로서 광학적 자동판독방식에 따라 상품의 판매ㆍ매입 또는 배송 등에 관한 정보가 수록된 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«물류설비» : LegalTerm .retail :=
  ⟨"물류설비", "제2조제13호", "“물류설비”란 화물의 수송ㆍ포장ㆍ하역ㆍ운반과 이를 관리하는 물류정보처리활동에 사용되는 물품ㆍ기계ㆍ장치 등의 설비를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«도매배송서비스» : LegalTerm .retail :=
  ⟨"도매배송서비스", "제2조제14호", "“도매배송서비스”란 집배송시설을 이용하여 자기의 계산으로 매입한 상품을 도매하거나 위탁받은 상품을 「화물자동차 운수사업법」 제3조 및 제29조에 따른 허가를 받은 자가 수수료를 받고 도매점포 또는 소매점포에 공급하는 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«집배송시설» : LegalTerm .retail :=
  ⟨"집배송시설", "제2조제15호", "“집배송시설”이란 상품의 주문처리ㆍ재고관리ㆍ수송ㆍ보관ㆍ하역ㆍ포장ㆍ가공 등 집하(集荷) 및 배송에 관한 활동과 이를 유기적으로 조정하거나 지원하는 정보처리활동에 사용되는 기계ㆍ장치 등의 일련의 시설을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«공동집배송센터» : LegalTerm .retail :=
  ⟨"공동집배송센터", "제2조제16호", "“공동집배송센터”란 여러 유통사업자 또는 제조업자가 공동으로 사용할 수 있도록 집배송시설 및 부대업무시설이 설치되어 있는 지역 및 시설물을 말한다."⟩

/-- 제7조의5제1항. 설치 선언. -/
def «설치».«유통업상생발전협의회» : Institution .retail :=
  ⟨"유통업상생발전협의회", "제7조의5제1항", .required, "대규모점포 및 준대규모점포(이하 “대규모점포등”이라 한다)와 지역중소유통기업의 균형발전을 협의하기 위하여 특별자치시장ㆍ시장ㆍ군수ㆍ구청장 소속으로 유통업상생발전협의회(이하 “협의회”라 한다)를 둔다."⟩

/-- 제23조제3항. 정의 선언. -/
def «정의».«유통연수기관» : LegalTerm .retail :=
  ⟨"유통연수기관", "제23조제3항", "제2항제3호의 “유통연수기관”이란 다음 각 호의 어느 하나에 해당하는 기관을 말한다.\n1. 「상공회의소법」 제34조에 따른 대한상공회의소(이하 “대한상공회의소”라 한다)\n2. 「산업발전법」 제32조에 따른 한국생산성본부\n3. 유통인력 양성을 위한 대통령령으로 정하는 시설ㆍ인력 및 연수 실적의 기준에 적합한 법인으로서 산업통상부장관이 지정하는 기관"⟩

/-- 제29조제7항. 설치 선언. -/
def «설치».«공동집배송센터» : Institution .retail :=
  ⟨"공동집배송센터", "제29조제7항", .required, "공동집배송센터사업자는 산업통상부령으로 정하는 시설기준 및 운영기준에 따라 공동집배송센터를 설치하고 운영하여야 한다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«유통분쟁조정위원회» : Institution .retail :=
  ⟨"유통분쟁조정위원회", "제36조제1항", .optional, "유통에 관한 다음 각 호의 분쟁을 조정하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따른 행정시를 포함한다. 이하 같다)ㆍ군ㆍ구에 각각 유통분쟁조정위원회(이하 “위원회”라 한다)를 둘 수 있다.\n1. 등록된 대규모점포등과 인근 지역의 도매업자ㆍ소매업자 사이의 영업활동에 관한 분쟁. 다만, 「독점규제 및 공정거래에 관한 법률」을 적용받는 사항은 제외한다.\n2. 등록된 대규모점포등과 중소제조업체 사이의 영업활동에 관한 사항. 다만, 「독점규제 및 공정거래에 관한 법률」을 적용받는 사항은 제외한다.\n3. 등록된 대규모점포등과 인근 지역의 주민 사이의 생활환경에 관한 분쟁\n4. 제12조제1항 각 호에 따른 업무 수행과 관련한 분쟁"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제47조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제46조제4항에 따라 위탁한 업무에 종사하는 대한상공회의소의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제51조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제49조 또는 제50조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 대규모점포등의 개설등록 및 변경등록 중 ‘10분의 1이상’. -/
abbrev ratio8p3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제8조제6항. 대규모점포등의 개설등록 및 변경등록 중 ‘20일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제10조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항제1호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항제2호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 대규모점포등개설자의 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항제1호. 대규모점포등개설자의 업무 등 중 ‘2분의 1 이상’. -/
abbrev ratio12p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제12조제2항제2호. 대규모점포등개설자의 업무 등 중 ‘2분의 1 이상’. -/
abbrev ratio12p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제12조의3제6항. 대규모점포등의 관리비 등 중 ‘1개월 이내’. -/
abbrev bound12s3p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조의5제1항. 대규모점포등관리자의 회계감사 중 ‘1회 이상’. -/
abbrev bound12s5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제12조의5제1항. 대규모점포등관리자의 회계감사 중 ‘3분의 2 이상’. -/
abbrev ratio12s5p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조의5제1항. 대규모점포등관리자의 회계감사 중 ‘매년’의 주기. -/
abbrev annual12s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조의5제2항. 대규모점포등관리자의 회계감사 중 ‘1개월 이내’. -/
abbrev bound12s5p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조의5제4항. 대규모점포등관리자의 회계감사 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의6제1항. 관리규정 중 ‘3분의 2 이상’. -/
abbrev ratio12s6p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제1항. 대규모점포등개설자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4. 영업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의4. 영업정지 중 ‘1개월 이내’. -/
abbrev bound13s4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조의4제1호. 영업정지 중 ‘1년 이내’. -/
abbrev bound13s4i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조의4제1호. 영업정지 중 ‘3회 이상’. -/
abbrev bound13s4i1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제13조의4제1호. 영업정지 중 ‘1년 이내’. -/
abbrev bound13s4i1n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조의4제1호. 영업정지 중 ‘3회 이상’. -/
abbrev bound13s4i1n4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제15조제2항. 분야별 발전시책 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제17조의2제1항. 중소유통공동도매물류센터에 대한 지원 중 ‘10인 이상’. -/
abbrev bound17s2p1 (people : Nat) : Prop :=
  people ≥ 10

/-- 제18조제3항. 상점가진흥조합 중 ‘3분의 2 이상’. -/
abbrev ratio18p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제3항. 상점가진흥조합 중 ‘2분의 1 이상’. -/
abbrev ratio18p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제18조제3항. 상점가진흥조합 중 ‘5분의 3 이상’. -/
abbrev ratio18p3n3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제20조제1항. 전문상가단지 건립의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 유통전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제5항. 유통전문인력의 양성 중 ‘3개월 이내’. -/
abbrev bound23p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제6항. 유통관리사 중 ‘6개월 이내’. -/
abbrev bound24p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제2항. 인ㆍ허가등의 의제 중 ‘30일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조제2항. 공동집배송센터의 신탁개발 중 ‘14일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제33조제2항. 시정명령 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항제2호. 시정명령 및 지정취소 중 ‘3년 이내’. -/
abbrev bound33p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제2항. 유통분쟁조정위원회 중 ‘11명 이상 15명 이하’. -/
abbrev bound36p2 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제37조제2항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제37조제3항. 분쟁의 조정 중 ‘15일 이내’. -/
abbrev bound37p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제4항. 분쟁의 조정 중 ‘30일 이내’. -/
abbrev bound37p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound39p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제44조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item3 item4 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item7

/-- 제49조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item2s8 item2s9 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item2s8 ∨ item2s9 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제52조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Retail
