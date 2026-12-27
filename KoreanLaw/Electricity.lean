import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기사업법 -/

namespace KoreanLaw.Electricity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기사업» : LegalTerm .electricity :=
  ⟨"전기사업", "제2조제1호", "“전기사업”이란 발전사업ㆍ송전사업ㆍ배전사업ㆍ전기판매사업 및 구역전기사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기사업자» : LegalTerm .electricity :=
  ⟨"전기사업자", "제2조제2호", "“전기사업자”란 발전사업자ㆍ송전사업자ㆍ배전사업자ㆍ전기판매사업자 및 구역전기사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«발전사업» : LegalTerm .electricity :=
  ⟨"발전사업", "제2조제3호", "“발전사업”이란 전기를 생산하여 이를 전력시장을 통하여 전기판매사업자에게 공급하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«발전사업자» : LegalTerm .electricity :=
  ⟨"발전사업자", "제2조제4호", "“발전사업자”란 제7조제1항에 따라 발전사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«송전사업» : LegalTerm .electricity :=
  ⟨"송전사업", "제2조제5호", "“송전사업”이란 발전소에서 생산된 전기를 배전사업자에게 송전하는 데 필요한 전기설비를 설치ㆍ관리하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«송전사업자» : LegalTerm .electricity :=
  ⟨"송전사업자", "제2조제6호", "“송전사업자”란 제7조제1항에 따라 송전사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«재생에너지공동접속설비건설사업» : LegalTerm .electricity :=
  ⟨"재생에너지공동접속설비건설사업", "제2조제6호의2", "“재생에너지공동접속설비건설사업”이란 대통령령으로 정하는 복수의 발전사업자가 공동으로 이용하는 접속설비(제16호에 따른 전기설비 중 대통령령으로 정하는 설비를 말한다. 이하 “공동접속설비”라 한다)를 설치하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제6호의3. 정의 선언. -/
def «정의».«재생에너지공동접속설비건설사업자» : LegalTerm .electricity :=
  ⟨"재생에너지공동접속설비건설사업자", "제2조제6호의3", "“재생에너지공동접속설비건설사업자”란 제7조의4제1항에 따라 사업단위별로 재생에너지공동접속설비건설사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«배전사업» : LegalTerm .electricity :=
  ⟨"배전사업", "제2조제7호", "“배전사업”이란 발전소로부터 송전된 전기를 전기사용자에게 배전하는 데 필요한 전기설비를 설치ㆍ운용하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«배전사업자» : LegalTerm .electricity :=
  ⟨"배전사업자", "제2조제8호", "“배전사업자”란 제7조제1항에 따라 배전사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전기판매사업» : LegalTerm .electricity :=
  ⟨"전기판매사업", "제2조제9호", "“전기판매사업”이란 전기사용자에게 전기를 공급하는 것을 주된 목적으로 하는 사업(전기자동차충전사업, 재생에너지전기공급사업 및 재생에너지전기저장판매사업은 제외한다)을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전기판매사업자» : LegalTerm .electricity :=
  ⟨"전기판매사업자", "제2조제10호", "“전기판매사업자”란 제7조제1항에 따라 전기판매사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«구역전기사업» : LegalTerm .electricity :=
  ⟨"구역전기사업", "제2조제11호", "“구역전기사업”이란 대통령령으로 정하는 규모 이하의 발전설비를 갖추고 특정한 공급구역의 수요에 맞추어 전기를 생산하여 전력시장을 통하지 아니하고 그 공급구역의 전기사용자에게 공급하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«구역전기사업자» : LegalTerm .electricity :=
  ⟨"구역전기사업자", "제2조제12호", "“구역전기사업자”란 제7조제1항에 따라 구역전기사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«전기신사업» : LegalTerm .electricity :=
  ⟨"전기신사업", "제2조제12호의2", "“전기신사업”이란 전기자동차충전사업, 소규모전력중개사업, 재생에너지전기공급사업, 통합발전소사업, 재생에너지전기저장판매사업 및 송전제약발생지역전기공급사업을 말한다."⟩

/-- 제2조제12호의3. 정의 선언. -/
def «정의».«전기신사업자» : LegalTerm .electricity :=
  ⟨"전기신사업자", "제2조제12호의3", "“전기신사업자”란 전기자동차충전사업자, 소규모전력중개사업자, 재생에너지전기공급사업자, 통합발전소사업자, 재생에너지전기저장판매사업자 및 송전제약발생지역전기공급사업자를 말한다."⟩

/-- 제2조제12호의4. 정의 선언. -/
def «정의».«전기자동차충전사업» : LegalTerm .electricity :=
  ⟨"전기자동차충전사업", "제2조제12호의4", "“전기자동차충전사업”이란 「환경친화적 자동차의 개발 및 보급 촉진에 관한 법률」 제2조제3호에 따른 전기자동차(이하 “전기자동차”라 한다)에 전기를 유상으로 공급하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제12호의5. 정의 선언. -/
def «정의».«전기자동차충전사업자» : LegalTerm .electricity :=
  ⟨"전기자동차충전사업자", "제2조제12호의5", "“전기자동차충전사업자”란 제7조의2제1항에 따라 전기자동차충전사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호의6. 정의 선언. -/
def «정의».«소규모전력중개사업» : LegalTerm .electricity :=
  ⟨"소규모전력중개사업", "제2조제12호의6", "“소규모전력중개사업”이란 다음 각 목의 설비(이하 “소규모전력자원”이라 한다)에서 생산 또는 저장된 전력을 모아서 전력시장을 통하여 거래하는 것을 주된 목적으로 하는 사업을 말한다.\n가. 대통령령으로 정하는 종류 및 규모의 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제3호에 따른 재생에너지 설비와 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호 및 제12호에 따른 연료전지등 및 수소에너지 설비\n나. 대통령령으로 정하는 규모의 전기저장장치\n다. 대통령령으로 정하는 유형의 전기자동차"⟩

/-- 제2조제12호의7. 정의 선언. -/
def «정의».«소규모전력중개사업자» : LegalTerm .electricity :=
  ⟨"소규모전력중개사업자", "제2조제12호의7", "“소규모전력중개사업자”란 제7조의2제1항에 따라 소규모전력중개사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호의8. 정의 선언. -/
def «정의».«재생에너지전기공급사업» : LegalTerm .electricity :=
  ⟨"재생에너지전기공급사업", "제2조제12호의8", "“재생에너지전기공급사업”이란 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지(이하 “재생에너지”라 한다)를 이용하여 생산한 전기를 전기사용자에게 공급하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제12호의9. 정의 선언. -/
def «정의».«재생에너지전기공급사업자» : LegalTerm .electricity :=
  ⟨"재생에너지전기공급사업자", "제2조제12호의9", "“재생에너지전기공급사업자”란 제7조의2제1항에 따라 재생에너지전기공급사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호의10. 정의 선언. -/
def «정의».«통합발전소사업» : LegalTerm .electricity :=
  ⟨"통합발전소사업", "제2조제12호의10", "“통합발전소사업”이란 정보통신 및 자동제어 기술을 이용해 대통령령으로 정하는 에너지자원을 연결ㆍ제어하여 하나의 발전소처럼 운영하는 시스템을 활용하는 사업을 말한다."⟩

/-- 제2조제12호의11. 정의 선언. -/
def «정의».«통합발전소사업자» : LegalTerm .electricity :=
  ⟨"통합발전소사업자", "제2조제12호의11", "“통합발전소사업자”란 제7조의2제1항에 따라 통합발전소사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호의12. 정의 선언. -/
def «정의».«재생에너지전기저장판매사업» : LegalTerm .electricity :=
  ⟨"재생에너지전기저장판매사업", "제2조제12호의12", "“재생에너지전기저장판매사업”이란 재생에너지를 이용하여 생산한 전기를 전기저장장치에 저장하여 전기사용자에게 판매하는 것을 주된 목적으로 하는 사업으로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제12호의13. 정의 선언. -/
def «정의».«재생에너지전기저장판매사업자» : LegalTerm .electricity :=
  ⟨"재생에너지전기저장판매사업자", "제2조제12호의13", "“재생에너지전기저장판매사업자”란 제7조의2제1항에 따라 재생에너지전기저장판매사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호의14. 정의 선언. -/
def «정의».«송전제약발생지역전기공급사업» : LegalTerm .electricity :=
  ⟨"송전제약발생지역전기공급사업", "제2조제12호의14", "“송전제약발생지역전기공급사업”이란 발전용량과 송전용량의 불일치(이하 “송전제약”이라 한다)로 인하여 전력시장을 통하여 전기판매사업자에게 공급하지 못하게 된 전기를 발전설비의 인접한 지역에 위치한 전기사용자의 신규 시설에 공급하는 것을 주된 목적으로 하는 사업을 말한다."⟩

/-- 제2조제12호의15. 정의 선언. -/
def «정의».«송전제약발생지역전기공급사업자» : LegalTerm .electricity :=
  ⟨"송전제약발생지역전기공급사업자", "제2조제12호의15", "“송전제약발생지역전기공급사업자”란 제7조의2제1항에 따라 송전제약발생지역전기공급사업의 등록을 한 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«전력시장» : LegalTerm .electricity :=
  ⟨"전력시장", "제2조제13호", "“전력시장”이란 전력거래를 위하여 제35조에 따라 설립된 한국전력거래소(이하 “한국전력거래소”라 한다)가 개설하는 시장을 말한다."⟩

/-- 제2조제13호의2. 정의 선언. -/
def «정의».«소규모전력중개시장» : LegalTerm .electricity :=
  ⟨"소규모전력중개시장", "제2조제13호의2", "“소규모전력중개시장”이란 소규모전력중개사업자가 소규모전력자원을 모집ㆍ관리할 수 있도록 한국전력거래소가 개설하는 시장을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«전력계통» : LegalTerm .electricity :=
  ⟨"전력계통", "제2조제14호", "“전력계통”이란 전기의 원활한 흐름과 품질유지를 위하여 전기의 흐름을 통제ㆍ관리하는 체제를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«보편적 공급» : LegalTerm .electricity :=
  ⟨"보편적 공급", "제2조제15호", "“보편적 공급”이란 전기사용자가 언제 어디서나 적정한 요금으로 전기를 사용할 수 있도록 전기를 공급하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«전기설비» : LegalTerm .electricity :=
  ⟨"전기설비", "제2조제16호", "“전기설비”란 발전ㆍ송전ㆍ변전ㆍ배전ㆍ전기공급 또는 전기사용을 위하여 설치하는 기계ㆍ기구ㆍ댐ㆍ수로ㆍ저수지ㆍ전선로ㆍ보안통신선로 및 그 밖의 설비(「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」에 따라 건설되는 댐ㆍ저수지와 선박ㆍ차량 또는 항공기에 설치되는 것과 그 밖에 대통령령으로 정하는 것은 제외한다)로서 다음 각 목의 것을 말한다.\n가. 전기사업용전기설비\n나. 일반용전기설비\n다. 자가용전기설비"⟩

/-- 제2조제16호의2. 정의 선언. -/
def «정의».«전선로» : LegalTerm .electricity :=
  ⟨"전선로", "제2조제16호의2", "“전선로”란 발전소ㆍ변전소ㆍ개폐소 및 이에 준하는 장소와 전기를 사용하는 장소 상호간의 전선 및 이를 지지하거나 수용하는 시설물을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«전기사업용전기설비» : LegalTerm .electricity :=
  ⟨"전기사업용전기설비", "제2조제17호", "“전기사업용전기설비”란 전기설비 중 전기사업자가 전기사업에 사용하는 전기설비를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«일반용전기설비» : LegalTerm .electricity :=
  ⟨"일반용전기설비", "제2조제18호", "“일반용전기설비”란 기후에너지환경부령으로 정하는 소규모의 전기설비로서 한정된 구역에서 전기를 사용하기 위하여 설치하는 전기설비를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«자가용전기설비» : LegalTerm .electricity :=
  ⟨"자가용전기설비", "제2조제19호", "“자가용전기설비”란 전기사업용전기설비 및 일반용전기설비 외의 전기설비를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«안전관리» : LegalTerm .electricity :=
  ⟨"안전관리", "제2조제20호", "“안전관리”란 국민의 생명과 재산을 보호하기 위하여 이 법 및 「전기안전관리법」에서 정하는 바에 따라 전기설비의 공사ㆍ유지 및 운용에 필요한 조치를 하는 것을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«분산형전원» : LegalTerm .electricity :=
  ⟨"분산형전원", "제2조제21호", "“분산형전원”이란 전력수요 지역 인근에 설치하여 송전선로[발전소 상호 간, 변전소 상호 간 및 발전소와 변전소 간을 연결하는 전선로(통신용으로 전용하는 것은 제외한다)를 말한다. 이하 같다]의 건설을 최소화할 수 있는 일정 규모 이하의 발전설비로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«한국전력거래소» : Institution .electricity :=
  ⟨"한국전력거래소", "제35조제1항", .required, "전력시장 및 전력계통의 운영을 위하여 한국전력거래소를 설립한다."⟩

/-- 제47조의2제1항. 설치 선언. -/
def «설치».«전력정책심의회» : Institution .electricity :=
  ⟨"전력정책심의회", "제47조의2제1항", .required, "전력수급 및 전력산업기반조성에 관한 중요 사항을 심의하기 위하여 기후에너지환경부에 전력정책심의회를 둔다."⟩

/-- 제53조제1항. 설치 선언. -/
def «설치».«전기위원회» : Institution .electricity :=
  ⟨"전기위원회", "제53조제1항", .required, "전기사업등의 공정한 경쟁환경 조성 및 전기사용자의 권익 보호에 관한 사항의 심의와 전기사업등과 관련된 분쟁의 재정(裁定)을 위하여 기후에너지환경부에 전기위원회를 둔다."⟩

/-- 제59조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .electricity :=
  ⟨"전문위원회", "제59조제1항", .optional, "전기위원회는 그 업무를 효율적으로 수행하기 위하여 분야별로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제4항. 전기사업 개시의 허가권자 신고와 발전사업자의 최초 전력거래일 특례. -/
abbrev commencement (started generator reportedPromptly notified : Prop) (daysFromFirstTrade : Nat)
    : Prop :=
  (started ∧ ¬generator → reportedPromptly) ∧ (started ∧ generator → notified ∧
    daysFromFirstTrade ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조의2제3항. 전기신사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의4제6항. 재생에너지공동접속설비건설사업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s4p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조의4제6항. 재생에너지공동접속설비건설사업의 허가 등 중 ‘6개월 이내’. -/
abbrev bound7s4p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조의4제8항. 재생에너지공동접속설비건설사업의 허가 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount7s4p8 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제8조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 전기설비의 설치 및 사업의 개시 의무 중 ‘30일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 사업의 양수 및 법인의 분할ㆍ합병 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제1항. 경매 등에 따른 시설인수의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제2항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 사업의 승계 등 중 ‘30일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item8 item9 item10 item10s2 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제12조제1항. 사업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제2항. 사업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제3항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제5항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제5항. 사업허가의 취소 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount12p5 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제13조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제3항. 전기신사업 약관의 신고 등 중 각 호의 결합(모두). -/
abbrev allItems16s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제16조의2제5항. 전기신사업 약관의 신고 등 중 ‘7일 이내’. -/
abbrev bound16s2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제16조의2제5항. 전기신사업 약관의 신고 등 중 ‘7일 이내’. -/
abbrev bound16s2p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조의2제1항. 관계 기관에 대한 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제1항. 금지행위에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 금지행위에 대한 과징금의 부과ㆍ징수 중 ‘10억원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제25조제6항. 전력수급기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems25p6 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item5s3 ∧ item6

/-- 제27조의2제4항. 전력계통의 신뢰도 유지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제1항. 전기의 수급조절 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제4항. 전력거래 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조. 정관의 기재사항 중 각 호의 결합(모두). -/
abbrev allItems37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제43조제4항. 전력시장운영규칙 중 각 호의 결합(모두). -/
abbrev allItems43p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제43조의2제4항. 중개시장운영규칙 중 각 호의 결합(모두). -/
abbrev allItems43s2p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제47조제2항. 전력산업기반조성계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제47조의2제3항. 전력정책심의회의 설치 등 중 ‘30명 이내’. -/
abbrev bound47s2p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제51조제2항. 부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제2항. 전기위원회의 설치 및 구성 중 ‘9명 이내’. -/
abbrev bound53p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제54조제1항. 위원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제1항제2호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound54p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제54조제1항제3호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound54p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제54조제1항제4호. 위원의 자격 등 중 ‘5년 이상’. -/
abbrev bound54p1i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제54조제1항제4호. 위원의 자격 등 중 ‘15년 이상’. -/
abbrev bound54p1i4n2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제54조제1항제5호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound54p1i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제55조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 전기위원회의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제57조제4항. 전기위원회의 재정 중 ‘60일 이내’. -/
abbrev bound57p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제87조제2항. 다른 자의 토지 등의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제2항제1호. 다른 자의 토지 등의 사용 중 ‘15일 이내’. -/
abbrev bound87p2i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제96조. 외국인투자기업에 대한 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound100p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제100조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제100조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound100p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제100조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount100p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제101조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제101조. 벌칙 중 ‘3년 이하’. -/
abbrev bound101 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount101 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제102조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제102조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound102p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제102조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount102p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제102조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount102p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제103조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem103 (item1 item1s2 item2 item2s2 item3 item3s2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2

/-- 제103조. 벌칙 중 ‘1년 이하’. -/
abbrev bound103 (years : Nat) : Prop :=
  years ≤ 1

/-- 제103조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount103 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제105조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem105 (item1 item1s2 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제105조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount105 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제106조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount106 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제107조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare107 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제108조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item7

/-- 제108조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount108p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제108조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제108조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount108p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Electricity
