import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방송법 -/

namespace KoreanLaw.Broadcasting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방송» : LegalTerm .broadcasting :=
  ⟨"방송", "제2조제1호", "“방송”이라 함은 방송프로그램을 기획ㆍ편성 또는 제작하여 이를 공중(개별계약에 의한 수신자를 포함하며, 이하 “시청자”라 한다)에게 전기통신설비에 의하여 송신하는 것으로서 다음 각목의 것을 말한다.\n가. 텔레비전방송 : 정지 또는 이동하는 사물의 순간적 영상과 이에 따르는 음성ㆍ음향 등으로 이루어진 방송프로그램을 송신하는 방송\n나. 라디오방송 : 음성ㆍ음향 등으로 이루어진 방송프로그램을 송신하는 방송\n다. 데이터방송 : 방송사업자의 채널을 이용하여 데이터(문자ㆍ숫자ㆍ도형ㆍ도표ㆍ이미지 그 밖의 정보체계를 말한다)를 위주로 하여 이에 따르는 영상ㆍ음성ㆍ음향 및 이들의 조합으로 이루어진 방송프로그램을 송신하는 방송(인터넷 등 통신망을 통하여 제공하거나 매개하는 경우는 제외한다. 이하 같다)\n라. 이동멀티미디어방송 : 이동중 수신을 주목적으로 다채널을 이용하여 텔레비전방송ㆍ라디오방송 및 데이터방송을 복합적으로 송신하는 방송"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방송사업» : LegalTerm .broadcasting :=
  ⟨"방송사업", "제2조제2호", "“방송사업”이라 함은 방송을 행하는 다음 각목의 사업을 말한다.\n가. 지상파방송사업 : 방송을 목적으로 하는 지상의 무선국을 관리ㆍ운영하며 이를 이용하여 방송을 행하는 사업\n나. 종합유선방송사업 : 종합유선방송국(다채널방송을 행하기 위한 유선방송국설비와 그 종사자의 총체를 말한다. 이하 같다)을 관리ㆍ운영하며 전송ㆍ선로설비를 이용하여 방송을 행하는 사업\n다. 위성방송사업 : 인공위성의 무선설비를 소유 또는 임차하여 무선국을 관리ㆍ운영하며 이를 이용하여 방송을 행하는 사업\n라. 방송채널사용사업 : 지상파방송사업자ㆍ종합유선방송사업자 또는 위성방송사업자와 특정채널의 전부 또는 일부 시간에 대한 전용사용계약을 체결하여 그 채널을 사용하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방송사업자» : LegalTerm .broadcasting :=
  ⟨"방송사업자", "제2조제3호", "“방송사업자”라 함은 다음 각목의 자를 말한다.\n가. 지상파방송사업자 : 지상파방송사업을 하기 위하여 제9조제1항에 따라 허가를 받은 자\n나. 종합유선방송사업자 : 종합유선방송사업을 하기 위하여 제9조제2항에 따라 허가를 받은 자\n다. 위성방송사업자 : 위성방송사업을 하기 위하여 제9조제2항에 따라 허가를 받은 자\n라. 방송채널사용사업자 : 방송채널사용사업을 하기 위하여 제9조제5항에 따라 등록 또는 신고를 하거나 승인을 받은 자\n마. 공동체라디오방송사업자 : 안테나공급전력 10와트 이하로 공익목적으로 라디오방송을 하기 위하여 제9조제11항에 따라 허가를 받은 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중계유선방송» : LegalTerm .broadcasting :=
  ⟨"중계유선방송", "제2조제4호", "“중계유선방송”이란 지상파방송(방송을 목적으로 하는 지상의 무선국을 이용하여 하는 방송을 말한다. 이하 같다) 등을 수신하여 중계송신(방송편성을 변경하지 아니하는 녹음ㆍ녹화를 포함한다. 이하 같다)하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중계유선방송사업» : LegalTerm .broadcasting :=
  ⟨"중계유선방송사업", "제2조제5호", "“중계유선방송사업”이라 함은 중계유선방송을 행하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«중계유선방송사업자» : LegalTerm .broadcasting :=
  ⟨"중계유선방송사업자", "제2조제6호", "“중계유선방송사업자”라 함은 중계유선방송사업을 하기 위하여 제9조제2항에 따라 허가를 받은 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«음악유선방송» : LegalTerm .broadcasting :=
  ⟨"음악유선방송", "제2조제7호", "“음악유선방송”이라 함은 「음악산업진흥에 관한 법률」에 따라 판매ㆍ배포되는 음반에 수록된 음악을 송신하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«음악유선방송사업» : LegalTerm .broadcasting :=
  ⟨"음악유선방송사업", "제2조제8호", "“음악유선방송사업”이라 함은 음악유선방송을 행하는 사업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«음악유선방송사업자» : LegalTerm .broadcasting :=
  ⟨"음악유선방송사업자", "제2조제9호", "“음악유선방송사업자”라 함은 음악유선방송사업을 하기 위하여 제9조제5항에 따라 등록을 한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전광판방송» : LegalTerm .broadcasting :=
  ⟨"전광판방송", "제2조제10호", "“전광판방송”이라 함은 상시 또는 일정기간 계속하여 전광판에 보도를 포함하는 방송프로그램을 표출하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«전광판방송사업» : LegalTerm .broadcasting :=
  ⟨"전광판방송사업", "제2조제11호", "“전광판방송사업”이라 함은 전광판방송을 행하는 사업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«전광판방송사업자» : LegalTerm .broadcasting :=
  ⟨"전광판방송사업자", "제2조제12호", "“전광판방송사업자”라 함은 전광판방송사업을 하기 위하여 제9조제5항에 따라 등록을 한 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«전송망사업» : LegalTerm .broadcasting :=
  ⟨"전송망사업", "제2조제13호", "“전송망사업”이라 함은 방송프로그램을 종합유선방송국으로부터 시청자에게 전송하기 위하여 유ㆍ무선 전송ㆍ선로설비를 설치ㆍ운영하는 사업을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«전송망사업자» : LegalTerm .broadcasting :=
  ⟨"전송망사업자", "제2조제14호", "“전송망사업자”라 함은 전송망사업을 하기 위하여 제9조제10항에 따라 등록을 한 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«방송편성» : LegalTerm .broadcasting :=
  ⟨"방송편성", "제2조제15호", "“방송편성”이라 함은 방송되는 사항의 종류ㆍ내용ㆍ분량ㆍ시각ㆍ배열을 정하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«방송분야» : LegalTerm .broadcasting :=
  ⟨"방송분야", "제2조제16호", "“방송분야”라 함은 보도ㆍ교양ㆍ오락등으로 방송프로그램의 영역을 분류한 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«방송프로그램» : LegalTerm .broadcasting :=
  ⟨"방송프로그램", "제2조제17호", "“방송프로그램”이라 함은 방송편성의 단위가 되는 방송내용물을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«종합편성» : LegalTerm .broadcasting :=
  ⟨"종합편성", "제2조제18호", "“종합편성”이라 함은 보도ㆍ교양ㆍ오락등 다양한 방송분야 상호간에 조화를 이루도록 방송프로그램을 편성하는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«전문편성» : LegalTerm .broadcasting :=
  ⟨"전문편성", "제2조제19호", "“전문편성”이라 함은 특정 방송분야의 방송프로그램을 전문적으로 편성하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«유료방송» : LegalTerm .broadcasting :=
  ⟨"유료방송", "제2조제20호", "“유료방송”이란 시청자와의 계약에 따라 여러 개의 채널단위ㆍ채널별 또는 방송프로그램별로 대가를 받고 제공하는 방송을 말한다."⟩

/-- 제2조제20호의2. 정의 선언. -/
def «정의».«채널» : LegalTerm .broadcasting :=
  ⟨"채널", "제2조제20호의2", "“채널”이라 함은 동일한 주파수 대역을 통해서 연속적인 흐름 또는 정보체계의 형태로 제공되어지는 텔레비전방송, 라디오방송 또는 데이터방송의 단위를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«방송광고» : LegalTerm .broadcasting :=
  ⟨"방송광고", "제2조제21호", "“방송광고”라 함은 광고를 목적으로 하는 방송내용물을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«협찬고지» : LegalTerm .broadcasting :=
  ⟨"협찬고지", "제2조제22호", "“협찬고지”라 함은 타인으로부터 방송프로그램의 제작에 직접적ㆍ간접적으로 필요한 경비ㆍ물품ㆍ용역ㆍ인력 또는 장소등을 제공받고 그 타인의 명칭 또는 상호등을 고지하는 것을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«방송편성책임자» : LegalTerm .broadcasting :=
  ⟨"방송편성책임자", "제2조제23호", "“방송편성책임자”라 함은 방송편성에 대하여 결정을 하고 책임을 지는 자를 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«보도» : LegalTerm .broadcasting :=
  ⟨"보도", "제2조제24호", "“보도”라 함은 국내외 정치ㆍ경제ㆍ사회ㆍ문화 등의 전반에 관하여 시사적인 취재보도ㆍ논평ㆍ해설 등의 방송프로그램을 편성하는 것을 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«보편적 시청권» : LegalTerm .broadcasting :=
  ⟨"보편적 시청권", "제2조제25호", "“보편적 시청권”이라 함은 국민적 관심이 매우 큰 체육경기대회 그 밖의 주요행사 등에 관한 방송을 일반 국민이 시청할 수 있는 권리를 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«기술결합서비스» : LegalTerm .broadcasting :=
  ⟨"기술결합서비스", "제2조제26호", "“기술결합서비스”란 지상파방송사업ㆍ종합유선방송사업 및 위성방송사업 상호간 또는 이들 방송사업과 「인터넷 멀티미디어 방송사업법」 제2조제4호가목에 따른 인터넷 멀티미디어 방송 제공사업 간의 전송방식을 혼합사용하여 제공하는 서비스를 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«외주제작사» : LegalTerm .broadcasting :=
  ⟨"외주제작사", "제2조제27호", "“외주제작사”란 「문화산업진흥 기본법」 제2조제20호에 따른 방송영상독립제작사, 같은 조 제21호에 따른 문화산업전문회사 등 방송사업자에게 제공할 목적으로 방송프로그램을 제작하는 자를 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«편성위원회» : Institution .broadcasting :=
  ⟨"편성위원회", "제4조의2제1항", .required, "다음 각 호의 어느 하나에 해당하는 방송사업자는 편성위원회를 둔다.\n1. 지상파 텔레비전 방송사업자\n2. 종합편성을 행하는 방송채널사용사업자\n3. 보도에 관한 전문편성을 행하는 방송사업자"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제20조제1항» : Institution .broadcasting :=
  ⟨"사장후보국민추천위원회", "제20조제1항", .required, "다음 각 호의 어느 하나에 해당하는 방송사업자의 대표자 후보자를 추천하기 위하여 해당 방송사업자(제2호의 경우에는 「방송문화진흥회법」에 따라 설립된 방송문화진흥회를 말한다)의 이사회에 사장후보국민추천위원회를 둔다. 이 경우 각 방송사업자의 사장후보국민추천위원회의 구성 및 운영에 관하여는 별도의 규정으로 정한다.\n1. 제43조에 따른 한국방송공사\n2. 「방송문화진흥회법」에 따라 설립된 방송문화진흥회가 최다출자자인 방송사업자\n3. 「한국교육방송공사법」에 따른 한국교육방송공사"⟩

/-- 제20조제3항. 설치 선언. -/
def «설치».«사장추천위원회» : Institution .broadcasting :=
  ⟨"사장추천위원회", "제20조제3항", .required, "제2항에 따른 방송사업자는 대표자 후보자를 추천받기 위하여 교섭대표노동조합(「노동조합 및 노동관계조정법」 제29조제2항에 따른 교섭대표노동조합을 말한다. 이하 같다)과의 합의를 거쳐 사장추천위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제31조제2항. 설치 선언. -/
def «설치».«방송평가위원회» : Institution .broadcasting :=
  ⟨"방송평가위원회", "제31조제2항", .optional, "방송미디어통신위원회는 제1항의 평가업무를 효율적으로 수행하기 위하여 방송평가위원회를 둘 수 있다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«시청자권익보호위원회» : Institution .broadcasting :=
  ⟨"시청자권익보호위원회", "제35조제1항", .required, "방송미디어통신위원회는 방송 및 「인터넷 멀티미디어 방송사업법」 제2조제1호에 따른 인터넷 멀티미디어 방송(이하 “인터넷 멀티미디어 방송”이라 한다)에 관한 시청자의 의견을 수렴하고 시청자의 정당한 권익 침해 등 시청자불만 및 청원사항에 관한 심의를 효율적으로 수행하기 위하여 시청자권익보호위원회를 둔다."⟩

/-- 제35조의3제1항. 설치 선언. -/
def «설치».«방송분쟁조정위원회» : Institution .broadcasting :=
  ⟨"방송분쟁조정위원회", "제35조의3제1항", .qualified, "방송미디어통신위원회는 다음 각 호에 해당하는 자들 사이에서 발생한 방송에 관한 분쟁을 효율적으로 조정하기 위하여 방송분쟁조정위원회를 둘 수 있다. 다만, 분쟁조정의 주된 대상이 저작권에 관련된 경우에는 「저작권법」에 따른다.\n1. 방송사업자\n2. 중계유선방송사업자\n3. 음악유선방송사업자\n4. 전광판방송사업자\n5. 전송망사업자\n6. 「인터넷 멀티미디어 방송사업법」 제2조제5호에 따른 인터넷 멀티미디어 방송사업자(이하 “인터넷 멀티미디어 방송사업자”라 한다)\n7. 「전기통신사업법」 제2조제8호에 따른 전기통신사업자\n8. 외주제작사"⟩

/-- 제35조의4제1항. 설치 선언. -/
def «설치».«미디어다양성위원회» : Institution .broadcasting :=
  ⟨"미디어다양성위원회", "제35조의4제1항", .required, "방송미디어통신위원회는 방송의 여론 다양성을 보장하기 위하여 미디어다양성위원회를 둔다."⟩

/-- 제35조의5제1항. 설치 선언. -/
def «설치».«방송시장경쟁상황평가위원회» : Institution .broadcasting :=
  ⟨"방송시장경쟁상황평가위원회", "제35조의5제1항", .required, "방송미디어통신위원회는 방송시장(인터넷 멀티미디어 방송을 포함한다)의 효율적인 경쟁체제 구축과 공정한 경쟁 환경을 조성하기 위하여 방송시장경쟁상황평가위원회를 둔다."⟩

/-- 제42조의2. 설치 선언. -/
def «설치».«지역방송발전위원회» : Institution .broadcasting :=
  ⟨"지역방송발전위원회", "제42조의2", .required, "방송미디어통신위원회에 지역방송발전위원회를 둔다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«한국방송공사» : Institution .broadcasting :=
  ⟨"한국방송공사", "제43조제1항", .required, "공정하고 건전한 방송문화를 정착시키고 국내외 방송을 효율적으로 실시하기 위하여 국가기간방송으로서 한국방송공사(이하 이 章에서 “公社”라 한다)를 설립한다."⟩

/-- 제50조의2제1항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제50조의2제1항» : Institution .broadcasting :=
  ⟨"사장후보국민추천위원회", "제50조의2제1항", .required, "이사회에 공사의 사장후보자를 추천하기 위한 위원회(이하 “사장후보국민추천위원회”라 한다)를 둔다."⟩

/-- 제50조의2제7항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제50조의2제7항» : Institution .broadcasting :=
  ⟨"사장후보국민추천위원회", "제50조의2제7항", .required, "이사회는 특별한 사유가 없으면 사장의 임기만료 90일 전까지 사장후보국민추천위원회를 구성하여야 한다."⟩

/-- 제76조의2제1항. 설치 선언. -/
def «설치».«보편적시청권보장위원회» : Institution .broadcasting :=
  ⟨"보편적시청권보장위원회", "제76조의2제1항", .required, "제76조제2항의 규정에 따른 국민관심행사등의 고시 등에 관한 업무의 원활한 수행을 위하여 방송미디어통신위원회에 보편적시청권보장위원회를 둔다."⟩

/-- 제87조제1항. 설치 선언. -/
def «설치».«시청자위원회» : Institution .broadcasting :=
  ⟨"시청자위원회", "제87조제1항", .required, "다음 각 호의 어느 하나에 해당하는 방송사업자는 시청자의 권익을 보호하기 위하여 시청자위원회를 두어야 한다.\n1. 지상파 텔레비전 방송사업자\n2. 종합편성을 행하는 방송채널사용사업자\n3. 보도에 관한 전문편성을 행하는 방송사업자\n4. 종합유선방송사업자\n5. 위성방송사업자\n6. 인터넷 멀티미디어 방송 제공사업자\n7. 상품소개와 판매에 관한 전문편성을 행하는 방송사업자\n8. 그 밖에 대통령령으로 정하는 방송사업자"⟩

/-- 제90조의2제1항. 설치 선언. -/
def «설치».«시청자미디어재단» : Institution .broadcasting :=
  ⟨"시청자미디어재단", "제90조의2제1항", .required, "방송미디어통신위원회는 시청자의 방송참여와 권익증진 등을 위하여 시청자미디어재단을 설립한다.\n1. 삭제\n2. 삭제\n3. 삭제\n4. 삭제"⟩

/-- 제90조의2제5항. 설치 선언. -/
def «설치».«시청자미디어센터» : Institution .broadcasting :=
  ⟨"시청자미디어센터", "제90조의2제5항", .optional, "시청자미디어재단은 제4항에 따른 사업을 수행하기 위하여 정관으로 정하는 바에 따라 필요한 곳에 시청자미디어센터를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조의3제4항. 방송분쟁조정위원회 위원의 임기와 연임 한도. 보궐위원은 전임자의 잔여기간. -/
abbrev mediatorTerm (replacement : Bool) (remaining months renewals : Nat) : Prop :=
  months = (if replacement then remaining else 24) ∧ renewals ≤ 1

/-- 제46조제3항제1호. 국회 교섭단체가 추천하는 이사 여섯 명의 배분.
의석수 합계가 0이면 산정할 수 없다. 입력과 출력은 같은 순서이며,
나머지가 같으면 미리 입력한 추첨 순서가 빠른 단체를 우선한다. -/
def nominations (seatsInDrawOrder : List Nat) : Option (List Nat) := do
  let total := seatsInDrawOrder.sum
  guard (0 < total)
  let initial := seatsInDrawOrder.map (fun n => 6 * n / total)
  let remainders := (seatsInDrawOrder.map (fun n => 6 * n % total)).zipIdx
  let ranked := remainders.mergeSort fun a b =>
    decide (a.1 > b.1 ∨ (a.1 = b.1 ∧ a.2 ≤ b.2))
  let extra := (ranked.take (6 - initial.sum)).map Prod.snd
  return initial.zipIdx.map fun (n, i) => if extra.contains i then n + 1 else n

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 방송편성의 자유와 독립 중 ‘1회 이상’. -/
abbrev bound4p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조의2제1항. 편성위원회 설치 및 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제4항. 소유제한 등 중 ‘100분의 20 이상’. -/
abbrev ratio8p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제8조제13항. 소유제한 등 중 ‘6개월 이내’. -/
abbrev bound8p13 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제14항. 소유제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p14 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제10항. 허가ㆍ승인ㆍ등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제1항제1호. 방송채널사용사업의 등록요건 및 신고요건 중 ‘5억원 이상’(원 단위). -/
abbrev amount9s2p1i1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제9조의2제2항제1호. 방송채널사용사업의 등록요건 및 신고요건 중 ‘3억원 이상’(원 단위). -/
abbrev amount9s2p2i1 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제13조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제3항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제6항. 외국자본의 출자 및 출연 중 ‘6개월 이내’. -/
abbrev bound14p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의2제3항. 최다액출자자 등 변경승인 등 중 ‘6개월 이내’. -/
abbrev bound15s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 허가ㆍ승인ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8s2 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제18조제1항. 허가ㆍ승인ㆍ등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 허가ㆍ승인ㆍ등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound18p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항제5호. 허가ㆍ승인ㆍ등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound18p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제2항. 허가ㆍ승인ㆍ등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제3항. 허가ㆍ승인ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제19조제2항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제1항. 방송사업자의 대표자 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의3제2항. 방송분쟁조정위원회 구성 및 운영 중 ‘5명 이상 7명 이하’. -/
abbrev bound35s3p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제35조의3제3항. 방송분쟁조정위원회 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조의3제3항제1호. 방송분쟁조정위원회 구성 및 운영 중 ‘5년 이상’. -/
abbrev bound35s3p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의3제3항제2호. 방송분쟁조정위원회 구성 및 운영 중 ‘5년 이상’. -/
abbrev bound35s3p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의3제3항제3호. 방송분쟁조정위원회 구성 및 운영 중 ‘5년 이상’. -/
abbrev bound35s3p3i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의3제5항. 방송분쟁조정위원회 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조의5제4항. 방송시장경쟁상황평가위원회 중 ‘3개월 이내’. -/
abbrev bound35s5p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의5제4항. 방송시장경쟁상황평가위원회 중 ‘매년’의 주기. -/
abbrev annual35s5p4 (years : Nat) : Prop :=
  years = 1

/-- 제45조제3항. 정관의 기재사항 중 ‘30일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조제3항. 이사회의 설치 및 운영 등 중 ‘14일 이내’. -/
abbrev bound46p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제46조제8항. 이사회의 설치 및 운영 등 중 ‘14일 이내’. -/
abbrev bound46p8 (days : Nat) : Prop :=
  days ≤ 14

/-- 제46조제8항. 이사회의 설치 및 운영 등 중 ‘5분의 3 이상’. -/
abbrev ratio46p8 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제46조제9항. 이사회의 설치 및 운영 등 중 ‘14일 이내’. -/
abbrev bound46p9 (days : Nat) : Prop :=
  days ≤ 14

/-- 제46조제9항. 이사회의 설치 및 운영 등 중 ‘14일 이내’. -/
abbrev bound46p9n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제46조제9항. 이사회의 설치 및 운영 등 중 ‘2명 이상’. -/
abbrev bound46p9n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제47조제2항. 이사의 임기 중 ‘30일 이내’. -/
abbrev bound47p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제1항. 이사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제1항. 집행기관 중 ‘2인 이내’. -/
abbrev bound50p1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제50조제1항. 집행기관 중 ‘8인 이내’. -/
abbrev bound50p1n2 (people : Nat) : Prop :=
  people ≤ 8

/-- 제50조의2제2항. 사장후보국민추천위원회 설치 등 중 ‘100명 이상’. -/
abbrev bound50s2p2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제50조의2제5항. 사장후보국민추천위원회 설치 등 중 ‘3명 이하’. -/
abbrev bound50s2p5 (people : Nat) : Prop :=
  people ≤ 3

/-- 제50조의2제6항. 사장후보국민추천위원회 설치 등 중 ‘100명 이상’. -/
abbrev bound50s2p6 (people : Nat) : Prop :=
  people ≥ 100

/-- 제58조제2항. 운영계획의 수립 중 ‘2개월 이내’. -/
abbrev bound58p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제59조제1항. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound59p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제59조제3항. 결산서의 제출 중 ‘매년’의 주기. -/
abbrev annual59p3 (years : Nat) : Prop :=
  years = 1

/-- 제76조제5항. 방송프로그램의 공급 및 보편적 시청권 등 중 ‘60일 이내’. -/
abbrev bound76p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제76조의2제2항. 보편적시청권보장위원회 중 ‘7인 이내’. -/
abbrev bound76s2p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제76조의3제1항. 보편적 시청권 보장을 위한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제2항. 유료방송의 이용약관 신고 등 중 각 호의 결합(모두). -/
abbrev allItems77p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제77조제4항. 유료방송의 이용약관 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의2제5항. 외국방송사업자의 국내 재송신 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제1항. 방송내용의 기록ㆍ보존 중 ‘1개월 이내’. -/
abbrev bound83p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제85조의2제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제85조의2제3항. 금지행위 중 ‘5억원 이하’(원 단위). -/
abbrev amount85s2p3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제86조제1항. 자체심의 중 ‘1회 이상’. -/
abbrev bound86p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제87조제1항. 시청자위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제89조제1항. 시청자 평가프로그램 중 ‘60분 이상’. -/
abbrev bound89p1 (minutes : Nat) : Prop :=
  minutes ≥ 60

/-- 제90조의3제2항. 유료방송 서비스의 품질 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation90s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제91조제1항. 조정의 개시 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제91조의3제1항. 조정의 거부 및 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제91조의3제1항제3호. 조정의 거부 및 중지 중 ‘2회 이상’. -/
abbrev bound91s3p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제91조의4제3항. 조정절차 중 ‘60일 이내’. -/
abbrev bound91s4p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제91조의5제1항. 조정의 효력 등 중 ‘15일 이내’. -/
abbrev bound91s5p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제91조의6제1항. 조정의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제91조의7제1항. 방송의 유지ㆍ재개 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의7제1항. 방송의 유지ㆍ재개 명령 중 ‘30일 이내’. -/
abbrev bound91s7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제91조의7제1항. 방송의 유지ㆍ재개 명령 중 ‘30일 이내’. -/
abbrev bound91s7p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제98조의2제1항. 재산상황의 공표 중 ‘1억원 미만’(원 단위). -/
abbrev amount98s2p1 (won : Nat) : Prop :=
  won < 100000000

/-- 제98조의2제1항. 재산상황의 공표 중 ‘매년’의 주기. -/
abbrev annual98s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제99조제1항. 시정명령등 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조제1항. 제재조치등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제100조제3항. 제재조치등 중 ‘1억원 이하’(원 단위). -/
abbrev amount100p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제100조제4항. 제재조치등 중 ‘7일 이내’. -/
abbrev bound100p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제100조제5항. 제재조치등 중 ‘7일 이내’. -/
abbrev bound100p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제100조제7항. 제재조치등 중 ‘30일 이내’. -/
abbrev bound100p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제101조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제105조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem105 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제105조. 벌칙 중 ‘2년 이하’. -/
abbrev bound105 (years : Nat) : Prop :=
  years ≤ 2

/-- 제105조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount105 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제106조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제106조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제106조제1항. 벌칙 중 ‘3천만원이하’(원 단위). -/
abbrev amount106p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제106조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount106p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제107조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare107 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제108조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount108p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제108조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount108p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Broadcasting
