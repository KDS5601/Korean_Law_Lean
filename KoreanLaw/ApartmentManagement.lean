import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공동주택관리법 -/

namespace KoreanLaw.ApartmentManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .apartmentManagement :=
  ⟨"공동주택", "제2조제1항제1호", "“공동주택”이란 다음 각 목의 주택 및 시설을 말한다. 이 경우 일반인에게 분양되는 복리시설은 제외한다.\n가. 「주택법」 제2조제3호에 따른 공동주택\n나. 「건축법」 제11조에 따른 건축허가를 받아 주택 외의 시설과 주택을 동일 건축물로 건축하는 건축물\n다. 「주택법」 제2조제13호에 따른 부대시설 및 같은 조 제14호에 따른 복리시설"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«의무관리대상 공동주택» : LegalTerm .apartmentManagement :=
  ⟨"의무관리대상 공동주택", "제2조제1항제2호", "“의무관리대상 공동주택”이란 해당 공동주택을 전문적으로 관리하는 자를 두고 자치 의결기구를 의무적으로 구성하여야 하는 등 일정한 의무가 부과되는 공동주택으로서, 다음 각 목 중 어느 하나에 해당하는 공동주택을 말한다.\n가. 300세대 이상의 공동주택\n나. 150세대 이상으로서 승강기가 설치된 공동주택\n다. 150세대 이상으로서 중앙집중식 난방방식(지역난방방식을 포함한다)의 공동주택\n라. 「건축법」 제11조에 따른 건축허가를 받아 주택 외의 시설과 주택을 동일 건축물로 건축한 건축물로서 주택이 150세대 이상인 건축물\n마. 가목부터 라목까지에 해당하지 아니하는 공동주택 중 입주자등이 대통령령으로 정하는 기준에 따라 동의하여 정하는 공동주택"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«공동주택단지» : LegalTerm .apartmentManagement :=
  ⟨"공동주택단지", "제2조제1항제3호", "“공동주택단지”란 「주택법」 제2조제12호에 따른 주택단지를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«혼합주택단지» : LegalTerm .apartmentManagement :=
  ⟨"혼합주택단지", "제2조제1항제4호", "“혼합주택단지”란 분양을 목적으로 한 공동주택과 임대주택이 함께 있는 공동주택단지를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«입주자» : LegalTerm .apartmentManagement :=
  ⟨"입주자", "제2조제1항제5호", "“입주자”란 공동주택의 소유자 또는 그 소유자를 대리하는 배우자 및 직계존비속(直系尊卑屬)을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .apartmentManagement :=
  ⟨"사용자", "제2조제1항제6호", "“사용자”란 공동주택을 임차하여 사용하는 사람(임대주택의 임차인은 제외한다) 등을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«입주자등» : LegalTerm .apartmentManagement :=
  ⟨"입주자등", "제2조제1항제7호", "“입주자등”이란 입주자와 사용자를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«입주자대표회의» : LegalTerm .apartmentManagement :=
  ⟨"입주자대표회의", "제2조제1항제8호", "“입주자대표회의”란 공동주택의 입주자등을 대표하여 관리에 관한 주요사항을 결정하기 위하여 제14조에 따라 구성하는 자치 의결기구를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«관리규약» : LegalTerm .apartmentManagement :=
  ⟨"관리규약", "제2조제1항제9호", "“관리규약”이란 공동주택의 입주자등을 보호하고 주거생활의 질서를 유지하기 위하여 제18조제2항에 따라 입주자등이 정하는 자치규약을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .apartmentManagement :=
  ⟨"관리주체", "제2조제1항제10호", "“관리주체”란 공동주택을 관리하는 다음 각 목의 자를 말한다.\n가. 제6조제1항에 따른 자치관리기구의 대표자인 공동주택의 관리사무소장\n나. 제13조제1항에 따라 관리업무를 인계하기 전의 사업주체\n다. 주택관리업자\n라. 임대사업자\n마.「민간임대주택에 관한 특별법」 제2조제11호에 따른 주택임대관리업자(시설물 유지ㆍ보수ㆍ개량 및 그 밖의 주택관리 업무를 수행하는 경우에 한정한다)"⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«주택관리사보» : LegalTerm .apartmentManagement :=
  ⟨"주택관리사보", "제2조제1항제11호", "“주택관리사보”란 제67조제1항에 따라 주택관리사보 합격증서를 발급받은 사람을 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«주택관리사» : LegalTerm .apartmentManagement :=
  ⟨"주택관리사", "제2조제1항제12호", "“주택관리사”란 제67조제2항에 따라 주택관리사 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«주택관리사등» : LegalTerm .apartmentManagement :=
  ⟨"주택관리사등", "제2조제1항제13호", "“주택관리사등”이란 주택관리사보와 주택관리사를 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«주택관리업» : LegalTerm .apartmentManagement :=
  ⟨"주택관리업", "제2조제1항제14호", "“주택관리업”이란 공동주택을 안전하고 효율적으로 관리하기 위하여 입주자등으로부터 의무관리대상 공동주택의 관리를 위탁받아 관리하는 업(業)을 말한다."⟩

/-- 제2조제1항제15호. 정의 선언. -/
def «정의».«주택관리업자» : LegalTerm .apartmentManagement :=
  ⟨"주택관리업자", "제2조제1항제15호", "“주택관리업자”란 주택관리업을 하는 자로서 제52조제1항에 따라 등록한 자를 말한다."⟩

/-- 제2조제1항제18호. 정의 선언. -/
def «정의».«장기수선계획» : LegalTerm .apartmentManagement :=
  ⟨"장기수선계획", "제2조제1항제18호", "“장기수선계획”이란 공동주택을 오랫동안 안전하고 효율적으로 사용하기 위하여 필요한 주요 시설의 교체 및 보수 등에 관하여 제29조제1항에 따라 수립하는 장기계획을 말한다."⟩

/-- 제2조제1항제19호. 정의 선언. -/
def «정의».«임대주택» : LegalTerm .apartmentManagement :=
  ⟨"임대주택", "제2조제1항제19호", "“임대주택”이란 「민간임대주택에 관한 특별법」에 따른 민간임대주택 및 「공공주택 특별법」에 따른 공공임대주택을 말한다."⟩

/-- 제2조제1항제20호. 정의 선언. -/
def «정의».«임대사업자» : LegalTerm .apartmentManagement :=
  ⟨"임대사업자", "제2조제1항제20호", "“임대사업자”란 「민간임대주택에 관한 특별법」 제2조제7호에 따른 임대사업자 및 「공공주택 특별법」 제4조제1항에 따른 공공주택사업자를 말한다."⟩

/-- 제2조제1항제21호. 정의 선언. -/
def «정의».«임차인대표회의» : LegalTerm .apartmentManagement :=
  ⟨"임차인대표회의", "제2조제1항제21호", "“임차인대표회의”란 「민간임대주택에 관한 특별법」 제52조에 따른 임차인대표회의 및 「공공주택 특별법」 제50조에 따라 준용되는 임차인대표회의를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .apartmentManagement :=
  ⟨"선거관리위원회", "제15조제1항", .required, "입주자등은 동별 대표자나 입주자대표회의의 임원을 선출하거나 해임하기 위하여 선거관리위원회(이하 “선거관리위원회”라 한다)를 구성한다."⟩

/-- 제20조제7항. 설치 선언. -/
def «설치».«층간소음관리위원회» : Institution .apartmentManagement :=
  ⟨"층간소음관리위원회", "제20조제7항", .qualified, "입주자등은 층간소음에 따른 분쟁을 예방하고 조정하기 위하여 관리규약으로 정하는 바에 따라 다음 각 호의 업무를 수행하는 공동주택 층간소음관리위원회(이하 “층간소음관리위원회”라 한다)를 구성ㆍ운영할 수 있다. 다만, 제2조제1항제2호에 따른 의무관리대상 공동주택 중 대통령령으로 정하는 규모 이상인 경우에는 층간소음관리위원회를 구성하여야 한다.\n1. 층간소음 민원의 청취 및 사실관계 확인\n2. 분쟁의 자율적인 중재 및 조정\n3. 층간소음 예방을 위한 홍보 및 교육\n4. 그 밖에 층간소음 분쟁 방지 및 예방을 위하여 관리규약으로 정하는 업무"⟩

/-- 제39조제1항. 설치 선언. -/
def «설치».«하자심사ㆍ분쟁조정위원회» : Institution .apartmentManagement :=
  ⟨"하자심사ㆍ분쟁조정위원회", "제39조제1항", .required, "제36조부터 제38조까지에 따른 담보책임 및 하자보수 등과 관련한 제2항의 사무를 관장하기 위하여 국토교통부에 하자심사ㆍ분쟁조정위원회(이하 “하자분쟁조정위원회”라 한다)를 둔다."⟩

/-- 제40조제2항. 설치 선언. -/
def «설치».«분과위원회» : Institution .apartmentManagement :=
  ⟨"분과위원회", "제40조제2항", .required, "하자분쟁조정위원회에 하자 여부 판정, 분쟁조정 및 분쟁재정을 전문적으로 다루는 분과위원회를 둔다."⟩

/-- 제40조제6항. 설치 선언. -/
def «설치».«소위원회» : Institution .apartmentManagement :=
  ⟨"소위원회", "제40조제6항", .optional, "위원장은 분과위원회별로 사건의 심리 등을 위하여 전문분야 등을 고려하여 3명 이상 5명 이하의 위원으로 소위원회를 구성할 수 있다. 이 경우 위원장이 해당 분과위원회 위원 중에서 소위원회의 위원장(이하 “소위원장”이라 한다)을 지명한다."⟩

/-- 제68조제1항. 설치 선언. -/
def «설치».«주택관리사보 시험위원회» : Institution .apartmentManagement :=
  ⟨"주택관리사보 시험위원회", "제68조제1항", .optional, "제67조제1항에 따른 주택관리사보 자격시험과 관련한 다음 각 호의 사항을 심의하기 위하여 제89조제2항제6호에 따른 자격시험의 시행기관에 주택관리사보 시험위원회를 둘 수 있다.\n1. 주택관리사보 자격시험 과목의 조정 등 시험에 관한 사항\n2. 시험 선발인원 및 합격기준의 결정에 관한 사항\n3. 그 밖에 주택관리사보 자격시험과 관련한 중요 사항"⟩

/-- 제71조제1항. 설치 선언. -/
def «설치».«중앙 공동주택관리 분쟁조정위원회» : Institution .apartmentManagement :=
  ⟨"중앙 공동주택관리 분쟁조정위원회", "제71조제1항", .qualified, "공동주택관리 분쟁(제36조 및 제37조에 따른 공동주택의 하자담보책임 및 하자보수 등과 관련한 분쟁은 제외한다. 이하 이 장에서 같다)을 조정하기 위하여 국토교통부에 중앙 공동주택관리 분쟁조정위원회(이하 “중앙분쟁조정위원회”라 한다)를 두고, 시ㆍ군ㆍ구(자치구를 말하며, 이하 같다)에 지방 공동주택관리 분쟁조정위원회(이하 “지방분쟁조정위원회”라 한다)를 둔다. 다만, 공동주택 비율이 낮은 시ㆍ군ㆍ구로서 국토교통부장관이 인정하는 시ㆍ군ㆍ구의 경우에는 지방분쟁조정위원회를 두지 아니할 수 있다."⟩

/-- 제71조제1항. 설치 선언. -/
def «설치».«지방 공동주택관리 분쟁조정위원회» : Institution .apartmentManagement :=
  ⟨"지방 공동주택관리 분쟁조정위원회", "제71조제1항", .qualified, "공동주택관리 분쟁(제36조 및 제37조에 따른 공동주택의 하자담보책임 및 하자보수 등과 관련한 분쟁은 제외한다. 이하 이 장에서 같다)을 조정하기 위하여 국토교통부에 중앙 공동주택관리 분쟁조정위원회(이하 “중앙분쟁조정위원회”라 한다)를 두고, 시ㆍ군ㆍ구(자치구를 말하며, 이하 같다)에 지방 공동주택관리 분쟁조정위원회(이하 “지방분쟁조정위원회”라 한다)를 둔다. 다만, 공동주택 비율이 낮은 시ㆍ군ㆍ구로서 국토교통부장관이 인정하는 시ㆍ군ㆍ구의 경우에는 지방분쟁조정위원회를 두지 아니할 수 있다."⟩

/-- 제93조의2제1항. 설치 선언. -/
def «설치».«공동주택 관리비리 신고센터» : Institution .apartmentManagement :=
  ⟨"공동주택 관리비리 신고센터", "제93조의2제1항", .optional, "국토교통부장관은 공동주택 관리비리와 관련된 불법행위 신고의 접수ㆍ처리 등에 관한 업무를 효율적으로 수행하기 위하여 공동주택 관리비리 신고센터(이하 “신고센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 분할관리 시 관리 필요성 인정과 분할 단위별 최소 세대 수. -/
abbrev splitManagement (needed : Prop) (smallestUnit : Nat) : Prop :=
  needed ∧ 500 ≤ smallestUnit

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 자치관리 중 ‘6개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의2제1항. 의무관리대상 공동주택 전환 등 중 ‘10분의 1 이상’. -/
abbrev ratio10s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제10조의2제2항. 의무관리대상 공동주택 전환 등 중 ‘3개월 이내’. -/
abbrev bound10s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조의2제2항. 의무관리대상 공동주택 전환 등 중 ‘3개월 이내’. -/
abbrev bound10s2p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조의2제3항. 의무관리대상 공동주택 전환 등 중 ‘6개월 이내’. -/
abbrev bound10s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의2제5항. 의무관리대상 공동주택 전환 등 중 ‘10일 이내’. -/
abbrev bound10s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제2항. 관리의 이관 중 ‘3개월 이내’. -/
abbrev bound11p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제4항. 관리의 이관 중 ‘7일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제1항. 관리업무의 인계 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 입주자대표회의의 구성 등 중 ‘4명 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제14조제4항. 입주자대표회의의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항. 동별 대표자 등의 선거관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 입주자대표회의의 구성원 등 교육 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4s2 ∧ item5 ∧ item6 ∧ item7

/-- 제19조제1항. 관리규약 등의 신고 중 ‘10분의 1 이상’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제19조제2항. 관리규약 등의 신고 중 ‘7일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조제1항. 회계감사 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조제1항. 회계감사 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조제1항제1호. 회계감사 중 ‘3분의 2 이상’. -/
abbrev ratio26p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조제3항. 회계감사 중 ‘1개월 이내’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제26조제4항. 회계감사 중 ‘10분의 1 이상’. -/
abbrev ratio26p4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제26조제5항. 회계감사 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제6항. 회계감사 중 ‘1개월 이내’. -/
abbrev bound26p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제28조. 계약서의 공개 중 ‘1개월 이내’. -/
abbrev bound28 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조제1항. 장기수선계획 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 장기수선계획 중 ‘3년마다’. -/
abbrev cycle29p2 (years : Nat) : Prop :=
  years = 3

/-- 제33조제3항. 안전점검 중 ‘매년’의 주기. -/
abbrev annual33p3 (years : Nat) : Prop :=
  years = 1

/-- 제35조제1항. 행위허가 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제38조제2항. 하자보수보증금의 예치 및 사용 중 ‘30일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제3항. 하자보수보증금의 예치 및 사용 중 ‘30일 이내’. -/
abbrev bound38p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제4항. 하자보수보증금의 예치 및 사용 중 ‘매년’의 주기. -/
abbrev annual38p4 (years : Nat) : Prop :=
  years = 1

/-- 제40조제1항. 하자분쟁조정위원회의 구성 등 중 ‘60명 이내’. -/
abbrev bound40p1 (people : Nat) : Prop :=
  people ≤ 60

/-- 제40조제3항. 하자분쟁조정위원회의 구성 등 중 ‘9명 이상 15명 이하’. -/
abbrev bound40p3 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제40조제4항. 하자분쟁조정위원회의 구성 등 중 ‘1명 이상’. -/
abbrev bound40p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제40조제6항. 하자분쟁조정위원회의 구성 등 중 ‘3명 이상 5명 이하’. -/
abbrev bound40p6 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 5

/-- 제40조제7항. 하자분쟁조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조제7항. 하자분쟁조정위원회의 구성 등 중 ‘9명 이상’. -/
abbrev bound40p7 (people : Nat) : Prop :=
  people ≥ 9

/-- 제40조제7항제3호. 하자분쟁조정위원회의 구성 등 중 ‘6년 이상’. -/
abbrev bound40p7i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제40조제7항제4호. 하자분쟁조정위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound40p7i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제40조제7항제5호. 하자분쟁조정위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound40p7i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제40조제7항제6호. 하자분쟁조정위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound40p7i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제41조제1항. 위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제41조제1항제6호. 위원의 제척 등 중 ‘3년 이내’. -/
abbrev bound41p1i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항제7호. 위원의 제척 등 중 ‘3년 이내’. -/
abbrev bound41p1i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항제8호. 위원의 제척 등 중 ‘3년 이내’. -/
abbrev bound41p1i8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제2항. 하자분쟁조정위원회 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes42p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제42조의2제1항. 대리인 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제4항. 하자심사 등 중 ‘30일 이내’. -/
abbrev bound43p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제7항. 하자심사 등 중 ‘3분의 2 이상’. -/
abbrev ratio43p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제43조제7항. 하자심사 등 중 ‘3분의 2 이상’. -/
abbrev ratio43p7n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제44조제2항. 분쟁조정 중 ‘30일 이내’. -/
abbrev bound44p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조의2제7항. 분쟁재정 중 ‘60일 이내’. -/
abbrev bound44s2p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제45조제3항. 조정등의 처리기간 등 중 ‘30일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조제2항. 조정등의 신청의 통지 등 중 ‘10일 이내’. -/
abbrev bound46p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제48조제2항. 하자진단 및 감정 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제3항. 주택관리업의 등록 중 ‘3분의 1 이상’. -/
abbrev ratio52p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제52조제3항제1호. 주택관리업의 등록 중 ‘2억원 이상’(원 단위). -/
abbrev amount52p3i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제53조제1항. 주택관리업의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제53조제1항. 주택관리업의 등록말소 등 중 ‘1년 이내’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제1항. 주택관리업의 등록말소 등 중 ‘1년 이내’. -/
abbrev bound53p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제1항제2호. 주택관리업의 등록말소 등 중 ‘2회 이상’. -/
abbrev bound53p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제53조제2항. 주택관리업의 등록말소 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조제1항. 관리사무소장의 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 관리사무소장의 업무에 대한 부당 간섭 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조의2제3항. 경비원 등 근로자의 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제3항. 관리사무소장의 손해배상책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제4항. 관리사무소장의 손해배상책임 중 ‘3년 이내’. -/
abbrev bound66p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제4항. 주택관리사등의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제69조제1항. 주택관리사등의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제69조제1항. 주택관리사등의 자격취소 등 중 ‘1년 이내’. -/
abbrev bound69p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제2항. 주택관리업자 등의 교육 중 ‘5년 이내’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제70조제3항. 주택관리업자 등의 교육 중 ‘3년마다’. -/
abbrev cycle70p3 (years : Nat) : Prop :=
  years = 3

/-- 제73조제1항. 중앙분쟁조정위원회의 구성 등 중 ‘15명 이내’. -/
abbrev bound73p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제73조제2항. 중앙분쟁조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제73조제2항. 중앙분쟁조정위원회의 구성 등 중 ‘3명 이상’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제73조제2항제3호. 중앙분쟁조정위원회의 구성 등 중 ‘6년 이상’. -/
abbrev bound73p2i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제73조제2항제4호. 중앙분쟁조정위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound73p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제73조제2항제5호. 중앙분쟁조정위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound73p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제73조제6항. 중앙분쟁조정위원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes73p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제74조제3항. 분쟁조정의 신청 및 조정 등 중 ‘30일 이내’. -/
abbrev bound74p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조제3항. 분쟁조정의 신청 및 조정 등 중 ‘30일 이내’. -/
abbrev bound74p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조제4항. 분쟁조정의 신청 및 조정 등 중 ‘30일 이내’. -/
abbrev bound74p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조제4항. 분쟁조정의 신청 및 조정 등 중 ‘30일 이내’. -/
abbrev bound74p4n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제81조제6항제1호. 협회의 설립 등 중 ‘5분의 1 이상’. -/
abbrev ratio81p6i1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제82조제5항. 공제사업 중 ‘매년’의 주기. -/
abbrev annual82p5 (years : Nat) : Prop :=
  years = 1

/-- 제85조의2제2항. 층간소음 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation85s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제87조제1항. 공동주택 우수관리단지 선정 중 ‘매년’의 주기. -/
abbrev annual87p1 (years : Nat) : Prop :=
  years = 1

/-- 제93조제1항. 공동주택관리에 관한 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제93조제2항. 공동주택관리에 관한 감독 중 ‘10분의 2 이상’. -/
abbrev ratio93p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제93조의2제4항. 공동주택 관리비리 신고센터의 설치 등 중 ‘10일 이내’. -/
abbrev bound93s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제95조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제96조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제97조. 벌칙 중 ‘3년 이하’. -/
abbrev bound97 (years : Nat) : Prop :=
  years ≤ 3

/-- 제97조. 벌칙 중 ‘3년 이하’. -/
abbrev bound97n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제97조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount97 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제98조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제98조. 벌칙 중 ‘2년 이하’. -/
abbrev bound98 (years : Nat) : Prop :=
  years ≤ 2

/-- 제98조. 벌칙 중 ‘2년 이하’. -/
abbrev bound98n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제98조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount98 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제99조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item1s2 item1s3 item1s4 item2 item3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제99조. 벌칙 중 ‘1년 이하’. -/
abbrev bound99 (years : Nat) : Prop :=
  years ≤ 1

/-- 제99조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount99 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제100조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem100 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount100 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제101조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare101 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제102조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount102p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제102조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p2 (item1 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제102조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount102p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제102조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount102p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제102조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제102조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount102p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ApartmentManagement
