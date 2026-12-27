import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항공사업법 -/

namespace KoreanLaw.AviationBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항공사업» : LegalTerm .aviationBusiness :=
  ⟨"항공사업", "제2조제1호", "“항공사업”이란 이 법에 따라 국토교통부장관의 면허, 허가 또는 인가를 받거나 국토교통부장관에게 등록 또는 신고하여 경영하는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .aviationBusiness :=
  ⟨"항공기", "제2조제2호", "“항공기”란 「항공안전법」 제2조제1호에 따른 항공기를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«경량항공기» : LegalTerm .aviationBusiness :=
  ⟨"경량항공기", "제2조제3호", "“경량항공기”란 「항공안전법」 제2조제2호에 따른 경량항공기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«초경량비행장치» : LegalTerm .aviationBusiness :=
  ⟨"초경량비행장치", "제2조제4호", "“초경량비행장치”란 「항공안전법」 제2조제3호에 따른 초경량비행장치를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공항» : LegalTerm .aviationBusiness :=
  ⟨"공항", "제2조제5호", "“공항”이란 「공항시설법」 제2조제3호에 따른 공항을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«비행장» : LegalTerm .aviationBusiness :=
  ⟨"비행장", "제2조제6호", "“비행장”이란 「공항시설법」 제2조제2호에 따른 비행장을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«항공운송사업» : LegalTerm .aviationBusiness :=
  ⟨"항공운송사업", "제2조제7호", "“항공운송사업”이란 국내항공운송사업, 국제항공운송사업 및 소형항공운송사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항공운송사업자» : LegalTerm .aviationBusiness :=
  ⟨"항공운송사업자", "제2조제8호", "“항공운송사업자”란 국내항공운송사업자, 국제항공운송사업자 및 소형항공운송사업자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국내항공운송사업» : LegalTerm .aviationBusiness :=
  ⟨"국내항공운송사업", "제2조제9호", "“국내항공운송사업”이란 타인의 수요에 맞추어 항공기를 사용하여 유상으로 여객이나 화물을 운송하는 사업으로서 국토교통부령으로 정하는 일정 규모 이상의 항공기를 이용하여 다음 각 목의 어느 하나에 해당하는 운항을 하는 사업을 말한다.\n가. 국내 정기편 운항: 국내공항과 국내공항 사이에 일정한 노선을 정하고 정기적인 운항계획에 따라 운항하는 항공기 운항\n나. 국내 부정기편 운항: 국내에서 이루어지는 가목 외의 항공기 운항"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«국내항공운송사업자» : LegalTerm .aviationBusiness :=
  ⟨"국내항공운송사업자", "제2조제10호", "“국내항공운송사업자”란 제7조제1항에 따라 국토교통부장관으로부터 국내항공운송사업의 면허를 받은 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«국제항공운송사업» : LegalTerm .aviationBusiness :=
  ⟨"국제항공운송사업", "제2조제11호", "“국제항공운송사업”이란 타인의 수요에 맞추어 항공기를 사용하여 유상으로 여객이나 화물을 운송하는 사업으로서 국토교통부령으로 정하는 일정 규모 이상의 항공기를 이용하여 다음 각 목의 어느 하나에 해당하는 운항을 하는 사업을 말한다.\n가. 국제 정기편 운항: 국내공항과 외국공항 사이 또는 외국공항과 외국공항 사이에 일정한 노선을 정하고 정기적인 운항계획에 따라 운항하는 항공기 운항\n나. 국제 부정기편 운항: 국내공항과 외국공항 사이 또는 외국공항과 외국공항 사이에 이루어지는 가목 외의 항공기 운항"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«국제항공운송사업자» : LegalTerm .aviationBusiness :=
  ⟨"국제항공운송사업자", "제2조제12호", "“국제항공운송사업자”란 제7조제1항에 따라 국토교통부장관으로부터 국제항공운송사업의 면허를 받은 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«소형항공운송사업» : LegalTerm .aviationBusiness :=
  ⟨"소형항공운송사업", "제2조제13호", "“소형항공운송사업”이란 타인의 수요에 맞추어 항공기를 사용하여 유상으로 여객이나 화물을 운송하는 사업으로서 국내항공운송사업 및 국제항공운송사업 외의 항공운송사업을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«소형항공운송사업자» : LegalTerm .aviationBusiness :=
  ⟨"소형항공운송사업자", "제2조제14호", "“소형항공운송사업자”란 제10조제1항에 따라 국토교통부장관에게 소형항공운송사업을 등록한 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«항공기사용사업» : LegalTerm .aviationBusiness :=
  ⟨"항공기사용사업", "제2조제15호", "“항공기사용사업”이란 항공운송사업 외의 사업으로서 타인의 수요에 맞추어 항공기를 사용하여 유상으로 농약살포, 건설자재 등의 운반, 사진촬영 또는 항공기를 이용한 비행훈련 등 국토교통부령으로 정하는 업무를 하는 사업을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«항공기사용사업자» : LegalTerm .aviationBusiness :=
  ⟨"항공기사용사업자", "제2조제16호", "“항공기사용사업자”란 제30조제1항에 따라 국토교통부장관에게 항공기사용사업을 등록한 자를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«항공기정비업» : LegalTerm .aviationBusiness :=
  ⟨"항공기정비업", "제2조제17호", "“항공기정비업”이란 타인의 수요에 맞추어 다음 각 목의 어느 하나에 해당하는 업무를 하는 사업을 말한다.\n가. 항공기, 발동기, 프로펠러, 장비품 또는 부품을 정비ㆍ수리 또는 개조하는 업무\n나. 가목의 업무에 대한 기술관리 및 품질관리 등을 지원하는 업무"⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«항공기정비업자» : LegalTerm .aviationBusiness :=
  ⟨"항공기정비업자", "제2조제18호", "“항공기정비업자”란 제42조제1항에 따라 국토교통부장관에게 항공기정비업을 등록한 자를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«항공기취급업» : LegalTerm .aviationBusiness :=
  ⟨"항공기취급업", "제2조제19호", "“항공기취급업”이란 타인의 수요에 맞추어 항공기에 대한 급유, 항공화물 또는 수하물의 하역과 그 밖에 국토교통부령으로 정하는 지상조업(地上操業)을 하는 사업을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«항공기취급업자» : LegalTerm .aviationBusiness :=
  ⟨"항공기취급업자", "제2조제20호", "“항공기취급업자”란 제44조제1항에 따라 국토교통부장관에게 항공기취급업을 등록한 자를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«항공기대여업» : LegalTerm .aviationBusiness :=
  ⟨"항공기대여업", "제2조제21호", "“항공기대여업”이란 타인의 수요에 맞추어 유상으로 항공기, 경량항공기 또는 초경량비행장치를 대여(貸與)하는 사업(제26호나목의 사업은 제외한다)을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«항공기대여업자» : LegalTerm .aviationBusiness :=
  ⟨"항공기대여업자", "제2조제22호", "“항공기대여업자”란 제46조제1항에 따라 국토교통부장관에게 항공기대여업을 등록한 자를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«초경량비행장치사용사업» : LegalTerm .aviationBusiness :=
  ⟨"초경량비행장치사용사업", "제2조제23호", "“초경량비행장치사용사업”이란 타인의 수요에 맞추어 국토교통부령으로 정하는 초경량비행장치를 사용하여 유상으로 농약살포, 사진촬영 등 국토교통부령으로 정하는 업무를 하는 사업을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«초경량비행장치사용사업자» : LegalTerm .aviationBusiness :=
  ⟨"초경량비행장치사용사업자", "제2조제24호", "“초경량비행장치사용사업자”란 제48조제1항에 따라 국토교통부장관에게 초경량비행장치사용사업을 등록한 자를 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«항공레저스포츠» : LegalTerm .aviationBusiness :=
  ⟨"항공레저스포츠", "제2조제25호", "“항공레저스포츠”란 취미ㆍ오락ㆍ체험ㆍ교육ㆍ경기 등을 목적으로 하는 비행[공중에서 낙하하여 낙하산(落下傘)류를 이용하는 비행을 포함한다]활동을 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«항공레저스포츠사업» : LegalTerm .aviationBusiness :=
  ⟨"항공레저스포츠사업", "제2조제26호", "“항공레저스포츠사업”이란 타인의 수요에 맞추어 유상으로 다음 각 목의 어느 하나에 해당하는 서비스를 제공하는 사업을 말한다.\n가. 항공기(비행선과 활공기에 한정한다), 경량항공기 또는 국토교통부령으로 정하는 초경량비행장치를 사용하여 조종교육, 체험 및 경관조망을 목적으로 사람을 태워 비행하는 서비스\n나. 다음 중 어느 하나를 항공레저스포츠를 위하여 대여하여 주는 서비스\n1) 활공기 등 국토교통부령으로 정하는 항공기\n2) 경량항공기\n3) 초경량비행장치\n다. 경량항공기 또는 초경량비행장치에 대한 정비, 수리 또는 개조서비스"⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«항공레저스포츠사업자» : LegalTerm .aviationBusiness :=
  ⟨"항공레저스포츠사업자", "제2조제27호", "“항공레저스포츠사업자”란 제50조제1항에 따라 국토교통부장관에게 항공레저스포츠사업을 등록한 자를 말한다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«상업서류송달업» : LegalTerm .aviationBusiness :=
  ⟨"상업서류송달업", "제2조제28호", "“상업서류송달업”이란 타인의 수요에 맞추어 유상으로 「우편법」 제1조의2제7호 단서에 해당하는 수출입 등에 관한 서류와 그에 딸린 견본품을 항공기를 이용하여 송달하는 사업을 말한다."⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«상업서류송달업자» : LegalTerm .aviationBusiness :=
  ⟨"상업서류송달업자", "제2조제29호", "“상업서류송달업자”란 제52조제1항에 따라 국토교통부장관에게 상업서류송달업을 신고한 자를 말한다."⟩

/-- 제2조제30호. 정의 선언. -/
def «정의».«항공운송총대리점업» : LegalTerm .aviationBusiness :=
  ⟨"항공운송총대리점업", "제2조제30호", "“항공운송총대리점업”이란 항공운송사업자를 위하여 유상으로 항공기를 이용한 여객 또는 화물의 국제운송계약 체결을 대리(代理)[사증(査證)을 받는 절차의 대행은 제외한다]하는 사업을 말한다."⟩

/-- 제2조제31호. 정의 선언. -/
def «정의».«항공운송총대리점업자» : LegalTerm .aviationBusiness :=
  ⟨"항공운송총대리점업자", "제2조제31호", "“항공운송총대리점업자”란 제52조제1항에 따라 국토교통부장관에게 항공운송총대리점업을 신고한 자를 말한다."⟩

/-- 제2조제32호. 정의 선언. -/
def «정의».«도심공항터미널업» : LegalTerm .aviationBusiness :=
  ⟨"도심공항터미널업", "제2조제32호", "“도심공항터미널업”이란 「공항시설법」 제2조제4호에 따른 공항구역이 아닌 곳에서 항공여객 및 항공화물의 수송 및 처리에 관한 편의를 제공하기 위하여 이에 필요한 시설을 설치ㆍ운영하는 사업을 말한다."⟩

/-- 제2조제33호. 정의 선언. -/
def «정의».«도심공항터미널업자» : LegalTerm .aviationBusiness :=
  ⟨"도심공항터미널업자", "제2조제33호", "“도심공항터미널업자”란 제52조제1항에 따라 국토교통부장관에게 도심공항터미널업을 신고한 자를 말한다."⟩

/-- 제2조제34호. 정의 선언. -/
def «정의».«공항운영자» : LegalTerm .aviationBusiness :=
  ⟨"공항운영자", "제2조제34호", "“공항운영자”란 「인천국제공항공사법」, 「한국공항공사법」 등 관계 법률에 따라 공항운영의 권한을 부여받은 자 또는 그 권한을 부여받은 자로부터 공항운영의 권한을 위탁ㆍ이전받은 자를 말한다."⟩

/-- 제2조제35호. 정의 선언. -/
def «정의».«항공교통사업자» : LegalTerm .aviationBusiness :=
  ⟨"항공교통사업자", "제2조제35호", "“항공교통사업자”란 공항 또는 항공기를 사용하여 여객 또는 화물의 운송과 관련된 유상서비스(이하 “항공교통서비스”라 한다)를 제공하는 공항운영자 또는 항공운송사업자를 말한다."⟩

/-- 제2조제36호. 정의 선언. -/
def «정의».«항공교통이용자» : LegalTerm .aviationBusiness :=
  ⟨"항공교통이용자", "제2조제36호", "“항공교통이용자”란 항공교통사업자가 제공하는 항공교통서비스를 이용하는 자를 말한다."⟩

/-- 제2조제37호. 정의 선언. -/
def «정의».«항공보험» : LegalTerm .aviationBusiness :=
  ⟨"항공보험", "제2조제37호", "“항공보험”이란 여객보험, 기체보험(機體保險), 화물보험, 전쟁보험, 제3자보험 및 승무원보험과 그 밖에 국토교통부령으로 정하는 보험을 말한다."⟩

/-- 제2조제38호. 정의 선언. -/
def «정의».«외국인 국제항공운송사업» : LegalTerm .aviationBusiness :=
  ⟨"외국인 국제항공운송사업", "제2조제38호", "“외국인 국제항공운송사업”이란 제54조제1항에 따라 타인의 수요에 맞추어 항공기를 사용하여 유상으로 여객이나 화물을 운송하는 사업을 말한다."⟩

/-- 제2조제39호. 정의 선언. -/
def «정의».«외국인 국제항공운송사업자» : LegalTerm .aviationBusiness :=
  ⟨"외국인 국제항공운송사업자", "제2조제39호", "“외국인 국제항공운송사업자”란 제54조제1항에 따라 국토교통부장관으로부터 외국인 국제항공운송사업의 허가를 받은 자를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«항공정책위원회» : Institution .aviationBusiness :=
  ⟨"항공정책위원회", "제4조제1항", .required, "항공정책에 관한 다음 각 호의 사항을 심의하기 위하여 국토교통부장관 소속으로 항공정책위원회(이하 “위원회”라 한다)를 둔다.\n1. 항공정책기본계획의 수립 및 변경\n2. 제3조제6항에 따른 연도별 시행계획의 수립 및 변경\n3. 「공항시설법」 제4조제1항에 따른 공항개발 기본계획의 수립에 관한 사항\n4. 대통령령으로 정하는 일정 규모 이상의 공항 또는 비행장의 개발에 관한 주요 정책 및 자금의 조달에 관한 사항\n5. 공항 또는 비행장의 개발과 관련하여 관계 부처 간의 협조에 관한 사항으로서 위원회의 위원장이 심의에 부치는 사항\n6. 그 밖에 항공정책에 관한 중요사항 및 공항 또는 비행장의 개발에 관한 사항으로서 위원회의 위원장이 심의에 부치는 사항"⟩

/-- 제4조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .aviationBusiness :=
  ⟨"실무위원회", "제4조제5항", .optional, "위원회에 상정할 안건에 관한 전문적인 연구, 사전 검토 및 위원회에서 위임한 업무 처리 등을 위하여 위원회에 실무위원회를 둘 수 있다."⟩

/-- 제68조제1항. 설치 선언. -/
def «설치».«한국항공협회» : Institution .aviationBusiness :=
  ⟨"한국항공협회", "제68조제1항", .optional, "다음 각 호에 해당하는 자는 항공운송사업의 발전, 항공운송사업자의 권익보호, 공항운영 개선 및 항공안전에 관한 연구와 그 밖에 정부가 위탁한 업무를 효율적으로 수행하기 위하여 한국항공협회(이하 “협회”라 한다)를 설립할 수 있다.\n1. 국내항공운송사업자 또는 국제항공운송사업자\n2. 「인천국제공항공사법」에 따른 인천국제공항공사\n3. 「한국공항공사법」에 따른 한국공항공사\n4. 그 밖에 항공과 관련된 사업자 및 단체"⟩

/-- 제69조의6제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .aviationBusiness :=
  ⟨"운영위원회", "제69조의6제1항", .required, "조합은 제69조의5에 따른 사업에 관한 사항을 심의ㆍ의결하고, 그 업무 집행을 감독하기 위하여 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제68조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 항공정책기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 항공정책기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제4조제3항제2호. 항공정책위원회의 설치 및 운영 등 중 ‘13명 이내’. -/
abbrev bound4p3i2 (people : Nat) : Prop :=
  people ≤ 13

/-- 제4조제7항. 항공정책위원회의 설치 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 항공기술개발계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제2항. 항공사업의 정보화 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조. 국내항공운송사업과 국제항공운송사업 면허의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항제1호. 소형항공운송사업 중 ‘7억원 이상’(원 단위). -/
abbrev amount10p2i1 (won : Nat) : Prop :=
  won ≥ 700000000

/-- 제11조제2항. 항공기사고 시 지원계획서 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조제4항. 사업계획의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 항공운송사업 운임 및 요금의 인가 등 중 ‘20일 이상’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제15조제3항. 운수에 관한 협정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 국제항공 운수권의 배분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항제2호. 국제항공 운수권의 배분 등 중 ‘1년 이내’. -/
abbrev bound16p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 항공기 운항시각의 배분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제2항. 항공운송사업의 양도ㆍ양수 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 상속 중 ‘2명 이상’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조제2항. 상속 중 ‘30일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 상속 중 ‘3개월 이내’. -/
abbrev bound23p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제1항. 항공운송사업의 휴업과 노선의 휴지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 항공운송사업 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제28조제1항. 항공운송사업 면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항제16호. 항공운송사업 면허의 취소 등 중 ‘2년 이상’. -/
abbrev bound28p1i16 (years : Nat) : Prop :=
  years ≥ 2

/-- 제28조제1항제16호. 항공운송사업 면허의 취소 등 중 ‘2분의 1 이상’. -/
abbrev ratio28p1i16 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제29조제1항. 과징금 부과 중 ‘50억원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제29조제1항. 과징금 부과 중 ‘20억원 이하’(원 단위). -/
abbrev amount29p1n2 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제30조제2항제1호. 항공기사용사업의 등록 중 ‘7억원 이상’(원 단위). -/
abbrev amount30p2i1 (won : Nat) : Prop :=
  won ≥ 700000000

/-- 제34조제2항. 항공기사용사업의 양도ㆍ양수 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 상속 중 ‘2명 이상’. -/
abbrev bound36p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제36조제2항. 상속 중 ‘30일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제3항. 상속 중 ‘3개월 이내’. -/
abbrev bound36p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조제1항. 항공기사용사업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제40조제1항. 항공기사용사업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound40p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조제1항. 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제42조제2항제1호. 항공기정비업의 등록 중 ‘3억원 이상’(원 단위). -/
abbrev amount42p2i1 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제42조제2항제2호. 항공기정비업의 등록 중 ‘1명 이상’. -/
abbrev bound42p2i2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제42조제3항. 항공기정비업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항제1호. 항공기취급업의 등록 중 ‘3억원 이상’(원 단위). -/
abbrev amount44p2i1 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제44조제3항. 항공기취급업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제2항제1호. 항공기대여업의 등록 중 ‘3천만원 이상’(원 단위). -/
abbrev amount46p2i1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제46조제3항. 항공기대여업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제2항제1호. 초경량비행장치사용사업의 등록 중 ‘3천만원 이상’(원 단위). -/
abbrev amount48p2i1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제48조제3항. 초경량비행장치사용사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항제1호. 항공레저스포츠사업의 등록 중 ‘3천만원 이상’(원 단위). -/
abbrev amount50p2i1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제50조제3항. 항공레저스포츠사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제4항. 항공레저스포츠사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 외국인 국제항공운송사업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제1항제4호. 외국인 국제항공운송사업의 허가 중 ‘2분의 1 이상’. -/
abbrev ratio54p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제54조제1항제5호. 외국인 국제항공운송사업의 허가 중 ‘2분의 1 이상’. -/
abbrev ratio54p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제59조제1항. 외국인 국제항공운송사업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제59조제1항. 외국인 국제항공운송사업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound59p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제61조제1항. 항공교통이용자 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제61조제2항. 항공교통이용자 보호 등 중 각 호의 결합(모두). -/
abbrev allItems61p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제61조제3항. 항공교통이용자 보호 등 중 ‘14일 이내’. -/
abbrev bound61p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제61조제4항. 항공교통이용자 보호 등 중 ‘60일 이내’. -/
abbrev bound61p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제61조제7항. 항공교통이용자 보호 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제61조제8항. 항공교통이용자 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제11항. 항공교통이용자 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조의2제4항. 이동지역에서의 지연 금지 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제63조제4항. 항공교통서비스 평가 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation63p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제64조제2항. 항공교통이용자를 위한 정보의 제공 등 중 각 호의 결합(모두). -/
abbrev allItems64p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제65조제1항. 항공사업자에 대한 재정지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제5항. 한국항공협회의 설립 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제69조의4제5항. 항공산업발전조합의 설립 중 ‘3개월 이내’. -/
abbrev bound69s4p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제69조의6제2항. 운영위원회 중 ‘15명 이내’. -/
abbrev bound69s6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제69조의6제2항. 운영위원회 중 ‘2분의 1 미만’. -/
abbrev ratio69s6p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제71조. 경량항공기 등의 영리 목적 사용금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem74 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제76조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제77조. 보조금 등의 부정 교부 및 사용 등에 관한 죄 중 ‘5년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조. 보조금 등의 부정 교부 및 사용 등에 관한 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제78조제1항. 항공사업자의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제78조제1항. 항공사업자의 업무 등에 관한 죄 중 ‘3년 이하’. -/
abbrev bound78p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제1항. 항공사업자의 업무 등에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조제2항. 항공사업자의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제78조제2항. 항공사업자의 업무 등에 관한 죄 중 ‘1년 이하’. -/
abbrev bound78p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제78조제2항. 항공사업자의 업무 등에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제3항. 항공사업자의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p3 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제78조제3항. 항공사업자의 업무 등에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조제1항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 ‘3년 이하’. -/
abbrev bound79p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제79조제1항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조제2항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제2항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조제3항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제79조제3항. 외국인 국제항공운송사업자 등의 업무 등에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제80조제1항. 경량항공기 등의 영리 목적 사용에 관한 죄 중 ‘1년 이하’. -/
abbrev bound80p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제80조제1항. 경량항공기 등의 영리 목적 사용에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount80p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제80조제2항. 경량항공기 등의 영리 목적 사용에 관한 죄 중 ‘6개월 이하’. -/
abbrev bound80p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제80조제2항. 경량항공기 등의 영리 목적 사용에 관한 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount80p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제81조. 검사 거부 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제82조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare82 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제84조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount84p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AviationBusiness
