import KoreanLaw.Declaration
import KoreanLaw.YouthProtection

/-! 게임산업진흥에 관한 법률 -/

namespace KoreanLaw.Games

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«게임물» : LegalTerm .games :=
  ⟨"게임물", "제2조제1호", "“게임물”이라 함은 컴퓨터프로그램 등 정보처리 기술이나 기계장치를 이용하여 오락을 할 수 있게 하거나 이에 부수하여 여가선용, 학습 및 운동효과 등을 높일 수 있도록 제작된 영상물 또는 그 영상물의 이용을 주된 목적으로 제작된 기기 및 장치를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 사행성게임물\n나. 「관광진흥법」 제3조에 따른 관광사업의 규율대상이 되는 것. 다만, 게임물의 성격이 섞여 있는 테마파크시설은 제외한다.\n다. 게임물과 게임물이 아닌 것이 섞여 있는 것으로서 문화체육관광부장관이 정하여 고시하는 것"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«사행성게임물» : LegalTerm .games :=
  ⟨"사행성게임물", "제2조제1호의2", "“사행성게임물”이라 함은 다음 각 목에 해당하는 게임물로서, 그 결과에 따라 재산상 이익 또는 손실을 주는 것을 말한다.\n가. 베팅이나 배당을 내용으로 하는 게임물\n나. 우연적인 방법으로 결과가 결정되는 게임물\n다. 「한국마사회법」에서 규율하는 경마와 이를 모사한 게임물\n라. 「경륜ㆍ경정법」에서 규율하는 경륜ㆍ경정과 이를 모사한 게임물\n마. 「관광진흥법」에서 규율하는 카지노와 이를 모사한 게임물\n바. 그 밖에 대통령령으로 정하는 게임물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«게임물내용정보» : LegalTerm .games :=
  ⟨"게임물내용정보", "제2조제2호", "“게임물내용정보”라 함은 게임물의 내용에 대한 폭력성ㆍ선정성(煽情性) 또는 사행성(射倖性)의 여부 또는 그 정도와 그 밖에 게임물의 운영에 관한 정보를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«게임산업» : LegalTerm .games :=
  ⟨"게임산업", "제2조제3호", "“게임산업”이라 함은 게임물 또는 게임상품(게임물을 이용하여 경제적 부가가치를 창출하는 유ㆍ무형의 재화ㆍ서비스 및 그의 복합체를 말한다. 이하 같다)의 제작ㆍ유통ㆍ이용제공 및 이에 관한 서비스와 관련된 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«게임제작업» : LegalTerm .games :=
  ⟨"게임제작업", "제2조제4호", "“게임제작업”이라 함은 게임물을 기획하거나 복제하여 제작하는 영업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«게임배급업» : LegalTerm .games :=
  ⟨"게임배급업", "제2조제5호", "“게임배급업”이라 함은 게임물을 수입(원판수입을 포함한다)하거나 그 저작권을 소유ㆍ관리하면서 게임제공업을 하는 자 등에게 게임물을 공급하는 영업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«게임제공업» : LegalTerm .games :=
  ⟨"게임제공업", "제2조제6호", "“게임제공업”이라 함은 공중이 게임물을 이용할 수 있도록 이를 제공하는 영업을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 경우는 제외한다.\n가. 「관광진흥법」에 의한 카지노업을 하는 경우\n나. 「사행행위 등 규제 및 처벌특례법」에 의한 사행기구를 갖추어 사행행위를 하는 경우\n다. 제4호부터 제6호까지, 제6호의2, 제7호 및 제8호에서 규정한 영업 외의 영업을 하면서 고객의 유치 또는 광고 등을 목적으로 해당 영업소의 고객이 게임물을 이용할 수 있도록 하는 경우로서 대통령령으로 정하는 종류 및 방법 등에 의하여 게임물을 제공하는 경우\n라. 제7호에 따른 인터넷컴퓨터게임시설제공업의 경우\n마. 제22조제2항의 규정에 따라 사행성게임물에 해당되어 등급분류 거부결정을 받은 게임물을 제공하는 경우\n바. 제1호나목 단서에 따른 게임물로서 「관광진흥법」에 따른 테마파크시설을 이용에 제공하는 경우. 다만, 안전성 관리 필요성이 크지 아니한 테마파크시설로서 문화체육관광부장관이 정하여 고시하는 것은 제외한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«인터넷컴퓨터게임시설제공업» : LegalTerm .games :=
  ⟨"인터넷컴퓨터게임시설제공업", "제2조제7호", "“인터넷컴퓨터게임시설제공업”이라 함은 컴퓨터 등 필요한 기자재를 갖추고 공중이 게임물을 이용하게 하거나 부수적으로 그 밖의 정보제공물을 이용할 수 있도록 하는 영업을 말한다. 다만, 제4호부터 제6호까지, 제6호의2, 제7호 및 제8호에서 규정한 영업 외의 영업을 하면서 고객의 유치 또는 광고 등을 목적으로 컴퓨터 등 필요한 기자재를 갖추고 해당 영업소의 고객이 게임물을 이용하게 하거나 부수적으로 정보제공물을 이용할 수 있도록 하는 경우로서 대통령령으로 정하는 종류 및 방법 등에 따라 게임물을 제공하는 경우는 제외한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«복합유통게임제공업» : LegalTerm .games :=
  ⟨"복합유통게임제공업", "제2조제8호", "“복합유통게임제공업”이라 함은 청소년게임제공업 또는 인터넷컴퓨터게임시설제공업과 이 법에 의한 다른 영업 또는 다른 법률에 의한 영업을 동일한 장소에서 함께 영위하는 영업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«게임물 관련사업자» : LegalTerm .games :=
  ⟨"게임물 관련사업자", "제2조제9호", "“게임물 관련사업자”라 함은 제4호부터 제6호까지, 제6호의2, 제7호 및 제8호의 영업을 하는 자를 말한다. 다만, 제6호다목 및 제7호 단서에 따른 영업을 하는 자는 제28조의 적용에 한정하여 게임물 관련사업자로 본다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .games :=
  ⟨"청소년", "제2조제10호", "“청소년”이란 「청소년 보호법」 제2조제1호에 따른 청소년을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«확률형 아이템» : LegalTerm .games :=
  ⟨"확률형 아이템", "제2조제11호", "“확률형 아이템”이란 게임물 이용자가 직접적ㆍ간접적으로 유상으로 구매하는 게임아이템[유상으로 구매하는 게임아이템(게임의 진행을 위하여 게임 내에서 사용되는 도구를 말한다. 이하 같다)과 무상으로 얻는 게임아이템을 결합하여 얻는 게임아이템을 포함한다] 중 구체적 종류, 효과 및 성능 등이 우연적 요소에 의하여 결정되는 것을 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«게임물관리위원회» : Institution .games :=
  ⟨"게임물관리위원회", "제16조제1항", .required, "게임물의 윤리성 및 공공성을 확보하고 사행심 유발 또는 조장을 방지하며 청소년을 보호하고 불법 게임물의 유통을 방지하기 위하여 게임물관리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제16조제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .games :=
  ⟨"분과위원회", "제16조제6항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 필요한 경우 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제10호. 청소년 보호법 제2조제1호의 연령과 연도 기준을 따른다. -/
abbrev youth (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  YouthProtection.youth age reachedYearOfNineteenthBirthday

/-- 제21조제2항. 각 등급에서 정한 나이 및 청소년 해당 여부에 따른 이용 범위. -/
inductive Rating where
  | allAges | twelve | fifteen | adultsOnly

/-- 제21조제2항. 제4호의 청소년이용불가는 제2조제10호의 정의를 사용한다. -/
abbrev agePermitted (rating : Rating) (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  match rating with
  | .allAges => True
  | .twelve => 12 ≤ age
  | .fifteen => 15 ≤ age
  | .adultsOnly => ¬youth age reachedYearOfNineteenthBirthday

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 게임산업진흥종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항제2호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound5p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제3항. 유통질서의 확립 중 ‘3시간 이내’. -/
abbrev bound9p3 (hours : Nat) : Prop :=
  hours ≤ 3

/-- 제12조의3제4항. 게임과몰입 예방조치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의3제6항. 게임과몰입 예방조치 등 중 ‘10일 이내’. -/
abbrev bound12s3p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제3항. 게임물관리위원회 중 ‘9명 이내’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제17조의2제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 위원회규정의 제정과 개정 등 중 ‘20일 이상’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≥ 20

/-- 제21조제2항제2호. 등급분류 중 ‘12세 미만’. -/
abbrev bound21p2i2 (age : Nat) : Prop :=
  age < 12

/-- 제21조제2항제3호. 등급분류 중 ‘15세 미만’. -/
abbrev bound21p2i3 (age : Nat) : Prop :=
  age < 15

/-- 제21조제5항. 등급분류 중 ‘24시간 이내’. -/
abbrev bound21p5 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제21조제6항. 등급분류 중 ‘24시간 이내’. -/
abbrev bound21p6 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제21조제7항. 등급분류 중 ‘7일 이내’. -/
abbrev bound21p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조의2제1항. 자체등급분류사업자의 지정 중 ‘3년 이내’. -/
abbrev bound21s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조의2제2항제3호. 자체등급분류사업자의 지정 중 ‘2인 이상’. -/
abbrev bound21s2p2i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조의3제1항제7호. 자체등급분류사업자 등의 준수사항 중 ‘4회 이상’. -/
abbrev bound21s3p1i7 (times : Nat) : Prop :=
  times ≥ 4

/-- 제21조의3제1항제10호. 자체등급분류사업자 등의 준수사항 중 ‘1회 이상’. -/
abbrev bound21s3p1i10 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의5제1항. 해외 게임물의 이용제공 중 각 호의 결합(모두). -/
abbrev allItems21s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제21조의6제2항. 자체등급분류사업자의 재지정 중 ‘5년 이내’. -/
abbrev bound21s6p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조의7제1항. 자체등급분류사업자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의7제1항. 자체등급분류사업자의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound21s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의7제4항. 자체등급분류사업자의 지정취소 등 중 ‘10일 이내’. -/
abbrev bound21s7p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제1항. 등급의 재분류 등 중 ‘30일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제2항. 등급의 재분류 등 중 ‘15일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제24조. 등급분류의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제1항. 등급분류 업무의 위탁 등 중 ‘5년 이내’. -/
abbrev bound24s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조의2제3항. 등급분류 업무의 위탁 등 중 ‘5년 이내’. -/
abbrev bound24s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조의3제1호. 등급분류기관의 준수사항 중 ‘10일 이내’. -/
abbrev bound24s3i1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의3제1호의2. 등급분류기관의 준수사항 중 ‘10일 이내’. -/
abbrev bound24s3i1s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의3제2호. 등급분류기관의 준수사항 중 ‘매년’의 주기. -/
abbrev annual24s3i2 (years : Nat) : Prop :=
  years = 1

/-- 제24조의3제3호. 등급분류기관의 준수사항 중 ‘매년’의 주기. -/
abbrev annual24s3i3 (years : Nat) : Prop :=
  years = 1

/-- 제24조의4. 등급분류기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의4. 등급분류기관의 지정취소 중 ‘6개월 이내’. -/
abbrev bound24s4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제3항. 게임제작업 등의 등록 중 ‘15일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조제5항. 게임제공업 등의 허가 등 중 ‘15일 이내’. -/
abbrev bound26p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제27조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 영업의 승계 중 ‘1년 이내’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제5항. 영업의 승계 중 ‘15일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제2항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제3항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제4항. 허가취소 등 중 ‘7일 이내’. -/
abbrev bound35p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제1항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제36조제2항. 과징금 부과 중 ‘매년’의 주기. -/
abbrev annual36p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조제3항. 폐쇄 및 수거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item1s2 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제10항. 폐쇄 및 수거 등 중 ‘7일 이내’. -/
abbrev bound38p10 (days : Nat) : Prop :=
  days ≤ 7

/-- 제39조의2제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제44조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item1s2 item1s3 item2 item3s2 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제45조. 벌칙 중 ‘2년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item3s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item5 ∨ item6

/-- 제46조. 벌칙 중 ‘1년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제48조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item1s2 item1s3 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item2s8 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item2s8 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제48조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Games
