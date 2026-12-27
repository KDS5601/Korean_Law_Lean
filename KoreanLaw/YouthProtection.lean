import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청소년 보호법 -/

namespace KoreanLaw.YouthProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .youthProtection :=
  ⟨"청소년", "제2조제1호", "\"청소년\"이란 19세 미만인 사람을 말한다. 다만, 19세가 되는 해의 1월 1일을 맞이한 사람은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«매체물» : LegalTerm .youthProtection :=
  ⟨"매체물", "제2조제2호", "\"매체물\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「영화 및 비디오물의 진흥에 관한 법률」에 따른 영화 및 비디오물\n나. 「게임산업진흥에 관한 법률」에 따른 게임물\n다. 「음악산업진흥에 관한 법률」에 따른 음반, 음악파일, 음악영상물 및 음악영상파일\n라. 「공연법」에 따른 공연(국악공연은 제외한다)\n마. 「전기통신사업법」에 따른 전기통신을 통한 부호ㆍ문언ㆍ음향 또는 영상정보\n바. 「방송법」에 따른 방송프로그램(보도 방송프로그램은 제외한다)\n사. 「신문 등의 진흥에 관한 법률」에 따른 일반일간신문(주로 정치ㆍ경제ㆍ사회에 관한 보도ㆍ논평 및 여론을 전파하는 신문은 제외한다), 특수일간신문(경제ㆍ산업ㆍ과학ㆍ종교 분야는 제외한다), 일반주간신문(정치ㆍ경제 분야는 제외한다), 특수주간신문(경제ㆍ산업ㆍ과학ㆍ시사ㆍ종교 분야는 제외한다), 인터넷신문(주로 보도ㆍ논평 및 여론을 전파하는 기사는 제외한다) 및 인터넷뉴스서비스\n아. 「잡지 등 정기간행물의 진흥에 관한 법률」에 따른 잡지(정치ㆍ경제ㆍ사회ㆍ시사ㆍ산업ㆍ과학ㆍ종교 분야는 제외한다), 정보간행물, 전자간행물 및 그 밖의 간행물\n자. 「출판문화산업 진흥법」에 따른 간행물, 전자출판물 및 외국간행물(사목 및 아목에 해당하는 매체물은 제외한다)\n차. 「옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률」에 따른 옥외광고물과 가목부터 자목까지의 매체물에 수록ㆍ게재ㆍ전시되거나 그 밖의 방법으로 포함된 상업적 광고선전물\n카. 그 밖에 청소년의 정신적ㆍ신체적 건강을 해칠 우려가 있어 대통령령으로 정하는 매체물"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«청소년유해매체물» : LegalTerm .youthProtection :=
  ⟨"청소년유해매체물", "제2조제3호", "\"청소년유해매체물\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 제7조제1항 본문 및 제11조에 따라 청소년보호위원회가 청소년에게 유해한 것으로 결정하거나 확인하여 성평등가족부장관이 고시한 매체물\n나. 제7조제1항 단서 및 제11조에 따라 각 심의기관이 청소년에게 유해한 것으로 심의하거나 확인하여 성평등가족부장관이 고시한 매체물"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«청소년유해약물등» : LegalTerm .youthProtection :=
  ⟨"청소년유해약물등", "제2조제4호", "\"청소년유해약물등\"이란 청소년에게 유해한 것으로 인정되는 다음 가목의 약물(이하 \"청소년유해약물\"이라 한다)과 청소년에게 유해한 것으로 인정되는 다음 나목의 물건(이하 \"청소년유해물건\"이라 한다)을 말한다.\n가. 청소년유해약물\n1) 「주세법」에 따른 주류\n2) 「담배사업법」에 따른 담배\n3) 「마약류 관리에 관한 법률」에 따른 마약류\n4) 「화학물질관리법」에 따른 환각물질\n5) 그 밖에 중추신경에 작용하여 습관성, 중독성, 내성 등을 유발하여 인체에 유해하게 작용할 수 있는 약물 등 청소년의 사용을 제한하지 아니하면 청소년의 심신을 심각하게 손상시킬 우려가 있는 약물로서 대통령령으로 정하는 기준에 따라 관계 기관의 의견을 들어 제36조에 따른 청소년보호위원회(이하 \"청소년보호위원회\"라 한다)가 결정하고 성평등가족부장관이 고시한 것\n나. 청소년유해물건\n1) 청소년에게 음란한 행위를 조장하는 성기구 등 청소년의 사용을 제한하지 아니하면 청소년의 심신을 심각하게 손상시킬 우려가 있는 성 관련 물건으로서 대통령령으로 정하는 기준에 따라 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것\n2) 청소년에게 음란성ㆍ포악성ㆍ잔인성ㆍ사행성 등을 조장하는 완구류 등 청소년의 사용을 제한하지 아니하면 청소년의 심신을 심각하게 손상시킬 우려가 있는 물건으로서 대통령령으로 정하는 기준에 따라 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것\n3) 청소년유해약물과 유사한 형태의 제품으로 청소년의 사용을 제한하지 아니하면 청소년의 청소년유해약물 이용습관을 심각하게 조장할 우려가 있는 물건으로서 대통령령으로 정하는 기준에 따라 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«청소년유해업소» : LegalTerm .youthProtection :=
  ⟨"청소년유해업소", "제2조제5호", "\"청소년유해업소\"란 청소년의 출입과 고용이 청소년에게 유해한 것으로 인정되는 다음 가목의 업소(이하 \"청소년 출입ㆍ고용금지업소\"라 한다)와 청소년의 출입은 가능하나 고용이 청소년에게 유해한 것으로 인정되는 다음 나목의 업소(이하 \"청소년고용금지업소\"라 한다)를 말한다. 이 경우 업소의 구분은 그 업소가 영업을 할 때 다른 법령에 따라 요구되는 허가ㆍ인가ㆍ등록ㆍ신고 등의 여부와 관계없이 실제로 이루어지고 있는 영업행위를 기준으로 한다.\n가. 청소년 출입ㆍ고용금지업소\n1) 「게임산업진흥에 관한 법률」에 따른 일반게임제공업 및 복합유통게임제공업 중 대통령령으로 정하는 것\n2) 「사행행위 등 규제 및 처벌 특례법」에 따른 사행행위영업\n3) 「식품위생법」에 따른 식품접객업 중 대통령령으로 정하는 것\n4) 「영화 및 비디오물의 진흥에 관한 법률」 제2조제16호에 따른 비디오물감상실업ㆍ제한관람가비디오물소극장업 및 복합영상물제공업\n5) 삭제\n6) 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 무도학원업 및 무도장업\n7) 전기통신설비를 갖추고 불특정한 사람들 사이의 음성대화 또는 화상대화를 매개하는 것을 주된 목적으로 하는 영업. 다만, 「전기통신사업법」 등 다른 법률에 따라 통신을 매개하는 영업은 제외한다.\n8) 불특정한 사람 사이의 신체적인 접촉 또는 은밀한 부분의 노출 등 성적 행위가 이루어지거나 이와 유사한 행위가 이루어질 우려가 있는 서비스를 제공하는 영업으로서 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것\n9) 청소년유해매체물 및 청소년유해약물등을 제작ㆍ생산ㆍ유통하는 영업 등 청소년의 출입과 고용이 청소년에게 유해하다고 인정되는 영업으로서 대통령령으로 정하는 기준에 따라 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것\n10) 「한국마사회법」 제6조제2항에 따른 장외발매소\n11) 「경륜ㆍ경정법」 제9조제2항에 따른 장외매장\n나. 청소년고용금지업소\n1) 삭제\n2) 「공중위생관리법」에 따른 숙박업, 목욕장업, 이용업 중 대통령령으로 정하는 것\n3) 「식품위생법」에 따른 식품접객업 중 대통령령으로 정하는 것\n4) 「영화 및 비디오물의 진흥에 관한 법률」에 따른 비디오물소극장업\n5) 「화학물질관리법」에 따른 유해화학물질 영업. 다만, 유해화학물질 사용과 직접 관련이 없는 영업으로서 대통령령으로 정하는 영업은 제외한다.\n6) 회비 등을 받거나 유료로 만화를 빌려 주는 만화대여업\n7) 청소년유해매체물 및 청소년유해약물등을 제작ㆍ생산ㆍ유통하는 영업 등 청소년의 고용이 청소년에게 유해하다고 인정되는 영업으로서 대통령령으로 정하는 기준에 따라 청소년보호위원회가 결정하고 성평등가족부장관이 고시한 것\n8) 「음악산업진흥에 관한 법률」에 따른 노래연습장업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«유통» : LegalTerm .youthProtection :=
  ⟨"유통", "제2조제6호", "\"유통\"이란 매체물 또는 약물 등을 판매ㆍ대여ㆍ배포ㆍ방송ㆍ공연ㆍ상영ㆍ전시ㆍ진열ㆍ광고하거나 시청 또는 이용하도록 제공하는 행위와 이러한 목적으로 매체물 또는 약물 등을 인쇄ㆍ복제 또는 수입하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«청소년폭력ㆍ학대» : LegalTerm .youthProtection :=
  ⟨"청소년폭력ㆍ학대", "제2조제7호", "\"청소년폭력ㆍ학대\"란 폭력이나 학대를 통하여 청소년에게 신체적ㆍ정신적 피해를 발생하게 하는 행위를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«청소년유해환경» : LegalTerm .youthProtection :=
  ⟨"청소년유해환경", "제2조제8호", "\"청소년유해환경\"이란 청소년유해매체물, 청소년유해약물등, 청소년유해업소 및 청소년폭력ㆍ학대를 말한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«청소년 보호ㆍ재활센터» : Institution .youthProtection :=
  ⟨"청소년 보호ㆍ재활센터", "제35조제1항", .optional, "성평등가족부장관은 청소년유해환경으로부터 청소년을 보호하고 피해 청소년의 치료와 재활을 지원하기 위하여 청소년 보호ㆍ재활센터(이하 \"청소년 보호ㆍ재활센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제36조. 설치 선언. -/
def «설치».«청소년보호위원회» : Institution .youthProtection :=
  ⟨"청소년보호위원회", "제36조", .required, "다음 각 호의 사항에 관하여 심의ㆍ결정하기 위하여 성평등가족부장관 소속으로 청소년보호위원회(이하 이 장에서 \"위원회\"라 한다)를 둔다.\n1. 청소년유해매체물, 청소년유해약물등, 청소년유해업소 등의 심의ㆍ결정 등에 관한 사항\n2. 제54조제1항에 따른 과징금 부과에 관한 사항\n3. 성평등가족부장관이 청소년보호를 위하여 필요하다고 인정하여 심의를 요청한 사항\n4. 그 밖에 다른 법률에서 위원회가 심의ㆍ결정하도록 정한 사항"⟩

/-- 제41조의2제1항. 설치 선언. -/
def «설치».«유해매체물 심의 분과위원회» : Institution .youthProtection :=
  ⟨"유해매체물 심의 분과위원회", "제41조의2제1항", .optional, "성평등가족부장관은 청소년보호위원회의 청소년유해매체물 심의ㆍ결정을 지원하기 위하여 유해매체물 심의 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호. 19세가 되는 해의 1월 1일부터 제외한다. -/
abbrev youth (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  age < 19 ∧ ¬ reachedYearOfNineteenthBirthday

/-- 제6조. 다른 법률과의 관계. -/
abbrev priority (criminalPunishmentForHarmfulEnvironment thisActFirst : Prop) : Prop :=
  criminalPunishmentForHarmfulEnvironment → thisActFirst

/-- 제7조제3항. 청소년유해매체물의 심의ㆍ결정 중 각 호의 결합(어느 하나). -/
abbrev items7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제5항. 청소년유해매체물의 심의ㆍ결정 중 각 호의 결합(어느 하나). -/
abbrev items7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 청소년유해매체물의 심의 기준 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제3항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p3_1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제3항. 청소년유해매체물의 재심의 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p3_2 (days : Nat) : Prop := days ≤ 30

/-- 제14조제1항. 포장 의무. -/
abbrev packaging (harmfulMedium canPackage packaged equivalentMeasuresPrepared implemented : Prop) : Prop :=
  harmfulMedium → ((canPackage → packaged) ∧ (¬ canPackage → equivalentMeasuresPrepared ∧ implemented))

/-- 제17조제2항. 구분ㆍ격리 등 중 각 호의 결합(어느 하나). -/
abbrev items17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 광고선전 제한 중 각 호의 결합(어느 하나). -/
abbrev items19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 정보통신망을 통한 청소년유해매체물 제공자 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev items23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 인터넷게임 이용자의 친권자등의 동의 중 수치 기준 ‘16세 미만’. -/
abbrev bound24p1 (age : Nat) : Prop := age < 16

/-- 제25조제1항. 인터넷게임 제공자의 고지 의무 중 수치 기준 ‘16세 미만’. -/
abbrev bound25p1 (age : Nat) : Prop := age < 16

/-- 제28조제5항. 청소년유해약물등의 판매ㆍ대여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev items28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제7항. 청소년유해약물등의 판매ㆍ대여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev items28p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 청소년유해행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev items30 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제33조제1항. 청소년보호종합대책의 수립 등 중 수치 기준 ‘3년마다’. -/
abbrev bound33p1 (years : Nat) : Prop := years = 3

/-- 제34조의2제2항. 환각물질 중독치료 등 중 수치 기준 ‘1개월 이내’. -/
abbrev bound34s2p2 (months : Nat) : Prop := months ≤ 1

/-- 제34조의2제3항. 환각물질 중독치료 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound34s2p3 (months : Nat) : Prop := months ≤ 6

/-- 제37조제1항. 위원회의 구성 중 수치 기준 ‘11명 이내’. -/
abbrev bound37p1 (people : Nat) : Prop := people ≤ 11

/-- 제37조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev items37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘30일 이내’. -/
abbrev bound39p2_1 (days : Nat) : Prop := days ≤ 30

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘3개월 미만’. -/
abbrev bound39p2_2 (months : Nat) : Prop := months < 3

/-- 제39조제2항. 위원의 임기 중 수치 기준 ‘8명 이상’. -/
abbrev bound39p2_3 (people : Nat) : Prop := 8 ≤ people

/-- 제40조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 수거ㆍ파기 중 각 호의 결합(어느 하나). -/
abbrev items44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev items45p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제49조제1항. 신고 중 각 호의 결합(어느 하나). -/
abbrev items49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과징금 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound54p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제54조제2항. 과징금 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound54p2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제55조. 벌칙 중 수치 기준 ‘1년 이상’. -/
abbrev bound55_1 (years : Nat) : Prop := 1 ≤ years

/-- 제55조. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound55_2 (years : Nat) : Prop := years ≤ 10

/-- 제56조. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound56 (years : Nat) : Prop := years ≤ 10

/-- 제57조. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound57 (years : Nat) : Prop := years ≤ 5

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items58 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound58_1 (years : Nat) : Prop := years ≤ 3

/-- 제58조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound58_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제59조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound59_1 (years : Nat) : Prop := years ≤ 2

/-- 제59조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound59_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제60조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound60 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제61조제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound61p1_1 (years : Nat) : Prop := years ≤ 2

/-- 제61조제1항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound61p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제61조제2항. 벌칙 중 수치 기준 ‘300만원 이하’. -/
abbrev bound61p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제62조. 양벌규정 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound62 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제64조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound64p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items64p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제2항. 과태료 중 수치 기준 ‘100만원 이하’. -/
abbrev bound64p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 100

end KoreanLaw.YouthProtection
