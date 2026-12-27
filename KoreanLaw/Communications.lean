import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방송통신발전 기본법 -/

namespace KoreanLaw.Communications

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방송통신» : LegalTerm .communications :=
  ⟨"방송통신", "제2조제1호", "\"방송통신\"이란 유선ㆍ무선ㆍ광선(光線) 또는 그 밖의 전자적 방식에 의하여 방송통신콘텐츠를 송신(공중에게 송신하는 것을 포함한다)하거나 수신하는 것과 이에 수반하는 일련의 활동 등을 말하며, 다음 각 목의 것을 포함한다.\n가. 「방송법」 제2조에 따른 방송\n나. 「인터넷 멀티미디어 방송사업법」 제2조에 따른 인터넷 멀티미디어 방송\n다. 「전기통신기본법」 제2조에 따른 전기통신"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방송통신콘텐츠» : LegalTerm .communications :=
  ⟨"방송통신콘텐츠", "제2조제2호", "\"방송통신콘텐츠\"란 유선ㆍ무선ㆍ광선 또는 그 밖의 전자적 방식에 의하여 송신되거나 수신되는 부호ㆍ문자ㆍ음성ㆍ음향 및 영상을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방송통신설비» : LegalTerm .communications :=
  ⟨"방송통신설비", "제2조제3호", "\"방송통신설비\"란 방송통신을 하기 위한 기계ㆍ기구ㆍ선로(線路) 또는 그 밖에 방송통신에 필요한 설비를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«방송통신기자재» : LegalTerm .communications :=
  ⟨"방송통신기자재", "제2조제4호", "\"방송통신기자재\"란 방송통신설비에 사용하는 장치ㆍ기기ㆍ부품 또는 선조(線條) 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«방송통신서비스» : LegalTerm .communications :=
  ⟨"방송통신서비스", "제2조제5호", "\"방송통신서비스\"란 방송통신설비를 이용하여 직접 방송통신을 하거나 타인이 방송통신을 할 수 있도록 하는 것 또는 이를 위하여 방송통신설비를 타인에게 제공하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«방송통신사업자» : LegalTerm .communications :=
  ⟨"방송통신사업자", "제2조제6호", "\"방송통신사업자\"란 관련 법령에 따라 과학기술정보통신부장관 또는 방송미디어통신위원회에 신고ㆍ등록ㆍ승인ㆍ허가 및 이에 준하는 절차를 거쳐 방송통신서비스를 제공하는 자를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«한국정보통신진흥협회» : Institution .communications :=
  ⟨"한국정보통신진흥협회", "제15조제1항", .optional, "정보통신서비스 제공자 및 정보통신망과 관련된 사업을 경영하는 자는 정보통신의 발전을 위하여 대통령령으로 정하는 바에 따라 과학기술정보통신부장관의 인가를 받아 한국정보통신진흥협회(이하 \"진흥협회\"라 한다)를 설립할 수 있다."⟩

/-- 제22조제4항. 설치 선언. -/
def «설치».«남북방송통신교류 추진위원회» : Institution .communications :=
  ⟨"남북방송통신교류 추진위원회", "제22조제4항", .required, "남북 간 방송통신 교류 및 협력을 추진하기 위하여 방송미디어통신위원회에 남북방송통신교류 추진위원회를 둔다."⟩

/-- 제27조제2항. 설치 선언. -/
def «설치».«방송통신발전기금운용심의회» : Institution .communications :=
  ⟨"방송통신발전기금운용심의회", "제27조제2항", .required, "기금의 공정하고 효율적인 관리ㆍ운용을 위하여 방송통신발전기금운용심의회를 둔다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«한국정보통신기술협회» : Institution .communications :=
  ⟨"한국정보통신기술협회", "제34조제1항", .optional, "정보통신의 표준 제정, 보급 및 정보통신 기술 지원 등 표준화에 관한 업무를 효율적으로 추진하기 위하여 과학기술정보통신부장관의 인가를 받아 한국정보통신기술협회(이하 \"기술협회\"라 한다)를 설립할 수 있다."⟩

/-- 제35조의2제1항. 설치 선언. -/
def «설치».«통신재난관리심의위원회» : Institution .communications :=
  ⟨"통신재난관리심의위원회", "제35조의2제1항", .required, "통신재난관리에 관한 다음 각 호의 사항을 심의하기 위하여 과학기술정보통신부에 통신재난관리심의위원회(이하 \"심의위원회\"라 한다)를 둔다.\n1. 제35조에 따른 방송통신재난관리기본계획 중 통신 분야에 관한 사항\n2. 제35조의3에 따른 통신시설의 등급 지정에 관한 사항\n3. 제35조제1항제1호, 제4호 및 제5호에 해당하는 사업자(이하 \"주요통신사업자\"라 한다)의 제36조의2에 따른 방송통신재난관리계획의 이행 여부에 대한 지도ㆍ점검에 관한 사항\n4. 제37조에 따른 방송통신설비(통신설비로 한정한다)의 통합 운용에 관한 사항\n5. 제37조의2에 따른 무선통신시설의 공동이용 등에 관한 사항\n6. 그 밖에 통신재난관리를 위하여 필요한 사항"⟩

/-- 제39조제1항. 설치 선언. -/
def «설치».«방송통신재난 대책본부» : Institution .communications :=
  ⟨"방송통신재난 대책본부", "제39조제1항", .optional, "과학기술정보통신부장관 또는 방송미디어통신위원회는 방송통신재난의 피해가 광범위하여 정부 차원의 종합적인 대처가 필요한 경우에 방송통신재난 대책본부(이하 \"대책본부\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 시청자와 이용자의 권익 보호. -/
abbrev equalTreatment (serviceProvider providingServices justCause viewerDiscrimination userDiscrimination : Prop) : Prop :=
  serviceProvider ∧ providingServices ∧ ¬ justCause → ¬ (viewerDiscrimination ∨ userDiscrimination)

/-- 제5조제2항. 방송통신 규제의 원칙 중 주기 ‘매년’. -/
def intervalYears5p2 : Nat := 1

/-- 제6조. 다른 법률과의 관계. -/
abbrev applicability (communicationsMatter specialRule thisActApplies : Prop) : Prop :=
  communicationsMatter ∧ ¬ specialRule → thisActApplies

/-- 제8조제2항. 방송통신기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제25조의2제1항. 분담금에 대한 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound25s2p1 (days : Nat) : Prop := days ≤ 60

/-- 제25조의2제2항. 분담금에 대한 이의신청 중 수치 기준 ‘30일 이내’. -/
abbrev bound25s2p2 (days : Nat) : Prop := days ≤ 30

/-- 제26조제1항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item9s2 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제27조제3항. 기금의 관리ㆍ운용 중 수치 기준 ‘10명 이내’. -/
abbrev bound27p3 (people : Nat) : Prop := people ≤ 10

/-- 제28조제5항. 기술기준 중 각 호의 결합(어느 하나). -/
abbrev items28p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 방송통신재난관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제37조의2제2항. 재난 시 무선통신시설의 공동이용 등 중 각 호의 결합(모두). -/
abbrev items37s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제40조제1항. 재난방송 등 중 각 호의 결합(어느 하나). -/
abbrev items40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 재난방송 등 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev items43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound46_1 (years : Nat) : Prop := years ≤ 1

/-- 제46조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound46_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제48조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제1항. 과태료 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound48p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items48p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제48조제2항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound48p2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.Communications
