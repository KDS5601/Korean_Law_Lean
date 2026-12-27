import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기통신사업법 -/

namespace KoreanLaw.TelecomBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기통신» : LegalTerm .telecomBusiness :=
  ⟨"전기통신", "제2조제1호", "\"전기통신\"이란 유선ㆍ무선ㆍ광선 또는 그 밖의 전자적 방식으로 부호ㆍ문언ㆍ음향 또는 영상을 송신하거나 수신하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기통신설비» : LegalTerm .telecomBusiness :=
  ⟨"전기통신설비", "제2조제2호", "\"전기통신설비\"란 전기통신을 하기 위한 기계ㆍ기구ㆍ선로 또는 그 밖에 전기통신에 필요한 설비를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기통신회선설비» : LegalTerm .telecomBusiness :=
  ⟨"전기통신회선설비", "제2조제3호", "\"전기통신회선설비\"란 전기통신설비 중 전기통신을 행하기 위한 송신ㆍ수신 장소 간의 통신로 구성설비로서 전송설비ㆍ선로설비 및 이것과 일체로 설치되는 교환설비와 이들의 부속설비를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업용전기통신설비» : LegalTerm .telecomBusiness :=
  ⟨"사업용전기통신설비", "제2조제4호", "\"사업용전기통신설비\"란 전기통신사업에 제공하기 위한 전기통신설비를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자가전기통신설비» : LegalTerm .telecomBusiness :=
  ⟨"자가전기통신설비", "제2조제5호", "\"자가전기통신설비\"란 사업용전기통신설비 외의 것으로서 특정인이 자신의 전기통신에 이용하기 위하여 설치한 전기통신설비를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전기통신역무» : LegalTerm .telecomBusiness :=
  ⟨"전기통신역무", "제2조제6호", "\"전기통신역무\"란 전기통신설비를 이용하여 타인의 통신을 매개하거나 전기통신설비를 타인의 통신용으로 제공하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전기통신사업» : LegalTerm .telecomBusiness :=
  ⟨"전기통신사업", "제2조제7호", "\"전기통신사업\"이란 전기통신역무를 제공하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전기통신사업자» : LegalTerm .telecomBusiness :=
  ⟨"전기통신사업자", "제2조제8호", "\"전기통신사업자\"란 이 법에 따라 등록 또는 신고(신고가 면제된 경우를 포함한다)를 하고 전기통신역무를 제공하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .telecomBusiness :=
  ⟨"이용자", "제2조제9호", "\"이용자\"란 전기통신역무를 제공받기 위하여 전기통신사업자와 전기통신역무의 이용에 관한 계약을 체결한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«보편적 역무» : LegalTerm .telecomBusiness :=
  ⟨"보편적 역무", "제2조제10호", "\"보편적 역무\"란 모든 이용자가 언제 어디서나 적절한 요금으로 제공받을 수 있는 기본적인 전기통신역무를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기간통신역무» : LegalTerm .telecomBusiness :=
  ⟨"기간통신역무", "제2조제11호", "\"기간통신역무\"란 전화ㆍ인터넷접속 등과 같이 음성ㆍ데이터ㆍ영상 등을 그 내용이나 형태의 변경 없이 송신 또는 수신하게 하는 전기통신역무 및 음성ㆍ데이터ㆍ영상 등의 송신 또는 수신이 가능하도록 전기통신회선설비를 임대하는 전기통신역무를 말한다. 다만, 과학기술정보통신부장관이 정하여 고시하는 전기통신서비스(제6호의 전기통신역무의 세부적인 개별 서비스를 말한다. 이하 같다)는 제외한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«부가통신역무» : LegalTerm .telecomBusiness :=
  ⟨"부가통신역무", "제2조제12호", "\"부가통신역무\"란 기간통신역무 외의 전기통신역무를 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«온라인 동영상 서비스» : LegalTerm .telecomBusiness :=
  ⟨"온라인 동영상 서비스", "제2조제12호의2", "\"온라인 동영상 서비스\"란 정보통신망을 통하여 「영화 및 비디오물의 진흥에 관한 법률」 제2조제12호에 따른 비디오물 등 동영상 콘텐츠를 제공하는 부가통신역무를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«앱 마켓사업자» : LegalTerm .telecomBusiness :=
  ⟨"앱 마켓사업자", "제2조제13호", "\"앱 마켓사업자\"란 부가통신역무를 제공하는 사업 중 모바일콘텐츠 등을 등록ㆍ판매하고 이용자가 모바일콘텐츠 등을 구매할 수 있도록 거래를 중개하는 사업을 하는 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«특수한 유형의 부가통신역무» : LegalTerm .telecomBusiness :=
  ⟨"특수한 유형의 부가통신역무", "제2조제14호", "\"특수한 유형의 부가통신역무\"란 다음 각 목의 어느 하나에 해당하는 업무를 말한다.\n가. 「저작권법」 제104조에 따른 특수한 유형의 온라인서비스제공자의 부가통신역무\n나. 문자메시지 발송시스템을 전기통신사업자의 전기통신설비에 직접 또는 간접적으로 연결하여 문자메시지를 발송하는 부가통신역무"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«전기통신번호» : LegalTerm .telecomBusiness :=
  ⟨"전기통신번호", "제2조제15호", "\"전기통신번호\"란 전기통신역무를 제공하거나 이용할 수 있도록 통신망, 전기통신서비스, 지역 또는 이용자 등을 구분하여 식별할 수 있는 번호를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«와이파이» : LegalTerm .telecomBusiness :=
  ⟨"와이파이", "제2조제16호", "\"와이파이\"란 무선 접속 장치가 설치된 곳에서 전파 등을 이용하여 일정 거리 안에서 인터넷을 사용할 수 있는 근거리 통신망을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«사물인터넷» : LegalTerm .telecomBusiness :=
  ⟨"사물인터넷", "제2조제17호", "\"사물인터넷\"이란 「지능정보화 기본법」 제2조제8호에 따른 정보통신망을 통하여 사물에 관한 정보를 전자적 방식으로 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신ㆍ수신 및 활용하거나 사물을 관리 또는 제어하는 등의 방식으로 사물과 사람을 상호 연결하는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«이동통신서비스» : LegalTerm .telecomBusiness :=
  ⟨"이동통신서비스", "제2조제18호", "\"이동통신서비스\"란 「전파법」에 따라 할당받은 주파수를 사용하는 기간통신역무를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«이동통신사업자» : LegalTerm .telecomBusiness :=
  ⟨"이동통신사업자", "제2조제19호", "\"이동통신사업자\"란 이동통신서비스를 제공하는 전기통신사업자를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«이동통신단말장치» : LegalTerm .telecomBusiness :=
  ⟨"이동통신단말장치", "제2조제20호", "\"이동통신단말장치\"란 이용자가 이동통신서비스를 이용하기 위하여 필요한 단말장치를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«중고 이동통신단말장치» : LegalTerm .telecomBusiness :=
  ⟨"중고 이동통신단말장치", "제2조제21호", "\"중고 이동통신단말장치\"란 이용자가 이미 이용하였거나 이동통신서비스에 가입한 이력이 있는 이동통신단말장치를 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«이동통신단말장치 제조업자» : LegalTerm .telecomBusiness :=
  ⟨"이동통신단말장치 제조업자", "제2조제22호", "\"이동통신단말장치 제조업자\"란 이동통신단말장치를 제조ㆍ생산하는 자를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«중고 이동통신단말장치 유통사업자» : LegalTerm .telecomBusiness :=
  ⟨"중고 이동통신단말장치 유통사업자", "제2조제23호", "\"중고 이동통신단말장치 유통사업자\"란 중고 이동통신단말장치를 매입하거나 판매하는 것을 업으로 하는 자를 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«대리점» : LegalTerm .telecomBusiness :=
  ⟨"대리점", "제2조제24호", "\"대리점\"이란 이동통신사업자와의 협정에 따라 이동통신사업자와 이용자 간의 계약 체결(체결된 계약 내용을 변경하는 것을 포함한다) 등을 대리 또는 위탁받아 처리하는 자를 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«판매점» : LegalTerm .telecomBusiness :=
  ⟨"판매점", "제2조제25호", "\"판매점\"이란 대리점과의 협정에 따라 이동통신사업자와 이용자 간의 계약 체결(체결된 계약 내용을 변경하는 것을 포함한다) 등을 복대리 또는 재위탁받아 처리하는 자를 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«출고가» : LegalTerm .telecomBusiness :=
  ⟨"출고가", "제2조제26호", "\"출고가\"란 이동통신단말장치 제조업자, 이동통신사업자 또는 이동통신사업자의 계열회사(「독점규제 및 공정거래에 관한 법률」 제2조제12호에 따른 계열회사를 말한다. 이하 같다) 등이 대리점에 이동통신단말장치를 공급하는 가격을 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«지원금» : LegalTerm .telecomBusiness :=
  ⟨"지원금", "제2조제27호", "\"지원금\"이란 이동통신단말장치 구매가격 할인, 현금 지급, 가입비 보조 등 이동통신단말장치의 구입비용을 지원하기 위하여 이용자에게 제공된 모든 경제적 이익을 말한다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«장려금» : LegalTerm .telecomBusiness :=
  ⟨"장려금", "제2조제28호", "\"장려금\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 이동통신단말장치 제조업자가 이동통신사업자(그 계열회사를 포함한다), 대리점 또는 판매점 등에 이동통신단말장치 판매에 관하여 제공하는 모든 경제적 이익\n나. 이동통신사업자(그 계열회사를 포함한다)가 대리점 또는 판매점 등에 이동통신단말장치 판매에 관하여 제공하는 모든 경제적 이익"⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«대규모유통업자» : LegalTerm .telecomBusiness :=
  ⟨"대규모유통업자", "제2조제29호", "\"대규모유통업자\"란 「대규모유통업에서의 거래 공정화에 관한 법률」 제2조제1호에 따른 대규모유통업자, 「대ㆍ중소기업 상생협력 촉진에 관한 법률」 제2조제2호에 따른 대기업 또는 대기업 계열회사에 속하는 대리점ㆍ판매점을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«공익성심사위원회» : Institution .telecomBusiness :=
  ⟨"공익성심사위원회", "제10조제1항", .required, "다음 각 호의 어느 하나에 해당하는 경우가 국가안전보장, 공공의 안녕, 질서의 유지 등 대통령령으로 정하는 공공의 이익을 해치는지의 여부를 심사(이하 \"공익성심사\"라 한다)하기 위하여 과학기술정보통신부에 공익성심사위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 본인이 「금융회사의 지배구조에 관한 법률」 제2조제6호가목에 따른 특수관계인(이하 \"특수관계인\"이라 한다)과 합하여 기간통신사업자의 발행주식 총수의 100분의 15 이상을 소유하게 되는 경우\n2. 기간통신사업자의 최대주주가 변경되는 경우\n3. 기간통신사업자 또는 기간통신사업자의 주주가 외국정부 또는 외국인과 해당 기간통신사업자의 임원의 임면, 영업의 양도ㆍ양수 등 대통령령으로 정하는 중요 경영 사항에 대한 협정을 체결하는 경우\n4. 대한민국이 외국과 양자 간 또는 다자 간으로 체결하여 발효된 자유무역협정 중 과학기술정보통신부장관이 정하여 고시하는 자유무역협정의 상대국 또는 「경제협력개발기구에 관한 협약」의 회원국의 외국인의제법인이 제8조제1항에 따른 기간통신사업자의 발행주식 총수의 100분의 49를 초과하여 소유하게 되는 경우\n5. 그 밖에 기간통신사업자의 경영권을 사실상 가지고 있는 자가 변경되는 경우로서 대통령령으로 정하는 경우"⟩

/-- 제45조의2제1항. 설치 선언. -/
def «설치».«통신분쟁조정위원회» : Institution .telecomBusiness :=
  ⟨"통신분쟁조정위원회", "제45조의2제1항", .optional, "방송미디어통신위원회는 전기통신사업자와 이용자 사이에 발생한 다음 각 호의 어느 하나에 해당하는 분쟁을 효율적으로 조정하기 위하여 통신분쟁조정위원회(이하 \"분쟁조정위원회\"라 한다)를 둘 수 있다.\n1. 제33조에 따른 손해배상과 관련된 분쟁\n2. 이용약관(제28조제1항 및 제2항에 따라 신고하거나 인가받은 이용약관에 한정되지 아니한다)과 다르게 전기통신서비스를 제공하여 발생한 분쟁\n3. 전기통신서비스 이용계약의 체결, 이용, 해지 과정에서 발생한 분쟁\n4. 전기통신서비스 품질과 관련된 분쟁\n5. 전기통신사업자가 이용자에게 이용요금, 약정 조건, 요금할인 등의 중요한 사항을 설명 또는 고지하지 아니하거나 거짓으로 설명 또는 고지하는 행위와 관련된 분쟁\n6. 앱 마켓에서의 이용요금 결제, 결제 취소 또는 환급에 관한 분쟁\n7. 그 밖에 대통령령으로 정하는 전기통신역무에 관한 분쟁"⟩

/-- 제45조의6제6항. 설치 선언. -/
def «설치».«소위원회» : Institution .telecomBusiness :=
  ⟨"소위원회", "제45조의6제6항", .optional, "분쟁조정위원회는 제1항에 따른 직권조정결정의 효율적인 업무처리를 위하여 소위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조제3항. 재정신청 접수 후의 처리기한과 한 차례의 위원회 의결 연장. -/
abbrev rulingPeriod (elapsed extension priorExtensions : Nat) (unavoidable resolved : Prop) : Prop
    :=
  elapsed ≤ 90 + extension ∧ extension ≤ 90 ∧
    (0 < extension → priorExtensions = 0 ∧ unavoidable ∧ resolved)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 보편적 역무의 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조의2제2항. 장애인 통신중계서비스 중 ‘1개월 이내’. -/
abbrev bound4s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제4조의2제4항. 장애인 통신중계서비스 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 등록의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 등록의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 외국정부 또는 외국인의 주식소유 제한 중 ‘100분의 15 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제8조제3항. 외국정부 또는 외국인의 주식소유 제한 중 ‘100분의 15 이상’. -/
abbrev ratio8p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제8조제4항. 외국정부 또는 외국인의 주식소유 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제4항제1호. 외국정부 또는 외국인의 주식소유 제한 중 ‘100분의 1 미만’. -/
abbrev ratio8p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 1 * base

/-- 제8조제5항. 외국정부 또는 외국인의 주식소유 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 기간통신사업자의 주식 취득 등에 관한 공익성심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항제1호. 기간통신사업자의 주식 취득 등에 관한 공익성심사 중 ‘100분의 15 이상’. -/
abbrev ratio10p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제10조제2항. 기간통신사업자의 주식 취득 등에 관한 공익성심사 중 ‘30일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제7항제5호. 기간통신사업자의 주식 취득 등에 관한 공익성심사 중 ‘300억원 이상’(원 단위). -/
abbrev amount10p7i5 (won : Nat) : Prop :=
  won ≥ 30000000000

/-- 제10조제8항. 기간통신사업자의 주식 취득 등에 관한 공익성심사 중 ‘100분의 5 이상’. -/
abbrev ratio10p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제11조제1항. 위원회의 구성 및 운영 등 중 ‘5명 이상 15명 이하’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제12조제2항. 초과소유 주주에 대한 제한 등 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 이행강제금 중 ‘1억원 이내’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제13조제2항. 이행강제금 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항. 사업의 시작 의무 중 ‘1년 이내’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 사업의 겸업 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 사업의 겸업 중 ‘300억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000000

/-- 제18조제1항. 사업의 양수 및 법인의 합병 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제1항제4호. 사업의 양수 및 법인의 합병 등 중 ‘100분의 15 이상’. -/
abbrev ratio18p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제18조제4항. 사업의 양수 및 법인의 합병 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제3항. 사업의 휴업ㆍ폐업 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item4s2 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6

/-- 제20조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제4항. 부가통신사업의 신고 등 중 ‘1회 이상’. -/
abbrev bound22p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조제5항. 부가통신사업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제6항. 부가통신사업의 신고 등 중 ‘1년 이내’. -/
abbrev bound22p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제7항. 부가통신사업의 신고 등 중 ‘3개월 이내’. -/
abbrev bound22p7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의6제1항. 유통방지 조치 등 미이행에 대한 과징금의 부과 중 ‘100분의 3 이하’. -/
abbrev ratio22s6p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제22조의6제2항. 유통방지 조치 등 미이행에 대한 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount22s6p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제22조의7제3항. 부가통신사업자의 서비스 안정성 확보 등 중 ‘매년’의 주기. -/
abbrev annual22s7p3 (years : Nat) : Prop :=
  years = 1

/-- 제22조의7제4항. 부가통신사업자의 서비스 안정성 확보 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의8제2항. 국내대리인의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의11제4항. 전송자격인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s11p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의11제4항제3호. 전송자격인증 중 ‘1년 이상’. -/
abbrev bound22s11p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제1항. 사업의 휴업ㆍ폐업 등 중 ‘1년 이상’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조제1항. 사업의 등록취소 및 폐업명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 사업의 등록취소 및 폐업명령 등 중 ‘1년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항제3호. 사업의 등록취소 및 폐업명령 등 중 ‘1년 이내’. -/
abbrev bound27p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항제3호. 사업의 등록취소 및 폐업명령 등 중 ‘1년 이상’. -/
abbrev bound27p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조제1항제6호. 사업의 등록취소 및 폐업명령 등 중 ‘3회 이상’. -/
abbrev bound27p1i6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제28조제3항. 이용약관의 신고 등 중 ‘7일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제4항. 이용약관의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제4항. 이용약관의 신고 등 중 ‘15일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조의2제1항. 요금한도 초과 등의 고지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의3제1항. 전기통신역무 제공의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의3제1항. 전기통신역무 제공의 제한 중 ‘1년 이상 3년 이내’. -/
abbrev bound32s3p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제32조의4제1항. 이동통신단말장치 부정이용 방지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의5제2항. 부정가입방지시스템 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조의6제6항. 명의도용방지서비스의 제공 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조의10제4항. 기간통신사업자의 서비스 안정성 확보 등 중 ‘매년’의 주기. -/
abbrev annual32s10p4 (years : Nat) : Prop :=
  years = 1

/-- 제32조의11제2항. 지원금을 받지 아니한 이용자에 대한 혜택 제공 중 ‘15일 이내’. -/
abbrev bound32s11p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조의16제5항. 중고 이동통신단말장치 거래 활성화 조성 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s16p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의18제1항. 긴급중지명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의18제2항. 긴급중지명령 중 ‘7일 이내’. -/
abbrev bound32s18p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제32조의22제2항. 기간통신사업 이용현황에 관한 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제2항. 경쟁의 촉진 중 ‘매년’의 주기. -/
abbrev annual34p2 (years : Nat) : Prop :=
  years = 1

/-- 제34조의2제2항. 부가통신사업 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제2항. 설비등의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의2제2항. 공중케이블 정비의무 중 ‘매년’의 주기. -/
abbrev annual35s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조제5항. 전기통신서비스의 도매제공 중 ‘60일 이내’. -/
abbrev bound38p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제38조제5항. 전기통신서비스의 도매제공 중 ‘30일 이내’. -/
abbrev bound38p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의2제2항. 도매제공의무서비스의 지정 등 중 ‘매년’의 주기. -/
abbrev annual38s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조의2제4항. 도매제공의무서비스의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의2제4항. 도매제공의무서비스의 지정 등 중 ‘15일 이내’. -/
abbrev bound38s2p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제39조제3항. 상호접속 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제3항. 전기통신설비의 공동사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 정보의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 상호접속 등 협정의 신고 등 중 ‘90일 이내’. -/
abbrev bound44p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제44조제1항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제2항. 상호접속 등 협정의 신고 등 중 ‘90일 이내’. -/
abbrev bound44p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제44조제2항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제2항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p2n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제3항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제3항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제7항. 상호접속 등 협정의 신고 등 중 ‘30일 이내’. -/
abbrev bound44p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제45조제3항. 방송미디어통신위원회의 재정 중 ‘90일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제45조제7항. 방송미디어통신위원회의 재정 중 ‘60일 이내’. -/
abbrev bound45p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제45조의2제1항. 통신분쟁조정위원회 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조의2제2항. 통신분쟁조정위원회 설치 및 구성 중 ‘30명 이하’. -/
abbrev bound45s2p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제45조의2제3항. 통신분쟁조정위원회 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조의2제3항제2호. 통신분쟁조정위원회 설치 및 구성 중 ‘5년 이상’. -/
abbrev bound45s2p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조의2제3항제3호. 통신분쟁조정위원회 설치 및 구성 중 ‘5년 이상’. -/
abbrev bound45s2p3i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조의4제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조의5제6항. 분쟁조정 절차 중 ‘60일 이내’. -/
abbrev bound45s5p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제45조의6제4항. 직권조정결정 중 ‘14일 이내’. -/
abbrev bound45s6p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제45조의8제2항. 분쟁조정의 효력 등 중 ‘15일 이내’. -/
abbrev bound45s8p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제45조의8제2항. 분쟁조정의 효력 등 중 ‘15일 이내’. -/
abbrev bound45s8p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제45조의9제1항. 조정의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s9p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제1항. 회계 정리 중 ‘3개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제51조제6항. 사실조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조의2제2항. 사실조사 자료제출명령 위반에 대한 재제출명령 및 이행강제금 중 ‘200만원 이내’(원 단위). -/
abbrev amount51s2p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제51조의2제3항. 사실조사 자료제출명령 위반에 대한 재제출명령 및 이행강제금 중 ‘30일 이내’. -/
abbrev bound51s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조의3제2항제7호. 이동통신사업자 등에 대한 시정명령 중 ‘3개월 이내’. -/
abbrev bound51s3p2i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제51조의3제2항제7호. 이동통신사업자 등에 대한 시정명령 중 ‘3회 이상’. -/
abbrev bound51s3p2i7n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제52조제1항제10호. 금지행위에 대한 조치 중 ‘3개월 이내’. -/
abbrev bound52p1i10 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제1항제10호. 금지행위에 대한 조치 중 ‘3회 이상’. -/
abbrev bound52p1i10n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제52조의2제4항. 금지행위 관련 조치에 대한 이행강제금 중 ‘90일마다’. -/
abbrev cycle52s2p4 (days : Nat) : Prop :=
  days = 90

/-- 제52조의3제1항. 이동통신사업자 등에 대한 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount52s3p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제52조의3제1항. 이동통신사업자 등에 대한 과징금 부과 중 ‘100분의 3 이하’. -/
abbrev ratio52s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제53조제1항. 금지행위 등에 대한 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제53조제1항. 금지행위 등에 대한 과징금의 부과 중 ‘100분의 3 이하’. -/
abbrev ratio53p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제53조제2항. 금지행위 등에 대한 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제2항. 금지행위 등에 대한 과징금의 부과 중 ‘100분의 3 이하’. -/
abbrev ratio53p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제54조제2항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제3항. 전기통신역무의 정보 제공 중 ‘매년’의 주기. -/
abbrev annual56s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제58조제2항. 전기통신번호이동성 중 각 호의 결합(모두). -/
abbrev allItems58p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제60조의2제1항. 분실 등으로 신고된 이동통신단말장치의 사용 차단 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제6항. 전기통신설비의 공동구축 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제4항. 목적 외 사용의 제한 등 중 ‘1년 이내’. -/
abbrev bound65p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조제2항. 자가전기통신설비 설치자에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제2항. 자가전기통신설비 설치자에 대한 시정명령 등 중 ‘1년 이내’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제1항. 공동구 또는 관로 등의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제68조제4항. 공동구 또는 관로 등의 설치 등 중 ‘30일 이내’. -/
abbrev bound68p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제78조제1항. 토지등의 손실보상의 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제81조. 다른 기관의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조의2제1항. 통신이용자정보 제공을 받은 사실의 통지 중 ‘30일 이내’. -/
abbrev bound83s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제83조의2제2항. 통신이용자정보 제공을 받은 사실의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem83s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제83조의2제4항. 통신이용자정보 제공을 받은 사실의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem83s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조의2제5항. 통신이용자정보 제공을 받은 사실의 통지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation83s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조의2제6항. 통신이용자정보 제공을 받은 사실의 통지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation83s2p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조의4제2항. 대행기관에 대한 관리ㆍ감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem83s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조제2항. 송신인의 전화번호의 고지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제3항. 기간통신역무의 국경 간 공급 중 ‘1년 이내’. -/
abbrev bound87p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제88조제3항. 통계의 보고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation88p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제89조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제1항. 과징금의 부과 등 중 ‘10억원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제90조제1항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio90p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제90조제2항. 과징금의 부과 등 중 ‘10억원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제91조제1항. 과징금의 납부기한 연장 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제3항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조. 벌칙 중 ‘5년 이하’. -/
abbrev bound94 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount94 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제95조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item3 item3s2 item4 item4s2 item4s3 item4s4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제95조. 벌칙 중 ‘3년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 3

/-- 제95조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95s2 (item1 item1s2 item1s3 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제95조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound95s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제95조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount95s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item9s2 item9s3 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제96조. 벌칙 중 ‘2년 이하’. -/
abbrev bound96 (years : Nat) : Prop :=
  years ≤ 2

/-- 제96조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제96조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound96s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제96조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount96s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제97조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제97조. 벌칙 중 ‘1년 이하’. -/
abbrev bound97 (years : Nat) : Prop :=
  years ≤ 1

/-- 제97조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount97 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제98조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제98조. 벌칙 중 ‘1년 이하’. -/
abbrev bound98 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제99조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제99조. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount99 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제101조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount101 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제103조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare103 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제104조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제104조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount104p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제104조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p2 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제104조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount104p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제104조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p3 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제104조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount104p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제104조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조제5항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount104p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제104조제5항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount104p5n2 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.TelecomBusiness
