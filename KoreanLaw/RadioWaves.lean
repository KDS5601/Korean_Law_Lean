import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전파법 -/

namespace KoreanLaw.RadioWaves

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«전파» : LegalTerm .radioWaves :=
  ⟨"전파", "제2조제1항제1호", "\"전파\"란 인공적인 유도(誘導) 없이 공간에 퍼져 나가는 전자파로서 국제전기통신연합이 정한 범위의 주파수를 가진 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«주파수분배» : LegalTerm .radioWaves :=
  ⟨"주파수분배", "제2조제1항제2호", "\"주파수분배\"란 특정한 주파수의 용도를 정하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«주파수할당» : LegalTerm .radioWaves :=
  ⟨"주파수할당", "제2조제1항제3호", "\"주파수할당\"이란 특정한 주파수를 이용할 수 있는 권리를 특정인에게 주는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«주파수지정» : LegalTerm .radioWaves :=
  ⟨"주파수지정", "제2조제1항제4호", "\"주파수지정\"이란 허가나 신고로 개설하는 무선국에서 이용할 특정한 주파수를 지정하는 것을 말한다."⟩

/-- 제2조제1항제4호의2. 정의 선언. -/
def «정의».«주파수 사용승인» : LegalTerm .radioWaves :=
  ⟨"주파수 사용승인", "제2조제1항제4호의2", "\"주파수 사용승인\"이란 안보ㆍ외교적 목적 또는 국제적ㆍ국가적 행사 등을 위하여 특정한 주파수의 사용을 허용하는 것을 말한다."⟩

/-- 제2조제1항제4호의3. 정의 선언. -/
def «정의».«주파수회수» : LegalTerm .radioWaves :=
  ⟨"주파수회수", "제2조제1항제4호의3", "\"주파수회수\"란 주파수할당, 주파수지정 또는 주파수 사용승인의 전부나 일부를 철회하는 것을 말한다."⟩

/-- 제2조제1항제4호의4. 정의 선언. -/
def «정의».«주파수재배치» : LegalTerm .radioWaves :=
  ⟨"주파수재배치", "제2조제1항제4호의4", "\"주파수재배치\"란 주파수회수를 하고 이를 대체하여 주파수할당, 주파수지정 또는 주파수 사용승인을 하는 것을 말한다."⟩

/-- 제2조제1항제4호의5. 정의 선언. -/
def «정의».«주파수 공동사용» : LegalTerm .radioWaves :=
  ⟨"주파수 공동사용", "제2조제1항제4호의5", "\"주파수 공동사용\"이란 둘 이상의 주파수 이용자가 동일한 범위의 주파수를 상호 배제하지 아니하고 사용하는 것을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«무선설비» : LegalTerm .radioWaves :=
  ⟨"무선설비", "제2조제1항제5호", "\"무선설비\"란 전파를 보내거나 받는 전기적 시설을 말한다."⟩

/-- 제2조제1항제5호의2. 정의 선언. -/
def «정의».«무선통신» : LegalTerm .radioWaves :=
  ⟨"무선통신", "제2조제1항제5호의2", "\"무선통신\"이란 전파를 이용하여 모든 종류의 기호ㆍ신호ㆍ문언ㆍ영상ㆍ음향 등의 정보를 보내거나 받는 것을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«무선국» : LegalTerm .radioWaves :=
  ⟨"무선국", "제2조제1항제6호", "\"무선국(無線局)\"이란 무선설비와 무선설비를 조작하는 자의 총체를 말한다. 다만, 방송수신만을 목적으로 하는 것은 제외한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«무선종사자» : LegalTerm .radioWaves :=
  ⟨"무선종사자", "제2조제1항제7호", "\"무선종사자\"란 무선설비를 조작하거나 설치공사를 하는 사람으로서 제70조제2항에 따라 기술자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«시설자» : LegalTerm .radioWaves :=
  ⟨"시설자", "제2조제1항제8호", "\"시설자\"란 과학기술정보통신부장관으로부터 무선국의 개설허가를 받거나 과학기술정보통신부장관에게 개설신고를 하고 무선국을 개설한 자를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«방송국» : LegalTerm .radioWaves :=
  ⟨"방송국", "제2조제1항제9호", "\"방송국\"이란 공중(公衆)이 방송신호를 직접 수신할 수 있도록 할 목적으로 개설한 무선국을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«우주국» : LegalTerm .radioWaves :=
  ⟨"우주국", "제2조제1항제10호", "\"우주국(宇宙局)\"이란 인공위성에 개설한 무선국을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«지구국» : LegalTerm .radioWaves :=
  ⟨"지구국", "제2조제1항제11호", "\"지구국(地球局)\"이란 우주국과 통신을 하기 위하여 지구에 개설한 무선국을 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«위성망» : LegalTerm .radioWaves :=
  ⟨"위성망", "제2조제1항제12호", "\"위성망\"이란 우주국과 지구국으로 구성된 통신망(위성주파수와 위성궤도를 포함한다. 이하 같다)의 총체를 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«위성궤도» : LegalTerm .radioWaves :=
  ⟨"위성궤도", "제2조제1항제13호", "\"위성궤도\"란 우주국의 위치나 궤적(軌跡)을 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«전자파장해» : LegalTerm .radioWaves :=
  ⟨"전자파장해", "제2조제1항제14호", "\"전자파장해\"란 전자파를 발생시키는 기자재로부터 전자파가 방사(放射: 전자파에너지가 공간으로 퍼져나가는 것을 말한다) 또는 전도[전도: 전자파에너지가 전원선(電源線)을 통하여 흐르는 것을 말한다]되어 다른 기자재의 성능에 장해를 주는 것을 말한다."⟩

/-- 제2조제1항제15호. 정의 선언. -/
def «정의».«전자파적합» : LegalTerm .radioWaves :=
  ⟨"전자파적합", "제2조제1항제15호", "\"전자파적합\"이란 전자파장해를 일으키는 기자재나 전자파로부터 영향을 받는 기자재가 제47조의3제1항에 따른 전자파장해 방지기준 및 보호기준에 적합한 것을 말한다."⟩

/-- 제2조제1항제16호. 정의 선언. -/
def «정의».«방송통신기자재» : LegalTerm .radioWaves :=
  ⟨"방송통신기자재", "제2조제1항제16호", "\"방송통신기자재\"란 방송통신설비에 사용하는 장치ㆍ기기ㆍ부품 또는 선조(線條) 등을 말한다."⟩

/-- 제2조제1항제17호. 정의 선언. -/
def «정의».«전파환경» : LegalTerm .radioWaves :=
  ⟨"전파환경", "제2조제1항제17호", "\"전파환경\"이란 인체, 기자재, 무선설비 등을 둘러싸고 있는 전파의 세기, 잡음 등 전자파의 총체적인 분포 상황을 말한다."⟩

/-- 제18조의9제1항. 설치 선언. -/
def «설치».«공공용 주파수 정책협의회» : Institution .radioWaves :=
  ⟨"공공용 주파수 정책협의회", "제18조의9제1항", .required, "공공용 주파수의 합리적인 공급 방안에 관한 다음 각 호의 사항을 협의ㆍ조정하기 위하여 과학기술정보통신부에 공공용 주파수 정책협의회(이하 \"정책협의회\"라 한다)를 둔다.\n1. 제18조의6제3항 및 제4항에 따른 이용계획서의 적정성 평가에 관한 사항\n2. 공공용 주파수 공급 우선순위에 관한 사항\n3. 그 밖에 공공용 주파수의 공급에 관하여 과학기술정보통신부장관이 정책협의회의 논의가 필요하다고 인정하는 사항"⟩

/-- 제66조제1항. 설치 선언. -/
def «설치».«한국방송통신전파진흥원» : Institution .radioWaves :=
  ⟨"한국방송통신전파진흥원", "제66조제1항", .required, "전파의 효율적 관리 및 방송ㆍ통신ㆍ전파의 진흥을 위한 사업과 정부로부터 위탁받은 업무를 수행하기 위하여 한국방송통신전파진흥원(이하 \"진흥원\"이라 한다)을 설립한다."⟩

/-- 제66조의2제1항. 설치 선언. -/
def «설치».«한국전파진흥협회» : Institution .radioWaves :=
  ⟨"한국전파진흥협회", "제66조의2제1항", .optional, "다음 각 호의 사업 등을 효율적으로 수행하기 위하여 한국전파진흥협회(이하 \"협회\"라 한다)를 설립할 수 있다.\n1. 새로운 전파이용 기술의 실용화 및 보급 촉진\n2. 전파자원의 효율적인 이용과 전파방송산업 발전의 기반 조성에 관한 사업\n3. 전파이용 기술의 표준화에 관한 사업\n4. 전파이용 및 방송 기술 전문인력 양성사업\n5. 제1호부터 제4호까지의 사업과 관련하여 국가 또는 유관기관ㆍ단체가 위탁한 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의3제1항. 주파수 공동사용 제공 시 제6조의4 방송사업용 주파수에 필요한 합의. -/
abbrev sharing (ordered forBroadcast agreedByCommission : Prop) : Prop :=
  ordered ∧ forBroadcast → agreedByCommission

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 주파수회수 또는 주파수재배치 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의2제1항. 이의신청 등 중 ‘30일 이내’. -/
abbrev bound7s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조의2제2항. 이의신청 등 중 ‘30일 이내’. -/
abbrev bound7s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 전파진흥기본계획 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제3항. 전파진흥기본계획 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제5항. 전파진흥기본계획 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의3제3항. 비면허무선기기지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 주파수할당 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조. 주파수할당의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제8항. 주파수이용권 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제1항. 주파수할당의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의3제1항. 주파수 사용승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의5. 중장기 공공용 주파수 이용 계획의 제출 중 ‘매년’의 주기. -/
abbrev annual18s5 (years : Nat) : Prop :=
  years = 1

/-- 제18조의6제1항. 공공용 주파수 수급계획의 수립 중 ‘매년’의 주기. -/
abbrev annual18s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조의6제2항. 공공용 주파수 수급계획의 수립 중 ‘매년’의 주기. -/
abbrev annual18s6p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조의6제4항. 공공용 주파수 수급계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의6제5항. 공공용 주파수 수급계획의 수립 중 ‘매년’의 주기. -/
abbrev annual18s6p5 (years : Nat) : Prop :=
  years = 1

/-- 제18조의8제3항. 공공용 주파수 적정성 조사ㆍ분석기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의2제1항. 신고를 통한 무선국 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 무선국 개설의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제20조제2항. 무선국 개설의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제1항. 주파수 사용승인 및 무선국 개설허가의 유효기간 중 ‘10년 이내’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제22조제1항. 주파수 사용승인 및 무선국 개설허가의 유효기간 중 ‘7년 이내’. -/
abbrev bound22p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제23조제1항. 시설자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제4항. 시설자의 지위승계 중 ‘7일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제23조제7항. 시설자의 지위승계 중 ‘2명 이상’. -/
abbrev bound23p7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조제1항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제1항. 검사의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의2제1항. 무선국의 폐지 및 운용 휴지 중 ‘1개월 이상’. -/
abbrev bound25s2p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제25조의2제1항. 무선국의 폐지 및 운용 휴지 중 ‘1개월 이상’. -/
abbrev bound25s2p1n2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제29조제3항. 혼신 등의 방지 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제2항. 위성주파수이용권의 양도ㆍ임대 등 중 ‘3년 이상’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제41조제7항. 위성주파수이용권의 양도ㆍ임대 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조의2제4항. 우주국 무선설비의 양도ㆍ임대 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2제2항. 위성운용계획의 제출 등 중 ‘6개월 이내’. -/
abbrev bound44s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조. 우주전파재난관리 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle51 (years : Nat) : Prop :=
  years = 5

/-- 제58조제1항. 산업ㆍ과학ㆍ의료용 전파응용설비 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조의3제1항. 적합성평가의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조의4제1항. 적합성평가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조의4제2항. 적합성평가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조의5제5항. 시험기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s5p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조의7제2항. 지정시험기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조의7제2항. 지정시험기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound58s7p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조의7제3항. 지정시험기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의7제3항제3호. 지정시험기관의 지정 취소 등 중 ‘2회 이상’. -/
abbrev bound58s7p3i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제58조의11제1항. 부적합 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제69조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item1s3 item2 item3 item3s2 item5 item5s2 item5s3 item5s4 item5s5 item5s6 item6 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item2 ∨ item3 ∨ item3s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item5s6 ∨ item6

/-- 제71조의2제1항. 조사 및 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem71s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제1항. 무선국의 개설허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제2항. 무선국의 개설허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 item4 item4s2 item4s3 item4s4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제72조제2항. 무선국의 개설허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound72p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제72조제2항제7호. 무선국의 개설허가 취소 등 중 ‘6개월 이상’. -/
abbrev bound72p2i7 (months : Nat) : Prop :=
  months ≥ 6

/-- 제72조제3항. 무선국의 개설허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조제1항. 과징금의 부과ㆍ징수 중 ‘3천만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제73조제2항. 과징금의 부과ㆍ징수 중 ‘5억원 이하’(원 단위). -/
abbrev amount73p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제76조제1항. 무선종사자의 기술자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제77조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제80조제1항. 벌칙 중 ‘1년 이상 15년 이하’. -/
abbrev bound80p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 15

/-- 제80조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound80p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제81조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound81p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제81조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount81p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제82조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제82조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제82조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제82조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound82p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제82조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제83조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound83p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제83조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound83p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제83조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount83p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제84조. 벌칙 중 ‘3년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 3

/-- 제84조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제86조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item3 item4 item4s2 item5 item5s2 item5s3 item5s4 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6

/-- 제86조. 벌칙 중 ‘1년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≤ 1

/-- 제86조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제87조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem87 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제88조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare88 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제89조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조의2. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount89s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제89조의3. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s3 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제89조의3. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount89s3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제90조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90 (item1 item1s2 item2 item2s2 item2s3 item3 item4 item5 item5s2 item5s3 item5s4 item5s5 item5s6 item5s7 item5s8 item5s9 item5s10 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item5s6 ∨ item5s7 ∨ item5s8 ∨ item5s9 ∨ item5s10 ∨ item6

/-- 제90조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount90 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제91조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제91조. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount91 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제92조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제92조. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount92 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.RadioWaves
