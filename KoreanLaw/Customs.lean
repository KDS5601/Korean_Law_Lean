import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 관세법 -/

namespace KoreanLaw.Customs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수입» : LegalTerm .customs :=
  ⟨"수입", "제2조제1호", "“수입”이란 외국물품을 우리나라에 반입(보세구역을 경유하는 것은 보세구역으로부터 반입하는 것을 말한다)하거나 우리나라에서 소비 또는 사용하는 것(우리나라의 운송수단 안에서의 소비 또는 사용을 포함하며, 제239조 각 호의 어느 하나에 해당하는 소비 또는 사용은 제외한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수출» : LegalTerm .customs :=
  ⟨"수출", "제2조제2호", "“수출”이란 내국물품을 외국으로 반출하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«반송» : LegalTerm .customs :=
  ⟨"반송", "제2조제3호", "“반송”이란 국내에 도착한 외국물품이 수입통관절차를 거치지 아니하고 다시 외국으로 반출되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국물품» : LegalTerm .customs :=
  ⟨"외국물품", "제2조제4호", "“외국물품”이란 다음 각 목의 어느 하나에 해당하는 물품을 말한다.\n가. 외국으로부터 우리나라에 도착한 물품[외국의 선박 등이 공해(公海, 외국의 영해가 아닌 경제수역을 포함한다. 이하 같다)에서 채집하거나 포획한 수산물 등을 포함한다]으로서 제241조제1항에 따른 수입의 신고(이하 “수입신고”라 한다)가 수리(受理)되기 전의 것\n나. 제241조제1항에 따른 수출의 신고(이하 “수출신고”라 한다)가 수리된 물품"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«내국물품» : LegalTerm .customs :=
  ⟨"내국물품", "제2조제5호", "“내국물품”이란 다음 각 목의 어느 하나에 해당하는 물품을 말한다.\n가. 우리나라에 있는 물품으로서 외국물품이 아닌 것\n나. 우리나라의 선박 등이 공해에서 채집하거나 포획한 수산물 등\n다. 제244조제1항에 따른 입항전수입신고(이하 “입항전수입신고”라 한다)가 수리된 물품\n라. 제252조에 따른 수입신고수리전 반출승인을 받아 반출된 물품\n마. 제253조제1항에 따른 수입신고전 즉시반출신고를 하고 반출된 물품"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국제무역선» : LegalTerm .customs :=
  ⟨"국제무역선", "제2조제6호", "“국제무역선”이란 무역을 위하여 우리나라와 외국 간을 운항하는 선박을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국제무역기» : LegalTerm .customs :=
  ⟨"국제무역기", "제2조제7호", "“국제무역기”란 무역을 위하여 우리나라와 외국 간을 운항하는 항공기를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국내운항선» : LegalTerm .customs :=
  ⟨"국내운항선", "제2조제8호", "“국내운항선”이란 국내에서만 운항하는 선박을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국내운항기» : LegalTerm .customs :=
  ⟨"국내운항기", "제2조제9호", "“국내운항기”란 국내에서만 운항하는 항공기를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«선박용품» : LegalTerm .customs :=
  ⟨"선박용품", "제2조제10호", "“선박용품”이란 음료, 식품, 연료, 소모품, 밧줄, 수리용 예비부분품 및 부속품, 집기, 그 밖에 이와 유사한 물품으로서 해당 선박에서만 사용되는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«항공기용품» : LegalTerm .customs :=
  ⟨"항공기용품", "제2조제11호", "“항공기용품”이란 선박용품에 준하는 물품으로서 해당 항공기에서만 사용되는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«차량용품» : LegalTerm .customs :=
  ⟨"차량용품", "제2조제12호", "“차량용품”이란 선박용품에 준하는 물품으로서 해당 차량에서만 사용되는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«통관» : LegalTerm .customs :=
  ⟨"통관", "제2조제13호", "“통관”(通關)이란 이 법에 따른 절차를 이행하여 물품을 수출ㆍ수입 또는 반송하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«환적» : LegalTerm .customs :=
  ⟨"환적", "제2조제14호", "“환적”(換積)이란 동일한 세관의 관할구역에서 입국 또는 입항하는 운송수단에서 출국 또는 출항하는 운송수단으로 물품을 옮겨 싣는 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«복합환적» : LegalTerm .customs :=
  ⟨"복합환적", "제2조제15호", "“복합환적”(複合換積)이란 입국 또는 입항하는 운송수단의 물품을 다른 세관의 관할구역으로 운송하여 출국 또는 출항하는 운송수단으로 옮겨 싣는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«운영인» : LegalTerm .customs :=
  ⟨"운영인", "제2조제16호", "“운영인”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 제174조제1항에 따라 특허보세구역의 설치ㆍ운영에 관한 특허를 받은 자\n나. 제198조제1항에 따라 종합보세사업장의 설치ㆍ운영에 관한 신고를 한 자"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«세관공무원» : LegalTerm .customs :=
  ⟨"세관공무원", "제2조제17호", "“세관공무원”이란 다음 각 목의 사람을 말한다.\n가. 관세청장, 세관장 및 그 소속 공무원\n나. 그 밖에 관세청 소속기관의 장 및 그 소속 공무원"⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«탁송품» : LegalTerm .customs :=
  ⟨"탁송품", "제2조제18호", "“탁송품”(託送品)이란 상업서류, 견본품, 자가사용물품, 그 밖에 이와 유사한 물품으로서 국제무역선ㆍ국제무역기 또는 국경출입차량을 이용한 물품의 송달을 업으로 하는 자(물품을 휴대하여 반출입하는 것을 업으로 하는 자는 제외한다)에게 위탁하여 우리나라에 반입하거나 외국으로 반출하는 물품을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«전자상거래물품» : LegalTerm .customs :=
  ⟨"전자상거래물품", "제2조제19호", "“전자상거래물품”이란 사이버몰(컴퓨터 등과 정보통신설비를 이용하여 재화를 거래할 수 있도록 설정된 가상의 영업장을 말한다. 이하 같다) 등을 통하여 전자적 방식으로 거래가 이루어지는 수출입물품을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«관세조사» : LegalTerm .customs :=
  ⟨"관세조사", "제2조제20호", "“관세조사”란 관세의 과세표준과 세액을 결정 또는 경정하기 위하여 방문 또는 서면으로 납세자의 장부ㆍ서류 또는 그 밖의 물건을 조사(제110조의2에 따라 통합하여 조사하는 것을 포함한다)하는 것을 말한다."⟩

/-- 제30조제2항. 정의 선언. -/
def «정의».«구매자가 실제로 지급하였거나 지급하여야 할 가격» : LegalTerm .customs :=
  ⟨"구매자가 실제로 지급하였거나 지급하여야 할 가격", "제30조제2항", "제1항 각 호 외의 부분 본문에서 “구매자가 실제로 지급하였거나 지급하여야 할 가격”이란 해당 수입물품의 대가로서 구매자가 지급하였거나 지급하여야 할 총금액을 말하며, 구매자가 해당 수입물품의 대가와 판매자의 채무를 상계(相計)하는 금액, 구매자가 판매자의 채무를 변제하는 금액, 그 밖의 간접적인 지급액을 포함한다. 다만, 구매자가 지급하였거나 지급하여야 할 총금액에서 다음 각 호의 어느 하나에 해당하는 금액을 명백히 구분할 수 있을 때에는 그 금액을 뺀 금액을 말한다.\n1. 수입 후에 하는 해당 수입물품의 건설, 설치, 조립, 정비, 유지 또는 해당 수입물품에 관한 기술지원에 필요한 비용\n2. 수입항에 도착한 후 해당 수입물품을 운송하는 데에 필요한 운임ㆍ보험료와 그 밖에 운송과 관련되는 비용\n3. 우리나라에서 해당 수입물품에 부과된 관세 등의 세금과 그 밖의 공과금\n4. 연불조건(延拂條件)의 수입인 경우에는 해당 수입물품에 대한 연불이자"⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«관세체납정리위원회» : Institution .customs :=
  ⟨"관세체납정리위원회", "제45조제1항", .optional, "관세(세관장이 징수하는 내국세등을 포함한다)의 체납정리에 관한 사항을 심의하기 위하여 세관에 관세체납정리위원회를 둘 수 있다"⟩

/-- 제67조의2제2항. 정의 선언. -/
def «정의».«국내시장의 교란 또는 교란우려» : LegalTerm .customs :=
  ⟨"국내시장의 교란 또는 교란우려", "제67조의2제2항", "제1항제1호에서 “국내시장의 교란 또는 교란우려”란 특정국물품의 수입증가로 인하여 동종물품 또는 직접적인 경쟁관계에 있는 물품을 생산하는 국내산업이 실질적 피해를 받거나 받을 우려가 있는 경우를 말한다."⟩

/-- 제85조제2항. 설치 선언. -/
def «설치».«관세품목분류위원회» : Institution .customs :=
  ⟨"관세품목분류위원회", "제85조제2항", .required, "다음 각 호의 사항을 심의하기 위하여 관세청에 관세품목분류위원회(이하 이 조에서 “분류위원회”라 한다)를 둔다.\n1. 제1항에 따른 품목분류 적용기준의 신설 또는 변경과 관련하여 관세청장이 재정경제부장관에게 요청할 사항\n2. 제86조에 따른 특정물품에 적용될 품목분류의 사전심사 및 재심사\n3. 제87조에 따른 특정물품에 적용될 품목분류의 변경 및 재심사\n4. 그 밖에 품목분류에 관하여 관세청장이 분류위원회에 부치는 사항"⟩

/-- 제116조의2제2항. 설치 선언. -/
def «설치».«관세정보위원회» : Institution .customs :=
  ⟨"관세정보위원회", "제116조의2제2항", .required, "제1항과 제4항에 따른 체납자의 인적사항과 체납액 또는 관세포탈범의 인적사항과 포탈관세액 등에 대한 공개 여부를 심의 또는 재심의하고 제116조의4제1항제3호에 따른 체납자에 대한 감치 필요성 여부를 의결하기 위하여 관세청에 관세정보위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

/-- 제118조의4제1항. 설치 선언. -/
def «설치».«납세자보호위원회» : Institution .customs :=
  ⟨"납세자보호위원회", "제118조의4제1항", .required, "다음 각 호의 사항을 심의(제3호의 사항은 의결을 포함한다)하기 위하여 제118조의2제2항의 세관 및 관세청에 납세자보호위원회(이하 “납세자보호위원회”라 한다)를 둔다.\n1. 납세자 권리보호에 관한 사항\n2. 제118조제2항에 따른 과세전적부심사\n3. 제122조제1항에 따른 심사청구\n4. 제132조제1항에 따른 이의신청"⟩

/-- 제118조의4제9항. 설치 선언. -/
def «설치».«관세심사위원회» : Institution .customs :=
  ⟨"관세심사위원회", "제118조의4제9항", .required, "제2항제5호ㆍ제6호 및 제3항제2호ㆍ제3호의 사항을 심의하거나 심의ㆍ의결하기 위하여 세관 납세자보호위원회 및 관세청 납세자보호위원회에 각각 분과위원회로 관세심사위원회(이하 “관세심사위원회”라 한다)를 둔다. 이 경우 관세심사위원회의 심의 또는 심의ㆍ의결은 납세자보호위원회의 심의 또는 심의ㆍ의결로 본다."⟩

/-- 제176조의3제1항. 설치 선언. -/
def «설치».«보세판매장 특허심사위원회» : Institution .customs :=
  ⟨"보세판매장 특허심사위원회", "제176조의3제1항", .required, "제176조의2에 따른 보세판매장의 특허에 관한 다음 각 호의 사항을 심의하기 위하여 관세청에 보세판매장 특허심사위원회를 둔다.\n1. 제176조의2제3항에 따른 보세판매장 특허 신청자의 평가 및 선정\n1의2. 제176조의2제6항에 따른 특허 갱신의 심사\n2. 그 밖에 보세판매장 운영에 관한 중요 사항"⟩

/-- 제176조의4제1항. 설치 선언. -/
def «설치».«보세판매장 제도운영위원회» : Institution .customs :=
  ⟨"보세판매장 제도운영위원회", "제176조의4제1항", .required, "제176조의2에 따른 보세판매장의 특허 수 등 보세판매장 제도의 중요 사항을 심의하기 위하여 재정경제부에 보세판매장 제도운영위원회를 둔다."⟩

/-- 제233조의3제1항. 설치 선언. -/
def «설치».«원산지표시위반단속기관협의회» : Institution .customs :=
  ⟨"원산지표시위반단속기관협의회", "제233조의3제1항", .required, "이 법, 「농수산물의 원산지 표시 등에 관한 법률」 및 「대외무역법」에 따른 원산지표시 위반 단속업무에 필요한 정보교류 등 대통령령으로 정하는 사항을 협의하기 위하여 관세청에 원산지표시위반단속기관협의회를 둔다."⟩

/-- 제246조의3제7항. 설치 선언. -/
def «설치».«수출입물품안전관리기관협의회» : Institution .customs :=
  ⟨"수출입물품안전관리기관협의회", "제246조의3제7항", .required, "안전성 검사에 필요한 정보교류, 제264조의10에 따른 불법ㆍ불량ㆍ유해물품에 대한 정보 등의 제공 요청 등 대통령령으로 정하는 사항을 협의하기 위하여 관세청에 수출입물품안전관리기관협의회를 둔다."⟩

/-- 제283조제1항. 정의 선언. -/
def «정의».«관세범» : LegalTerm .customs :=
  ⟨"관세범", "제283조제1항", "이 법에서 “관세범”이란 이 법 또는 이 법에 따른 명령을 위반하는 행위로서 이 법에 따라 형사처벌되거나 통고처분되는 것을 말한다."⟩

/-- 제284조의2제1항. 설치 선언. -/
def «설치».«관세범칙조사심의위원회» : Institution .customs :=
  ⟨"관세범칙조사심의위원회", "제284조의2제1항", .optional, "범칙사건에 관한 다음 각 호의 사항을 심의하기 위하여 관세청 또는 대통령령으로 정하는 세관에 관세범칙조사심의위원회를 둘 수 있다.\n1. 제290조 및 「사법경찰관리의 직무를 수행할 자와 그 직무범위에 관한 법률」 제6조제14호에 해당하는 사건에 대한 조사의 시작 여부에 관한 사항\n2. 제1호에 따라 조사한 사건의 고발, 송치, 통고처분(제311조제8항에 따른 통고처분의 면제를 포함한다) 및 종결 등에 관한 사항\n3. 그 밖에 범칙사건과 관련하여 관세청장 또는 세관장이 관세범칙조사심의위원회의 심의가 필요하다고 인정하는 사항"⟩

/-- 제324조제3항. 정의 선언. -/
def «정의».«은닉재산» : LegalTerm .customs :=
  ⟨"은닉재산", "제324조제3항", "제2항에서 “은닉재산”이란 체납자가 은닉한 현금ㆍ예금ㆍ주식이나 그 밖에 재산적 가치가 있는 유형ㆍ무형의 재산을 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 재산은 제외한다.\n1. 「국세징수법」 제25조에 따른 사해행위 취소소송의 대상이 되어 있는 재산\n2. 세관공무원이 은닉 사실을 알고 조사를 시작하거나 강제징수 절차를 진행하기 시작한 재산\n3. 그 밖에 체납자의 은닉재산을 신고받을 필요가 없다고 인정되는 재산으로서 대통령령으로 정하는 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제233조의2제6항. 원산지정보원 이외의 자가 한국원산지정보원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제327조의2제3항. 관세정보원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제3항. 기간 및 기한의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제1호. 관세의 납부기한 등 중 ‘15일 이내’. -/
abbrev bound9p1i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제1항제2호. 관세의 납부기한 등 중 ‘15일 이내’. -/
abbrev bound9p1i2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제1항제3호. 관세의 납부기한 등 중 ‘15일 이내’. -/
abbrev bound9p1i3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제2항. 납부고지서의 송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 납부고지서의 송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제19조제5항제2호. 납세의무자 중 ‘2인 이상’. -/
abbrev bound19p5i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조제5항제2호. 납세의무자 중 ‘2인 이상’. -/
abbrev bound19p5i2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조제6항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 납부의무의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 관세부과의 제척기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 관세부과의 제척기간 중 ‘1년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 시효의 중단 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조제1항. 가격조사 보고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제2항. 가격조사 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 과세가격 결정의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제5항. 과세가격 결정의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제3항. 과세가격 결정방법의 사전심사 중 ‘30일 이내’. -/
abbrev bound37p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조의4제3항. 특수관계자의 수입물품 과세가격결정자료등 제출 중 ‘60일 이내’. -/
abbrev bound37s4p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제37조의4제4항. 특수관계자의 수입물품 과세가격결정자료등 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의4제7항. 특수관계자의 수입물품 과세가격결정자료등 제출 중 ‘30일 이내’. -/
abbrev bound37s4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의2제1항. 보정 중 ‘6개월 이내’. -/
abbrev bound38s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의3제2항. 수정 및 경정 중 ‘5년 이내’. -/
abbrev bound38s3p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조의3제3항. 수정 및 경정 중 ‘2개월 이내’. -/
abbrev bound38s3p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제38조의3제4항. 수정 및 경정 중 ‘2개월 이내’. -/
abbrev bound38s3p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제38조의3제5항. 수정 및 경정 중 ‘2개월 이내’. -/
abbrev bound38s3p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제38조의4제5항. 수입물품의 과세가격 조정에 따른 경정 중 ‘2개월 이내’. -/
abbrev bound38s4p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제39조제1항. 부과고지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조제5항. 가산세 중 ‘150만원 미만’(원 단위). -/
abbrev amount42p5 (won : Nat) : Prop :=
  won < 1500000

/-- 제42조의2제1항. 가산세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제42조의2제1항제3호. 가산세의 감면 중 ‘2개월 이내’. -/
abbrev bound42s2p1i3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제43조제1항. 관세의 현장 수납 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제4항. 압류ㆍ매각의 유예 중 ‘3년 이내’. -/
abbrev bound43s2p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조의2제5항. 압류ㆍ매각의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조의2제7항. 압류ㆍ매각의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제8항. 압류ㆍ매각의 유예 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조제1항. 체납자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항제2호. 체납자료의 제공 중 ‘3회 이상’. -/
abbrev bound44p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제46조제1항. 관세환급금의 환급 중 ‘30일 이내’. -/
abbrev bound46p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조. 덤핑방지관세의 부과대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 덤핑방지관세를 부과하기 전의 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제2항. 덤핑방지관세를 부과하기 전의 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제3항. 덤핑방지관세를 부과하기 전의 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제1항. 우회덤핑 물품에 대한 덤핑방지관세의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조. 상계관세의 부과대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 상계관세를 부과하기 전의 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 보복관세의 부과대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조의2제1항. 특정국물품 긴급관세의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem67s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조의2제7항. 특정국물품 긴급관세의 부과 중 ‘30일 이내’. -/
abbrev bound67s2p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제69조. 조정관세의 부과대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem69 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제1항. 할당관세 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제4항. 할당관세 중 ‘5개월 이내’. -/
abbrev bound71p4 (months : Nat) : Prop :=
  months ≤ 5

/-- 제75조. 편익관세의 적용 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제1항. 간이세율의 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제86조제1항. 특정물품에 적용될 품목분류의 사전심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제3항. 특정물품에 적용될 품목분류의 사전심사 중 ‘30일 이내’. -/
abbrev bound86p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제87조제3항. 특정물품에 적용되는 품목분류의 변경 및 적용 중 ‘30일 이내’. -/
abbrev bound87p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제88조제1항. 외교관용 물품 등의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제89조제1항. 세율불균형물품의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조제2항. 세율불균형물품의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제3항. 세율불균형물품의 면세 중 ‘10년 이내’. -/
abbrev bound89p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제89조제4항. 세율불균형물품의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제4항제1호. 세율불균형물품의 면세 중 ‘3개월 이내’. -/
abbrev bound89p4i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제90조제1항. 학술연구용품의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제91조. 종교용품, 자선용품, 장애인용품 등의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem91 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제92조. 정부용품 등의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제93조. 특정물품의 면세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem93 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제94조. 소액물품 등의 면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제95조제1항. 환경오염방지물품 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제1항. 여행자 휴대품 및 이사물품 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제97조제1항. 재수출면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제3항. 재수출면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조제1항제1호. 재수출 감면 중 ‘6개월 이내’. -/
abbrev bound98p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조제1항제2호. 재수출 감면 중 ‘6개월 초과’. -/
abbrev bound98p1i2 (months : Nat) : Prop :=
  months > 6

/-- 제98조제1항제2호. 재수출 감면 중 ‘1년 이내’. -/
abbrev bound98p1i2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조제1항제3호. 재수출 감면 중 ‘1년 초과 2년 이내’. -/
abbrev bound98p1i3 (years : Nat) : Prop :=
  years > 1 ∧ years ≤ 2

/-- 제98조제1항제4호. 재수출 감면 중 ‘2년 초과 3년 이내’. -/
abbrev bound98p1i4 (years : Nat) : Prop :=
  years > 2 ∧ years ≤ 3

/-- 제98조제1항제5호. 재수출 감면 중 ‘3년 초과 4년 이내’. -/
abbrev bound98p1i5 (years : Nat) : Prop :=
  years > 3 ∧ years ≤ 4

/-- 제99조. 재수입면세 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제101조제1항. 해외임가공물품 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조제2항. 해외임가공물품 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조제2항. 관세감면물품의 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조제1항. 계약 내용과 다른 물품 등에 대한 관세 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조제1항제1호. 계약 내용과 다른 물품 등에 대한 관세 환급 중 ‘1년 이내’. -/
abbrev bound106p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제106조제1항제2호. 계약 내용과 다른 물품 등에 대한 관세 환급 중 ‘1년 이내’. -/
abbrev bound106p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제106조의2제1항. 수입한 상태 그대로 수출되는 자가사용물품 등에 대한 관세 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제106조의2제1항제1호. 수입한 상태 그대로 수출되는 자가사용물품 등에 대한 관세 환급 중 ‘6개월 이내’. -/
abbrev bound106s2p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제106조의2제1항제2호. 수입한 상태 그대로 수출되는 자가사용물품 등에 대한 관세 환급 중 ‘6개월 이내’. -/
abbrev bound106s2p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제106조의2제1항제3호. 수입한 상태 그대로 수출되는 자가사용물품 등에 대한 관세 환급 중 ‘6개월 이내’. -/
abbrev bound106s2p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제106조의2제2항. 수입한 상태 그대로 수출되는 자가사용물품 등에 대한 관세 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제107조제2항. 관세의 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제107조제9항. 관세의 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제110조제2항. 납세자권리헌장의 제정 및 교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조의3제1항. 관세조사 대상자 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem110s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조의3제1항제2호. 관세조사 대상자 선정 중 ‘4년 이상’. -/
abbrev bound110s3p1i2 (years : Nat) : Prop :=
  years ≥ 4

/-- 제110조의3제2항. 관세조사 대상자 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem110s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제111조제2항. 관세조사권 남용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제114조의2제4항. 장부ㆍ서류 등의 보관 금지 중 ‘14일 이내’. -/
abbrev bound114s2p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제115조. 관세조사의 결과 통지 중 ‘20일 이내’. -/
abbrev bound115 (days : Nat) : Prop :=
  days ≤ 20

/-- 제116조의2제1항제1호. 고액ㆍ상습체납자 등의 명단 공개 중 ‘2억원 이상’(원 단위). -/
abbrev amount116s2p1i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제116조의2제1항제2호. 고액ㆍ상습체납자 등의 명단 공개 중 ‘2억원 이상’(원 단위). -/
abbrev amount116s2p1i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제116조의3제1항. 납세증명서의 제출 및 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem116s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제116조의4제1항제1호. 고액ㆍ상습체납자의 감치 중 ‘3회 이상’. -/
abbrev bound116s4p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제116조의4제1항제1호. 고액ㆍ상습체납자의 감치 중 ‘2억원 이상’(원 단위). -/
abbrev amount116s4p1i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제116조의5제1항. 출국금지 요청 등 중 ‘5천만원 이상’(원 단위). -/
abbrev amount116s5p1 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제116조의5제3항. 출국금지 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116s5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제116조의5제3항제1호. 출국금지 요청 등 중 ‘5천만원 미만’(원 단위). -/
abbrev amount116s5p3i1 (won : Nat) : Prop :=
  won < 50000000

/-- 제118조제1항제1호. 과세전적부심사 중 ‘3개월 이내’. -/
abbrev bound118p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조제2항. 과세전적부심사 중 ‘30일 이내’. -/
abbrev bound118p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제118조제3항. 과세전적부심사 중 ‘30일 이내’. -/
abbrev bound118p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제118조의2제3항. 관세청장의 납세자 권리보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem118s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제118조의5제2항. 납세자보호위원회에 대한 납세자의 심의 요청 및 결과 통지 등 중 ‘20일 이내’. -/
abbrev bound118s5p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제118조의5제3항. 납세자보호위원회에 대한 납세자의 심의 요청 및 결과 통지 등 중 ‘7일 이내’. -/
abbrev bound118s5p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제118조의5제4항. 납세자보호위원회에 대한 납세자의 심의 요청 및 결과 통지 등 중 ‘20일 이내’. -/
abbrev bound118s5p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제119조제5항. 불복의 신청 중 ‘90일 이내’. -/
abbrev bound119p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제120조제3항. 「행정소송법」 등과의 관계 중 ‘90일 이내’. -/
abbrev bound120p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제120조제4항제1호. 「행정소송법」 등과의 관계 중 ‘90일 이내’. -/
abbrev bound120p4i1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제120조제4항제2호. 「행정소송법」 등과의 관계 중 ‘90일 이내’. -/
abbrev bound120p4i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제121조제1항. 심사청구기간 중 ‘90일 이내’. -/
abbrev bound121p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제121조제2항. 심사청구기간 중 ‘90일 이내’. -/
abbrev bound121p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제121조제4항. 심사청구기간 중 ‘14일 이내’. -/
abbrev bound121p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제123조제1항. 심사청구서의 보정 중 ‘20일 이내’. -/
abbrev bound123p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제128조제2항. 결정 중 ‘90일 이내’. -/
abbrev bound128p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제128조제5항. 결정 중 ‘60일 이내’. -/
abbrev bound128p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제129조제1항제1호. 불복방법의 통지 중 ‘90일 이내’. -/
abbrev bound129p1i1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제129조제1항제2호. 불복방법의 통지 중 ‘90일 이내’. -/
abbrev bound129p1i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제131조제2호. 심판청구 중 ‘20일 이내’. -/
abbrev bound131i2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제132조제5항. 이의신청 중 ‘7일 이내’. -/
abbrev bound132p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제134조제3항. 국제항 등에의 출입 중 ‘10일 이내’. -/
abbrev bound134p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제136조제4항. 출항절차 중 ‘10일 이내’. -/
abbrev bound136p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제137조제1항. 간이 입출항절차 중 ‘24시간 이내’. -/
abbrev bound137p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제137조의2제1항. 승객예약자료의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem137s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제140조제2항. 물품의 하역 중 ‘10일 이내’. -/
abbrev bound140p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제141조. 외국물품의 일시양륙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem141 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제142조제3항. 항외 하역 중 ‘10일 이내’. -/
abbrev bound142p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제143조제1항. 선박용품 및 항공기용품 등의 하역 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem143p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제143조제4항. 선박용품 및 항공기용품 등의 하역 등 중 ‘10일 이내’. -/
abbrev bound143p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제146조제1항. 그 밖의 선박 또는 항공기 중 각 호의 결합(어느 하나). -/
abbrev anyItem146p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제157조의2. 수입신고수리물품의 반출 중 ‘15일 이내’. -/
abbrev bound157s2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제158조제3항. 보수작업 중 ‘10일 이내’. -/
abbrev bound158p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제159조제3항. 해체ㆍ절단 등의 작업 중 ‘10일 이내’. -/
abbrev bound159p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제160조제4항. 장치물품의 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제161조제2항. 견본품 반출 중 ‘10일 이내’. -/
abbrev bound161p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제161조제5항. 견본품 반출 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제162조. 물품취급자에 대한 단속 중 각 호의 결합(어느 하나). -/
abbrev anyItem162 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제165조제2항. 보세사의 자격 등 중 ‘5년 이상’. -/
abbrev bound165p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제165조제4항. 보세사의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem165p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제165조제5항. 보세사의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem165p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제165조제5항. 보세사의 자격 등 중 ‘6개월 이내’. -/
abbrev bound165p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제165조제7항. 보세사의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem165p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제166조제1항. 지정보세구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제168조제1항. 지정보세구역의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem168p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제175조. 운영인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem175 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제176조제1항. 특허기간 중 ‘10년 이내’. -/
abbrev bound176p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제176조의2제6항. 특허보세구역의 특례 중 ‘5년 이내’. -/
abbrev bound176s2p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제176조의2제7항. 특허보세구역의 특례 중 ‘4개월 이내’. -/
abbrev bound176s2p7 (months : Nat) : Prop :=
  months ≤ 4

/-- 제178조제1항. 반입정지 등과 특허의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem178p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제178조제2항. 반입정지 등과 특허의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem178p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제178조제2항제2호. 반입정지 등과 특허의 취소 중 ‘3개월 이내’. -/
abbrev bound178p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제178조제2항제3호. 반입정지 등과 특허의 취소 중 ‘3회 이상’. -/
abbrev bound178p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제178조제3항. 반입정지 등과 특허의 취소 중 ‘100분의 3 이하’. -/
abbrev ratio178p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제179조제1항. 특허의 효력상실 및 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제179조제3항. 특허의 효력상실 및 승계 중 ‘30일 이내’. -/
abbrev bound179p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제185조제3항. 보세공장 중 ‘10일 이내’. -/
abbrev bound185p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제187조제2항. 보세공장 외 작업 허가 중 ‘10일 이내’. -/
abbrev bound187p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제196조제1항. 보세판매장 중 각 호의 결합(어느 하나). -/
abbrev anyItem196p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제196조의2제2항. 시내보세판매장의 현장 인도 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation196s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제201조제5항. 운영인의 물품관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem201p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제201조제5항. 운영인의 물품관리 중 ‘6개월 이상’. -/
abbrev bound201p5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제204조제2항. 종합보세구역 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem204p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제204조제3항. 종합보세구역 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem204p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제204조제3항제2호. 종합보세구역 지정의 취소 등 중 ‘3개월 이내’. -/
abbrev bound204p3i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제208조제4항. 매각대상 및 매각절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem208p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제210조제2항. 매각방법 중 ‘5일 이상’. -/
abbrev bound210p2 (days : Nat) : Prop :=
  days ≥ 5

/-- 제210조제2항. 매각방법 중 ‘100분의 10 이내’. -/
abbrev ratio210p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제210조제3항. 매각방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem210p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제210조제3항제1호. 매각방법 중 ‘2회 이상’. -/
abbrev bound210p3i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제211조제2항. 잔금처리 중 ‘1개월 이내’. -/
abbrev bound211p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제211조제4항. 잔금처리 중 ‘2인 이상’. -/
abbrev bound211p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제212조제3항. 국고귀속 중 ‘1개월 이내’. -/
abbrev bound212p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제214조. 보세운송의 신고인 중 각 호의 결합(어느 하나). -/
abbrev anyItem214 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제222조제1항. 보세운송업자등의 등록 및 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem222p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제224조제1항. 보세운송업자등의 행정제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem224p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제224조제1항제2호. 보세운송업자등의 행정제재 중 ‘3개월 이내’. -/
abbrev bound224p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제224조제2항. 보세운송업자등의 행정제재 중 ‘100분의 3 이하’. -/
abbrev ratio224p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제224조의2. 보세운송업자등의 등록의 효력상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem224s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제229조제1항. 원산지 확인 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem229p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제230조. 원산지 허위표시물품 등의 통관 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem230 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제232조의2제2항. 원산지증명서의 발급 등 중 ‘20일 이상’. -/
abbrev bound232s2p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제233조제2항. 원산지증명서 등의 확인요청 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem233p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제233조제3항. 원산지증명서 등의 확인요청 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem233p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제234조. 수출입의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem234 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제235조제1항. 지식재산권 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem235p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제235조제3항. 지식재산권 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem235p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제237조제1항. 통관의 보류 중 각 호의 결합(어느 하나). -/
abbrev anyItem237p1 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제237조제4항. 통관의 보류 중 ‘30일 이내’. -/
abbrev bound237p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제238조제1항. 보세구역 반입명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem238p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제239조. 수입으로 보지 아니하는 소비 또는 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem239 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제240조제1항. 수출입의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem240p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제241조제2항. 수출ㆍ수입 또는 반송의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem241p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제241조제3항. 수출ㆍ수입 또는 반송의 신고 중 ‘30일 이내’. -/
abbrev bound241p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제241조제3항. 수출ㆍ수입 또는 반송의 신고 중 ‘30일 이내’. -/
abbrev bound241p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제241조제5항. 수출ㆍ수입 또는 반송의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem241p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제248조제2항. 신고의 수리 중 각 호의 결합(어느 하나). -/
abbrev anyItem248p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제249조. 신고사항의 보완 중 각 호의 결합(어느 하나). -/
abbrev anyItem249 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제250조제4항. 신고의 취하 및 각하 중 ‘10일 이내’. -/
abbrev bound250p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제251조제1항. 수출신고수리물품의 적재 등 중 ‘30일 이내’. -/
abbrev bound251p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제253조제3항. 수입신고전의 물품 반출 중 ‘10일 이내’. -/
abbrev bound253p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제254조제8항. 전자상거래물품의 특별통관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem254p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제255조의4제3항. 수출입안전관리우수업체에 대한 사후관리 중 ‘30일 이내’. -/
abbrev bound255s4p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제255조의5제1항. 수출입안전관리우수업체의 공인 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem255s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제255조의5제1항제4호. 수출입안전관리우수업체의 공인 취소 등 중 ‘5회 이상’. -/
abbrev bound255s5p1i4 (times : Nat) : Prop :=
  times ≥ 5

/-- 제255조의5제2항. 수출입안전관리우수업체의 공인 취소 등 중 ‘2년 이내’. -/
abbrev bound255s5p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제264조의3제1항. 과세자료의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem264s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제264조의5제1항. 과세자료의 수집에 관한 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation264s5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제264조의9제1항. 과세자료 비밀유지의무 위반에 대한 처벌 중 ‘3년 이하’. -/
abbrev bound264s9p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제264조의9제1항. 과세자료 비밀유지의무 위반에 대한 처벌 중 ‘1천만원 이하’(원 단위). -/
abbrev amount264s9p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제267조의2제1항. 운송수단에 대한 검문ㆍ검색 등의 협조 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem267s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제268조의2제1항. 전자문서 위조ㆍ변조죄 등 중 ‘1년 이상 10년 이하’. -/
abbrev bound268s2p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제268조의2제1항. 전자문서 위조ㆍ변조죄 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount268s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제268조의2제2항. 전자문서 위조ㆍ변조죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem268s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제268조의2제2항. 전자문서 위조ㆍ변조죄 등 중 ‘5년 이하’. -/
abbrev bound268s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제268조의2제2항. 전자문서 위조ㆍ변조죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount268s2p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제269조제1항. 밀수출입죄 중 ‘7년 이하’. -/
abbrev bound269p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제269조제1항. 밀수출입죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount269p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제269조제2항. 밀수출입죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem269p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제269조제2항. 밀수출입죄 중 ‘5년 이하’. -/
abbrev bound269p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제269조제3항. 밀수출입죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem269p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제269조제3항. 밀수출입죄 중 ‘3년 이하’. -/
abbrev bound269p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제270조제1항. 관세포탈죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem270p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제270조제1항. 관세포탈죄 등 중 ‘3년 이하’. -/
abbrev bound270p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제270조제2항. 관세포탈죄 등 중 ‘3년 이하’. -/
abbrev bound270p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제270조제2항. 관세포탈죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount270p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제270조제3항. 관세포탈죄 등 중 ‘1년 이하’. -/
abbrev bound270p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제270조제3항. 관세포탈죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount270p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제270조제4항. 관세포탈죄 등 중 ‘3년 이하’. -/
abbrev bound270p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제270조제4항. 관세포탈죄 등 중 ‘5배 이하’. -/
abbrev bound270p4n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제270조제5항. 관세포탈죄 등 중 ‘3년 이하’. -/
abbrev bound270p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제270조제5항. 관세포탈죄 등 중 ‘5배 이하’. -/
abbrev bound270p5n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제270조의2. 가격조작죄 중 ‘2년 이하’. -/
abbrev bound270s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제272조. 밀수 전용 운반기구의 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem272 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제274조제1항. 밀수품의 취득죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem274p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제274조제1항. 밀수품의 취득죄 등 중 ‘3년 이하’. -/
abbrev bound274p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제275조의2제1항. 강제징수면탈죄 등 중 ‘3년 이하’. -/
abbrev bound275s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제275조의2제1항. 강제징수면탈죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount275s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제275조의2제2항. 강제징수면탈죄 등 중 ‘3년 이하’. -/
abbrev bound275s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제275조의2제2항. 강제징수면탈죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount275s2p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제275조의2제3항. 강제징수면탈죄 등 중 ‘2년 이하’. -/
abbrev bound275s2p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제275조의2제3항. 강제징수면탈죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount275s2p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제275조의3제1항. 명의대여행위죄 등 중 ‘2년 이하’. -/
abbrev bound275s3p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제275조의3제1항. 명의대여행위죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount275s3p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제275조의3제2항. 명의대여행위죄 등 중 ‘1년 이하’. -/
abbrev bound275s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제275조의3제2항. 명의대여행위죄 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount275s3p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제275조의4. 보세사의 명의대여죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem275s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제275조의4. 보세사의 명의대여죄 등 중 ‘1년 이하’. -/
abbrev bound275s4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제275조의4. 보세사의 명의대여죄 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount275s4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제276조제2항. 허위신고죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem276p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제276조제3항. 허위신고죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem276p3 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제276조제3항. 허위신고죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount276p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제276조제3항. 허위신고죄 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount276p3n2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제276조제4항. 허위신고죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem276p4 (item2 item3 item5 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5 ∨ item7

/-- 제276조제4항. 허위신고죄 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount276p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제276조제4항. 허위신고죄 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount276p4n2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제276조제5항. 허위신고죄 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount276p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제277조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount277p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제277조제2항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount277p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제277조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem277p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제277조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount277p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제277조제3항. 과태료 중 ‘400만원 이하’(원 단위). -/
abbrev amount277p3n2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제277조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem277p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제277조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount277p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제277조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem277p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제277조제5항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount277p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제277조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem277p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제277조제6항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount277p6 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제277조제7항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem277p7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제277조제7항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount277p7 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제277조의2제5항. 금품 수수 및 공여 중 ‘2배 이상’. -/
abbrev bound277s2p5 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제277조의3제1항. 비밀유지 의무 위반에 대한 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount277s3p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제279조제1항. 양벌 규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare279p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제279조제2항. 양벌 규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem279p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제284조의2제2항. 관세범칙조사심의위원회 중 ‘20명 이내’. -/
abbrev bound284s2p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제299조제1항. 압수물품의 국고귀속 중 ‘6개월 이내’. -/
abbrev bound299p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제302조제1항. 참여 중 각 호의 결합(어느 하나). -/
abbrev anyItem302p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제303조제3항. 압수와 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem303p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제304조제1항. 압수물품의 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem304p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제311조제9항. 통고처분 중 각 호의 결합(모두). -/
abbrev allItems311p9 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제311조제9항제1호. 통고처분 중 ‘30만원 이하’(원 단위). -/
abbrev amount311p9i1 (won : Nat) : Prop :=
  won ≤ 300000

/-- 제311조제9항제2호. 통고처분 중 ‘100만원 이하’(원 단위). -/
abbrev amount311p9i2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제316조. 통고의 불이행과 고발 중 ‘15일 이내’. -/
abbrev bound316 (days : Nat) : Prop :=
  days ≤ 15

/-- 제318조. 무자력 고발 중 각 호의 결합(어느 하나). -/
abbrev anyItem318 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제321조제2항. 세관의 업무시간ㆍ물품취급시간 중 각 호의 결합(어느 하나). -/
abbrev anyItem321p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제322조제10항. 통계 및 증명서의 작성 및 교부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem322p10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제324조제1항. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem324p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제326조의2제2항. 사업에 관한 허가 등의 제한 중 ‘3회 이상’. -/
abbrev bound326s2p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제326조의2제2항. 사업에 관한 허가 등의 제한 중 ‘500만원 이상’(원 단위). -/
abbrev amount326s2p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제327조의2제4항. 한국관세정보원의 설립 중 각 호의 결합(모두). -/
abbrev allItems327s2p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제327조의3제2항. 전자문서중계사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem327s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제327조의3제3항. 전자문서중계사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem327s3p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제327조의3제3항. 전자문서중계사업자의 지정 등 중 ‘1년 이내’. -/
abbrev bound327s3p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제327조의3제3항제1호. 전자문서중계사업자의 지정 등 중 ‘3개월 이내’. -/
abbrev bound327s3p3i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제327조의3제4항. 전자문서중계사업자의 지정 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount327s3p4 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제327조의3제7항. 전자문서중계사업자의 지정 등 중 ‘매년’의 주기. -/
abbrev annual327s3p7 (years : Nat) : Prop :=
  years = 1

/-- 제327조의3제8항. 전자문서중계사업자의 지정 등 중 ‘6개월 이내’. -/
abbrev bound327s3p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제328조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem328 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

end KoreanLaw.Customs
