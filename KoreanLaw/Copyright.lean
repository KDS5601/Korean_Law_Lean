import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 저작권법 -/

namespace KoreanLaw.Copyright

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«저작물» : LegalTerm .copyright :=
  ⟨"저작물", "제2조제1호", "“저작물”은 인간의 사상 또는 감정을 표현한 창작물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«저작자» : LegalTerm .copyright :=
  ⟨"저작자", "제2조제2호", "“저작자”는 저작물을 창작한 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공연» : LegalTerm .copyright :=
  ⟨"공연", "제2조제3호", "“공연”은 저작물 또는 실연(實演)ㆍ음반ㆍ방송을 상연ㆍ연주ㆍ가창ㆍ구연ㆍ낭독ㆍ상영ㆍ재생 그 밖의 방법으로 공중에게 공개하는 것을 말하며, 동일인의 점유에 속하는 연결된 장소 안에서 이루어지는 송신(전송은 제외한다)을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«실연자» : LegalTerm .copyright :=
  ⟨"실연자", "제2조제4호", "“실연자”는 저작물을 연기ㆍ무용ㆍ연주ㆍ가창ㆍ구연ㆍ낭독 그 밖의 예능적 방법으로 표현하거나 저작물이 아닌 것을 이와 유사한 방법으로 표현하는 실연을 하는 자를 말하며, 실연을 지휘, 연출 또는 감독하는 자를 포함한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«음반» : LegalTerm .copyright :=
  ⟨"음반", "제2조제5호", "“음반”은 음(음성ㆍ음향을 말한다. 이하 같다)이 유형물에 고정된 것(음을 디지털화한 것을 포함한다)을 말한다. 다만, 음이 영상과 함께 고정된 것은 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«음반제작자» : LegalTerm .copyright :=
  ⟨"음반제작자", "제2조제6호", "“음반제작자”는 음반을 최초로 제작하는 데 있어 전체적으로 기획하고 책임을 지는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공중송신» : LegalTerm .copyright :=
  ⟨"공중송신", "제2조제7호", "“공중송신”은 저작물, 실연ㆍ음반ㆍ방송 또는 데이터베이스(이하 “저작물등”이라 한다)를 공중이 수신하거나 접근하게 할 목적으로 무선 또는 유선통신의 방법에 의하여 송신하거나 이용에 제공하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«방송» : LegalTerm .copyright :=
  ⟨"방송", "제2조제8호", "“방송”은 공중송신 중 공중이 동시에 수신하게 할 목적으로 음ㆍ영상 또는 음과 영상 등을 송신하는 것을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«암호화된 방송 신호» : LegalTerm .copyright :=
  ⟨"암호화된 방송 신호", "제2조제8호의2", "“암호화된 방송 신호”란 방송사업자나 방송사업자의 동의를 받은 자가 정당한 권한 없이 방송(유선 및 위성 통신의 방법에 의한 방송으로 한정한다)을 수신하는 것을 방지하거나 억제하기 위하여 전자적으로 암호화한 방송 신호를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«방송사업자» : LegalTerm .copyright :=
  ⟨"방송사업자", "제2조제9호", "“방송사업자”는 방송을 업으로 하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전송» : LegalTerm .copyright :=
  ⟨"전송", "제2조제10호", "“전송(傳送)”은 공중송신 중 공중의 구성원이 개별적으로 선택한 시간과 장소에서 접근할 수 있도록 저작물등을 이용에 제공하는 것을 말하며, 그에 따라 이루어지는 송신을 포함한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«디지털음성송신» : LegalTerm .copyright :=
  ⟨"디지털음성송신", "제2조제11호", "“디지털음성송신”은 공중송신 중 공중으로 하여금 동시에 수신하게 할 목적으로 공중의 구성원의 요청에 의하여 개시되는 디지털 방식의 음의 송신을 말하며, 전송은 제외한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«디지털음성송신사업자» : LegalTerm .copyright :=
  ⟨"디지털음성송신사업자", "제2조제12호", "“디지털음성송신사업자”는 디지털음성송신을 업으로 하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«영상저작물» : LegalTerm .copyright :=
  ⟨"영상저작물", "제2조제13호", "“영상저작물”은 연속적인 영상(음의 수반여부는 가리지 아니한다)이 수록된 창작물로서 그 영상을 기계 또는 전자장치에 의하여 재생하여 볼 수 있거나 보고 들을 수 있는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«영상제작자» : LegalTerm .copyright :=
  ⟨"영상제작자", "제2조제14호", "“영상제작자”는 영상저작물의 제작에 있어 그 전체를 기획하고 책임을 지는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«응용미술저작물» : LegalTerm .copyright :=
  ⟨"응용미술저작물", "제2조제15호", "“응용미술저작물”은 물품에 동일한 형상으로 복제될 수 있는 미술저작물로서 그 이용된 물품과 구분되어 독자성을 인정할 수 있는 것을 말하며, 디자인 등을 포함한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«컴퓨터프로그램저작물» : LegalTerm .copyright :=
  ⟨"컴퓨터프로그램저작물", "제2조제16호", "“컴퓨터프로그램저작물”은 특정한 결과를 얻기 위하여 컴퓨터 등 정보처리능력을 가진 장치(이하 “컴퓨터”라 한다) 내에서 직접 또는 간접으로 사용되는 일련의 지시ㆍ명령으로 표현된 창작물을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«편집물» : LegalTerm .copyright :=
  ⟨"편집물", "제2조제17호", "“편집물”은 저작물이나 부호ㆍ문자ㆍ음ㆍ영상 그 밖의 형태의 자료(이하 “소재”라 한다)의 집합물을 말하며, 데이터베이스를 포함한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«편집저작물» : LegalTerm .copyright :=
  ⟨"편집저작물", "제2조제18호", "“편집저작물”은 편집물로서 그 소재의 선택ㆍ배열 또는 구성에 창작성이 있는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«데이터베이스» : LegalTerm .copyright :=
  ⟨"데이터베이스", "제2조제19호", "“데이터베이스”는 소재를 체계적으로 배열 또는 구성한 편집물로서 개별적으로 그 소재에 접근하거나 그 소재를 검색할 수 있도록 한 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«데이터베이스제작자» : LegalTerm .copyright :=
  ⟨"데이터베이스제작자", "제2조제20호", "“데이터베이스제작자”는 데이터베이스의 제작 또는 그 소재의 갱신ㆍ검증 또는 보충(이하 “갱신등”이라 한다)에 인적 또는 물적으로 상당한 투자를 한 자를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«공동저작물» : LegalTerm .copyright :=
  ⟨"공동저작물", "제2조제21호", "“공동저작물”은 2명 이상이 공동으로 창작한 저작물로서 각자의 이바지한 부분을 분리하여 이용할 수 없는 것을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«복제» : LegalTerm .copyright :=
  ⟨"복제", "제2조제22호", "“복제”는 인쇄ㆍ사진촬영ㆍ복사ㆍ녹음ㆍ녹화 그 밖의 방법으로 일시적 또는 영구적으로 유형물에 고정하거나 다시 제작하는 것을 말하며, 건축물의 경우에는 그 건축을 위한 모형 또는 설계도서에 따라 이를 시공하는 것을 포함한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«배포» : LegalTerm .copyright :=
  ⟨"배포", "제2조제23호", "“배포”는 저작물등의 원본 또는 그 복제물을 공중에게 대가를 받거나 받지 아니하고 양도 또는 대여하는 것을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«발행» : LegalTerm .copyright :=
  ⟨"발행", "제2조제24호", "“발행”은 저작물 또는 음반을 공중의 수요를 충족시키기 위하여 복제ㆍ배포하는 것을 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«공표» : LegalTerm .copyright :=
  ⟨"공표", "제2조제25호", "“공표”는 저작물을 공연, 공중송신 또는 전시 그 밖의 방법으로 공중에게 공개하는 경우와 저작물을 발행하는 경우를 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«저작권신탁관리업» : LegalTerm .copyright :=
  ⟨"저작권신탁관리업", "제2조제26호", "“저작권신탁관리업”은 저작재산권자, 배타적발행권자, 출판권자, 저작인접권자 또는 데이터베이스제작자의 권리를 가진 자를 위하여 그 권리의 전부 또는 일부를 신탁받아 이를 지속적으로 관리하는 업을 말하며, 저작물등의 이용과 관련하여 포괄적으로 대리하는 경우를 포함한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«저작권대리중개업» : LegalTerm .copyright :=
  ⟨"저작권대리중개업", "제2조제27호", "“저작권대리중개업”은 저작재산권자, 배타적발행권자, 출판권자, 저작인접권자 또는 데이터베이스제작자의 권리를 가진 자를 위하여 그 권리의 이용에 관한 대리 또는 중개행위를 하는 업을 말한다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«기술적 보호조치» : LegalTerm .copyright :=
  ⟨"기술적 보호조치", "제2조제28호", "“기술적 보호조치”란 다음 각 목의 어느 하나에 해당하는 조치를 말한다.\n가. 저작권, 그 밖에 이 법에 따라 보호되는 권리의 행사와 관련하여 이 법에 따라 보호되는 저작물등에 대한 접근을 효과적으로 방지하거나 억제하기 위하여 그 권리자나 권리자의 동의를 받은 자가 적용하는 기술적 조치\n나. 저작권, 그 밖에 이 법에 따라 보호되는 권리에 대한 침해 행위를 효과적으로 방지하거나 억제하기 위하여 그 권리자나 권리자의 동의를 받은 자가 적용하는 기술적 조치"⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«권리관리정보» : LegalTerm .copyright :=
  ⟨"권리관리정보", "제2조제29호", "“권리관리정보”는 다음 각 목의 어느 하나에 해당하는 정보나 그 정보를 나타내는 숫자 또는 부호로서 각 정보가 저작권, 그 밖에 이 법에 따라 보호되는 권리에 의하여 보호되는 저작물등의 원본이나 그 복제물에 붙여지거나 그 공연ㆍ실행 또는 공중송신에 수반되는 것을 말한다.\n가. 저작물등을 식별하기 위한 정보\n나. 저작권, 그 밖에 이 법에 따라 보호되는 권리를 가진 자를 식별하기 위한 정보\n다. 저작물등의 이용 방법 및 조건에 관한 정보"⟩

/-- 제2조제30호. 정의 선언. -/
def «정의».«온라인서비스제공자» : LegalTerm .copyright :=
  ⟨"온라인서비스제공자", "제2조제30호", "“온라인서비스제공자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 이용자가 선택한 저작물등을 그 내용의 수정 없이 이용자가 지정한 지점 사이에서 정보통신망(「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 정보통신망을 말한다. 이하 같다)을 통하여 전달하기 위하여 송신하거나 경로를 지정하거나 연결을 제공하는 자(「전기통신사업법」 제2조제8호의 전기통신사업자를 포함한다)\n나. 이용자들이 정보통신망에 접속하거나 정보통신망을 통하여 저작물등을 복제ㆍ전송할 수 있도록 서비스를 제공하거나 그를 위한 설비를 제공 또는 운영하는 자"⟩

/-- 제2조제31호. 정의 선언. -/
def «정의».«업무상저작물» : LegalTerm .copyright :=
  ⟨"업무상저작물", "제2조제31호", "“업무상저작물”은 법인ㆍ단체 그 밖의 사용자(이하 “법인등”이라 한다)의 기획하에 법인등의 업무에 종사하는 자가 업무상 작성하는 저작물을 말한다."⟩

/-- 제2조제32호. 정의 선언. -/
def «정의».«공중» : LegalTerm .copyright :=
  ⟨"공중", "제2조제32호", "“공중”은 불특정 다수인(특정 다수인을 포함한다)을 말한다."⟩

/-- 제2조제33호. 정의 선언. -/
def «정의».«인증» : LegalTerm .copyright :=
  ⟨"인증", "제2조제33호", "“인증”은 저작물등의 이용허락 등을 위하여 정당한 권리자임을 증명하는 것을 말한다."⟩

/-- 제2조제34호. 정의 선언. -/
def «정의».«프로그램코드역분석» : LegalTerm .copyright :=
  ⟨"프로그램코드역분석", "제2조제34호", "“프로그램코드역분석”은 독립적으로 창작된 컴퓨터프로그램저작물과 다른 컴퓨터프로그램과의 호환에 필요한 정보를 얻기 위하여 컴퓨터프로그램저작물코드를 복제 또는 변환하는 것을 말한다."⟩

/-- 제2조제35호. 정의 선언. -/
def «정의».«라벨» : LegalTerm .copyright :=
  ⟨"라벨", "제2조제35호", "“라벨”이란 그 복제물이 정당한 권한에 따라 제작된 것임을 나타내기 위하여 저작물등의 유형적 복제물ㆍ포장 또는 문서에 부착ㆍ동봉 또는 첨부되거나 그러한 목적으로 고안된 표지를 말한다."⟩

/-- 제2조제36호. 정의 선언. -/
def «정의».«영화상영관등» : LegalTerm .copyright :=
  ⟨"영화상영관등", "제2조제36호", "“영화상영관등”이란 영화상영관, 시사회장, 그 밖에 공중에게 영상저작물을 상영하는 장소로서 상영자에 의하여 입장이 통제되는 장소를 말한다."⟩

/-- 제2조제37호. 정의 선언. -/
def «정의».«불법복제물» : LegalTerm .copyright :=
  ⟨"불법복제물", "제2조제37호", "“불법복제물”이란 저작권, 그 밖에 이 법에 따라 보호되는 권리를 침해하는 복제물을 말한다."⟩

/-- 제112조제1항. 설치 선언. -/
def «설치».«한국저작권위원회» : Institution .copyright :=
  ⟨"한국저작권위원회", "제112조제1항", .required, "저작권과 그 밖에 이 법에 따라 보호되는 권리(이하 이 장에서 “저작권”이라 한다)에 관한 사항을 심의하고, 저작권에 관한 분쟁(이하 “분쟁”이라 한다)을 알선ㆍ조정하며, 저작권 등록 관련 업무를 수행하고, 권리자의 권익증진 및 저작물등의 공정한 이용에 필요한 사업을 수행하기 위하여 한국저작권위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제112조의2제5항. 설치 선언. -/
def «설치».«분과위원회_제112조의2제5항» : Institution .copyright :=
  ⟨"분과위원회", "제112조의2제5항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 분야별로 분과위원회를 둘 수 있다. 분과위원회가 위원회로부터 위임받은 사항에 관하여 의결한 때에는 위원회가 의결한 것으로 본다."⟩

/-- 제120조제1항. 설치 선언. -/
def «설치».«저작권정보센터» : Institution .copyright :=
  ⟨"저작권정보센터", "제120조제1항", .required, "제113조제8호 및 제9호의 업무를 효율적으로 수행하기 위하여 위원회 내에 저작권정보센터를 둔다."⟩

/-- 제122조의6제1항. 설치 선언. -/
def «설치».«저작권보호심의위원회» : Institution .copyright :=
  ⟨"저작권보호심의위원회", "제122조의6제1항", .required, "제103조의3, 제133조의2 및 제133조의3에 따른 심의 및 저작권 보호와 관련하여 보호원의 원장이 요청하거나 심의위원회의 위원장이 회의에 부치는 사항의 심의를 위하여 보호원에 저작권보호심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

/-- 제122조의6제6항. 설치 선언. -/
def «설치».«분과위원회_제122조의6제6항» : Institution .copyright :=
  ⟨"분과위원회", "제122조의6제6항", .optional, "심의위원회의 업무를 효율적으로 수행하기 위하여 분과위원회를 둘 수 있다. 분과위원회가 심의위원회로부터 위임받은 사항에 관하여 의결한 때에는 심의위원회가 의결한 것으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제2항. 제1항에 따른 녹음물ㆍ녹화물의 1년 초과 보존 예외. -/
abbrev retention (overOneYear asRecord designatedPlace : Prop) : Prop :=
  overOneYear → asRecord ∧ designatedPlace

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제21호. ‘공동저작물’의 정의 중 ‘2명 이상’. -/
abbrev bound2i21 (people : Nat) : Prop :=
  people ≥ 2

/-- 제2조의2제1항. 저작권 보호 종합대책의 수립 등 중 ‘3년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제2조의2제2항. 저작권 보호 종합대책의 수립 등 중 ‘매년’의 주기. -/
abbrev annual2s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 외국인의 저작물 중 ‘30일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조. 보호받지 못하는 저작물 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제1항. 저작자 등의 추정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 동일성유지권 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 재판 등에서의 복제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 학교교육 목적 등에의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제9항. 학교교육 목적 등에의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제10항. 학교교육 목적 등에의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p10 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조제1항. 도서관등에서의 복제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 무명 또는 이명 저작물의 보호기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 업무상저작물의 보호기간 중 ‘50년 이내’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 50

/-- 제42조. 영상저작물의 보호기간 중 ‘50년 이내’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 50

/-- 제49조. 저작재산권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 등록의 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제3항. 등록의 절차 등 중 ‘1개월 이내’. -/
abbrev bound55p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제55조제4항. 등록의 절차 등 중 ‘1개월 이내’. -/
abbrev bound55p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제55조의3제1항. 변경등록등의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 배타적발행권자의 의무 중 ‘9개월 이내’. -/
abbrev bound58p1 (months : Nat) : Prop :=
  months ≤ 9

/-- 제60조제1항. 배타적발행권의 소멸통지 중 ‘6개월 이상’. -/
abbrev bound60p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제61조. 배타적발행권 소멸 후의 복제물의 배포 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제3항. 방송사업자의 실연자에 대한 보상 중 ‘매년’의 주기. -/
abbrev annual75p3 (years : Nat) : Prop :=
  years = 1

/-- 제76조제3항. 디지털음성송신사업자의 실연자에 대한 보상 중 ‘매년’의 주기. -/
abbrev annual76p3 (years : Nat) : Prop :=
  years = 1

/-- 제77조제1항. 공동실연자 중 ‘2명 이상’. -/
abbrev bound77p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제86조제1항. 보호기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제2항. 보호기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제2항제1호. 보호기간 중 ‘50년 이내’. -/
abbrev bound86p2i1 (years : Nat) : Prop :=
  years ≤ 50

/-- 제91조제1항. 보호받는 데이터베이스 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제92조. 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제94조제2항. 데이터베이스제작자의 권리제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조의3제1항. 프로그램의 저작재산권의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem101s3p1 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제101조의4제2항. 프로그램코드역분석 중 각 호의 결합(어느 하나). -/
abbrev anyItem101s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조의3제3항. 복제ㆍ전송자에 관한 정보 제공의 청구 중 ‘7일 이내’. -/
abbrev bound103s3p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제104조의2제3항. 기술적 보호조치의 무력화 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의3제1항. 권리관리정보의 제거ㆍ변경 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의4. 암호화된 방송 신호의 무력화 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의5. 라벨 위조 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제105조제7항. 저작권위탁관리업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제105조제12항. 저작권위탁관리업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조의4제2항. 이해충돌 방지ㆍ관리 및 신고 중 ‘매년’의 주기. -/
abbrev annual106s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제106조의4제3항. 이해충돌 방지ㆍ관리 및 신고 중 ‘매년’의 주기. -/
abbrev annual106s4p3 (years : Nat) : Prop :=
  years = 1

/-- 제108조의2. 징계의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem108s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조의3. 수수료의 요율 인하 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem108s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조의3제1호. 수수료의 요율 인하 요구 중 ‘100분의 3 이상’. -/
abbrev ratio108s3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제108조의3제2호. 수수료의 요율 인하 요구 중 ‘100분의 10 이상’. -/
abbrev ratio108s3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제109조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제109조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound109p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제109조제1항제9호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound109p1i9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제109조제2항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제109조제2항제3호. 허가의 취소 등 중 ‘3회 이상’. -/
abbrev bound109p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제111조제1항. 과징금 처분 중 ‘100분의 3 이하’. -/
abbrev ratio111p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제112조의2제1항. 위원회의 구성 중 ‘20명 이상 25명 이내’. -/
abbrev bound112s2p1 (people : Nat) : Prop :=
  people ≥ 20 ∧ people ≤ 25

/-- 제112조의2제4항. 위원회의 구성 중 ‘20명 이상’. -/
abbrev bound112s2p4 (people : Nat) : Prop :=
  people ≥ 20

/-- 제113조제3호. 업무 중 ‘3명 이상’. -/
abbrev bound113i3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제114조제1항. 조정부 중 ‘3명 이상’. -/
abbrev bound114p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제117조제2항. 조정의 성립 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조제2항. 조정의 성립 중 ‘3명 이상’. -/
abbrev bound117p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제117조제2항제2호. 조정의 성립 중 ‘1천만원 미만’(원 단위). -/
abbrev amount117p2i2 (won : Nat) : Prop :=
  won < 10000000

/-- 제117조제5항. 조정의 성립 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제1항. 감정 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제122조의3. 보호원의 정관 중 각 호의 결합(모두). -/
abbrev allItems122s3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제122조의4제1항. 보호원의 임원 중 ‘9명 이내’. -/
abbrev bound122s4p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제122조의6제2항. 심의위원회의 구성 중 ‘15명 이상 30명 이내’. -/
abbrev bound122s6p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 30

/-- 제124조제1항. 침해로 보는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제129조의2제2항. 정보의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem129s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제133조의2제2항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘3회 이상’. -/
abbrev bound133s2p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제133조의2제2항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘6개월 이내’. -/
abbrev bound133s2p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제133조의2제4항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘3회 이상’. -/
abbrev bound133s2p4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제133조의2제4항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘6개월 이내’. -/
abbrev bound133s2p4n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제133조의2제6항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘5일 이내’. -/
abbrev bound133s2p6 (days : Nat) : Prop :=
  days ≤ 5

/-- 제133조의2제6항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘10일 이내’. -/
abbrev bound133s2p6n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제133조의2제6항. 정보통신망을 통한 불법복제물등의 삭제명령 등 중 ‘15일 이내’. -/
abbrev bound133s2p6n3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제133조의3제2항. 시정권고 등 중 ‘5일 이내’. -/
abbrev bound133s3p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제133조의3제2항. 시정권고 등 중 ‘10일 이내’. -/
abbrev bound133s3p2n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제133조의4제3항. 긴급차단 중 ‘5일 이내’. -/
abbrev bound133s4p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제133조의4제5항. 긴급차단 중 ‘5일 이내’. -/
abbrev bound133s4p5 (days : Nat) : Prop :=
  days ≤ 5

/-- 제136조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound136p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제136조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount136p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제136조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound136p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제136조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount136p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제136조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem136p3 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4

/-- 제136조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound136p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제136조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount136p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제137조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제137조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound137p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제137조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount137p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제138조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem138 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제138조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount138 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제141조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare141 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제142조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount142p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제142조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem142p2 (item1 item2 item2s2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제142조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount142p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제142조제3항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount142p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Copyright
