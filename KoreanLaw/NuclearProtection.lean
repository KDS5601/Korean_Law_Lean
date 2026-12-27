import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력시설 등의 방호 및 방사능 방재 대책법 -/

namespace KoreanLaw.NuclearProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«핵물질» : LegalTerm .nuclearProtection :=
  ⟨"핵물질", "제2조제1항제1호", "“핵물질”이란 우라늄, 토륨 등 원자력을 발생할 수 있는 물질과 우라늄광, 토륨광, 그 밖의 핵연료물질의 원료가 되는 물질 중 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«원자력시설» : LegalTerm .nuclearProtection :=
  ⟨"원자력시설", "제2조제1항제2호", "“원자력시설”이란 발전용 원자로, 연구용 원자로, 핵연료 주기시설, 방사성폐기물의 저장ㆍ처리ㆍ처분시설, 핵물질 사용시설, 그 밖에 대통령령으로 정하는 원자력 이용과 관련된 시설을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«물리적방호» : LegalTerm .nuclearProtection :=
  ⟨"물리적방호", "제2조제1항제3호", "“물리적방호”란 핵물질과 원자력시설에 대한 안팎의 위협을 사전에 방지하고, 위협이 발생한 경우 신속하게 탐지하여 적절한 대응조치를 하며, 사고로 인한 피해를 최소화하기 위한 모든 조치를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«불법이전» : LegalTerm .nuclearProtection :=
  ⟨"불법이전", "제2조제1항제4호", "“불법이전”이란 정당한 권한 없이 핵물질을 수수(授受)ㆍ소지ㆍ소유ㆍ보관ㆍ사용ㆍ운반ㆍ개조ㆍ처분 또는 분산하는 것을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«사보타주» : LegalTerm .nuclearProtection :=
  ⟨"사보타주", "제2조제1항제5호", "“사보타주”란 정당한 권한 없이 방사성물질을 배출하거나 방사선을 노출하여 사람의 건강ㆍ안전 및 재산 또는 환경을 위태롭게 할 수 있는 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 핵물질 또는 원자력시설을 파괴ㆍ손상하거나 그 원인을 제공하는 행위\n나. 원자력시설의 정상적인 운전을 방해하거나 방해를 시도하는 행위"⟩

/-- 제2조제1항제5호의2. 정의 선언. -/
def «정의».«원자력시설 컴퓨터 및 정보시스템» : LegalTerm .nuclearProtection :=
  ⟨"원자력시설 컴퓨터 및 정보시스템", "제2조제1항제5호의2", "“원자력시설 컴퓨터 및 정보시스템”이란 원자력시설의 전자적 제어ㆍ관리시스템 및 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망을 말한다."⟩

/-- 제2조제1항제5호의3. 정의 선언. -/
def «정의».«전자적 침해행위» : LegalTerm .nuclearProtection :=
  ⟨"전자적 침해행위", "제2조제1항제5호의3", "“전자적 침해행위”란 사용ㆍ저장 중인 핵물질의 불법이전과 원자력시설 및 핵물질의 사보타주를 야기하기 위하여 해킹, 컴퓨터바이러스, 논리ㆍ메일폭탄, 서비스거부 또는 고출력 전자기파 등의 방법으로 원자력시설 컴퓨터 및 정보시스템을 공격하는 행위를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«위협» : LegalTerm .nuclearProtection :=
  ⟨"위협", "제2조제1항제6호", "“위협”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 사보타주\n나. 전자적 침해행위\n다. 사람의 생명ㆍ신체를 해치거나 재산ㆍ환경에 손해를 끼치기 위하여 핵물질을 사용하는 것\n라. 사람, 법인, 공공기관, 국제기구 또는 국가에 대하여 어떤 행위를 강요하기 위하여 핵물질을 취득하는 것"⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«방사선비상» : LegalTerm .nuclearProtection :=
  ⟨"방사선비상", "제2조제1항제7호", "“방사선비상”이란 방사성물질 또는 방사선이 누출되거나 누출될 우려가 있어 긴급한 대응 조치가 필요한 상황을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«방사능재난» : LegalTerm .nuclearProtection :=
  ⟨"방사능재난", "제2조제1항제8호", "“방사능재난”이란 방사선비상이 국민의 생명과 재산 및 환경에 피해를 줄 수 있는 상황으로 확대되어 국가적 차원의 대처가 필요한 재난을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«방사선비상계획구역» : LegalTerm .nuclearProtection :=
  ⟨"방사선비상계획구역", "제2조제1항제9호", "“방사선비상계획구역”이란 원자력시설에서 방사선비상 또는 방사능재난이 발생할 경우 주민 보호 등을 위하여 비상대책을 집중적으로 마련할 필요가 있어 제20조의2에 따라 설정된 구역으로서 다음 각 목의 구역을 말한다.\n가. 예방적보호조치구역: 원자력시설에서 방사선비상이 발생할 경우 사전에 주민을 소개(疏開)하는 등 예방적으로 주민보호 조치를 실시하기 위하여 정하는 구역\n나. 긴급보호조치계획구역: 원자력시설에서 방사선비상 또는 방사능재난이 발생할 경우 방사능영향평가 또는 환경감시 결과를 기반으로 하여 구호와 대피 등 주민에 대한 긴급보호 조치를 위하여 정하는 구역"⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«원자력사업자» : LegalTerm .nuclearProtection :=
  ⟨"원자력사업자", "제2조제1항제10호", "“원자력사업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「원자력안전법」 제10조에 따라 발전용 원자로 및 관계시설의 건설허가를 받은 자\n나. 「원자력안전법」 제20조에 따라 발전용 원자로 및 관계시설의 운영허가를 받은 자\n다. 「원자력안전법」 제30조에 따라 연구용 또는 교육용 원자로 및 관계시설의 건설허가를 받은 자\n라. 「원자력안전법」 제30조의2에 따라 연구용 또는 교육용 원자로 및 관계시설의 운영허가를 받은 자\n마. 「원자력안전법」 제31조에 따라 대한민국의 항구에 입항(入港) 또는 출항(出港)의 신고를 한 외국원자력선운항자\n바. 「원자력안전법」 제35조제1항에 따라 핵연료주기시설의 건설허가를 받은 자\n사. 「원자력안전법」 제39조의4제1항에 따라 핵연료주기시설의 운영허가를 받은 자\n아. 「원자력안전법」 제45조에 따라 핵연료물질의 사용 또는 소지 허가를 받은 자 중에서 「원자력안전위원회의 설치 및 운영에 관한 법률」 제3조에 따른 원자력안전위원회(이하 “원자력안전위원회”라 한다)가 정하여 고시하는 자\n자. 「원자력안전법」 제63조에 따라 방사성폐기물의 저장ㆍ처리ㆍ처분시설 및 그 부속시설의 건설ㆍ운영허가를 받은 자\n차. 그 밖에 방사성물질, 핵물질 또는 원자력시설의 방호와 재난대책을 수립ㆍ시행할 필요가 있어 대통령령으로 정하는 자"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«원자력시설등의 물리적방호협의회» : Institution .nuclearProtection :=
  ⟨"원자력시설등의 물리적방호협의회", "제5조제1항", .required, "원자력시설등의 물리적방호에 관한 국가의 중요 정책을 심의하기 위하여 원자력안전위원회 소속으로 원자력시설등의 물리적방호협의회(이하 “방호협의회”라 한다)를 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 방호협의회» : Institution .nuclearProtection :=
  ⟨"시ㆍ군ㆍ구 방호협의회", "제7조제1항", .required, "대통령령으로 정하는 원자력시설등이 있는 지방자치단체에 소관 원자력시설등의 물리적방호에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 시ㆍ도 방호협의회를 두고, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구 방호협의회를 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«시ㆍ도 방호협의회» : Institution .nuclearProtection :=
  ⟨"시ㆍ도 방호협의회", "제7조제1항", .required, "대통령령으로 정하는 원자력시설등이 있는 지방자치단체에 소관 원자력시설등의 물리적방호에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 시ㆍ도 방호협의회를 두고, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구 방호협의회를 둔다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«중앙방사능방재대책본부» : Institution .nuclearProtection :=
  ⟨"중앙방사능방재대책본부", "제25조제1항", .required, "원자력안전위원회는 방사능방재에 관한 긴급대응조치를 하기 위하여 그 소속으로 중앙방사능방재대책본부(이하 “중앙본부”라 한다)를 설치하여야 한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 방사능방재대책본부» : Institution .nuclearProtection :=
  ⟨"시ㆍ군ㆍ구 방사능방재대책본부", "제27조제1항", .required, "방사선비상계획구역의 전부 또는 일부를 관할하는 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장은 제21조제1항제1호에 따른 방사선비상의 보고를 받거나 제24조제1항에 따른 방사능재난의 발생을 통보받은 경우에는 시ㆍ도 방사능방재대책본부 및 시ㆍ군ㆍ구 방사능방재대책본부(이하 “지역본부”라 한다)를 각각 설치하여야 한다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«현장방사능방재지휘센터» : Institution .nuclearProtection :=
  ⟨"현장방사능방재지휘센터", "제28조제1항", .required, "원자력안전위원회는 방사능재난등의 신속한 지휘 및 상황 관리, 재난정보의 수집과 통보를 위하여 발전용 원자로나 그 밖에 대통령령으로 정하는 원자력시설이 있는 인접 지역에 현장방사능방재지휘센터(이하 “현장지휘센터”라 한다)를 설치하여야 한다."⟩

/-- 제28조제3항. 설치 선언. -/
def «설치».«연합정보센터» : Institution .nuclearProtection :=
  ⟨"연합정보센터", "제28조제3항", .qualified, "현장지휘센터에는 다음 각 호의 기관을 설치ㆍ운영한다. 다만, 현장지휘센터가 운영되기 전까지는 원자력안전위원회에 제1호의 연합정보센터를 설치ㆍ운영한다.\n1. 방사능재난등의 정보를 정확하고 통일적으로 제공하기 위한 연합정보센터\n2. 환경 방사선 및 방사능 감시를 위한 합동방사선감시센터\n3. 현장 방사선 비상진료 활동을 위한 합동방사선비상진료센터"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«방사능방호기술지원본부» : Institution .nuclearProtection :=
  ⟨"방사능방호기술지원본부", "제32조제1항", .required, "방사능재난이 발생하였을 때에 방사능재난의 수습에 필요한 기술적 사항을 지원하기 위하여 「한국원자력안전기술원법」에 따른 한국원자력안전기술원의 장 소속으로 방사능방호기술지원본부(이하 “기술지원본부”라 한다)를 둔다."⟩

/-- 제32조제2항. 설치 선언. -/
def «설치».«방사선비상의료지원본부» : Institution .nuclearProtection :=
  ⟨"방사선비상의료지원본부", "제32조제2항", .required, "방사능재난으로 인하여 발생한 방사선 상해자 또는 상해 우려자에 대한 의료상의 조치를 위하여 「방사선 및 방사성동위원소 이용진흥법」 제13조의2에 따른 한국원자력의학원의 장 소속으로 방사선비상의료지원본부(이하 “의료지원본부”라 한다)를 둔다."⟩

/-- 제32조제3항. 설치 선언. -/
def «설치».«주민보호지원본부» : Institution .nuclearProtection :=
  ⟨"주민보호지원본부", "제32조제3항", .required, "제30조제1항 후단에 따른 결정사항의 시행에 필요한 지원을 하기 위하여 행정안전부장관 소속으로 주민보호지원본부를 둔다. 이 경우 주민보호지원본부의 구성ㆍ운영에 필요한 사항은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 물리적방호체제의 수립 등. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제51조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제49조 또는 제50조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 물리적방호시책의 마련 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5

/-- 제12조제2항. 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제13조의2제2항. 국제운송방호의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 방사능재난의 선포 및 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 방사능방재훈련 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제38조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 방사능재난 사후대책의 실시 등 중 각 호의 결합(모두). -/
abbrev allItems42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제43조제2항. 재난 조사 등 중 ‘6명 이상 9명 이하’. -/
abbrev bound43p2 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 9

/-- 제43조제4항. 재난 조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조제2항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제47조제3항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제47조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제4항제1호. 벌칙 중 ‘2년 이상’. -/
abbrev bound47p4i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제47조제4항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound47p4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제47조제5항. 벌칙 중 ‘7년 이하’. -/
abbrev bound47p5 (years : Nat) : Prop :=
  years ≤ 7

/-- 제47조제5항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount47p5 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제47조제6항제1호. 벌칙 중 ‘10년 이상’. -/
abbrev bound47p6i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조제6항제2호. 벌칙 중 ‘7년 이상’. -/
abbrev bound47p6i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제47조제6항제3호. 벌칙 중 ‘2년 이상’. -/
abbrev bound47p6i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제47조제7항. 벌칙 중 ‘10년 이하’. -/
abbrev bound47p7 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제8항. 벌칙 중 ‘3년 이상’. -/
abbrev bound47p8 (years : Nat) : Prop :=
  years ≥ 3

/-- 제47조제8항. 벌칙 중 ‘5년 이상’. -/
abbrev bound47p8n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조제10항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p10 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 벌칙 중 ‘10년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조. 벌칙 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.NuclearProtection
