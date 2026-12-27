import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 출입국관리법 -/

namespace KoreanLaw.Immigration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국민» : LegalTerm .immigration :=
  ⟨"국민", "제2조제1호", "\"국민\"이란 대한민국의 국민을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .immigration :=
  ⟨"외국인", "제2조제2호", "\"외국인\"이란 대한민국의 국적을 가지지 아니한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«난민» : LegalTerm .immigration :=
  ⟨"난민", "제2조제3호", "\"난민\"이란 「난민법」 제2조제1호에 따른 난민을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«여권» : LegalTerm .immigration :=
  ⟨"여권", "제2조제4호", "\"여권\"이란 대한민국정부ㆍ외국정부 또는 권한 있는 국제기구에서 발급한 여권 또는 난민여행증명서나 그 밖에 여권을 갈음하는 증명서로서 대한민국정부가 유효하다고 인정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«선원신분증명서» : LegalTerm .immigration :=
  ⟨"선원신분증명서", "제2조제5호", "\"선원신분증명서\"란 대한민국정부나 외국정부가 발급한 문서로서 선원임을 증명하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«출입국항» : LegalTerm .immigration :=
  ⟨"출입국항", "제2조제6호", "\"출입국항\"이란 출국하거나 입국할 수 있는 대한민국의 항구ㆍ공항과 그 밖의 장소로서 대통령령으로 정하는 곳을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재외공관의 장» : LegalTerm .immigration :=
  ⟨"재외공관의 장", "제2조제7호", "\"재외공관의 장\"이란 외국에 주재하는 대한민국의 대사(大使), 공사(公使), 총영사(總領事), 영사(領事) 또는 영사업무를 수행하는 기관의 장을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«선박등» : LegalTerm .immigration :=
  ⟨"선박등", "제2조제8호", "\"선박등\"이란 대한민국과 대한민국 밖의 지역 사이에서 사람이나 물건을 수송하는 선박, 항공기, 기차, 자동차, 그 밖의 교통기관을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«승무원» : LegalTerm .immigration :=
  ⟨"승무원", "제2조제9호", "\"승무원\"이란 선박등에서 그 업무를 수행하는 사람을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«운수업자» : LegalTerm .immigration :=
  ⟨"운수업자", "제2조제10호", "\"운수업자\"란 선박등을 이용하여 사업을 운영하는 자와 그를 위하여 통상 그 사업에 속하는 거래를 대리하는 자를 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«지방출입국ㆍ외국인관서» : LegalTerm .immigration :=
  ⟨"지방출입국ㆍ외국인관서", "제2조제10호의2", "\"지방출입국ㆍ외국인관서\"란 출입국 및 외국인의 체류 관리업무를 수행하기 위하여 법령에 따라 각 지역별로 설치된 관서와 외국인보호소를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«보호» : LegalTerm .immigration :=
  ⟨"보호", "제2조제11호", "\"보호\"란 출입국관리공무원이 제46조제1항 각 호에 따른 강제퇴거 대상에 해당된다고 의심할 만한 상당한 이유가 있는 사람을 출국시키기 위하여 외국인보호실, 외국인보호소 또는 그 밖에 법무부장관이 지정하는 장소에 인치(引致)하고 수용하는 집행활동을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«외국인보호실» : LegalTerm .immigration :=
  ⟨"외국인보호실", "제2조제12호", "\"외국인보호실\"이란 이 법에 따라 외국인을 보호할 목적으로 지방출입국ㆍ외국인관서에 설치한 장소를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«외국인보호소» : LegalTerm .immigration :=
  ⟨"외국인보호소", "제2조제13호", "\"외국인보호소\"란 지방출입국ㆍ외국인관서 중 이 법에 따라 외국인을 보호할 목적으로 설치한 시설로서 대통령령으로 정하는 곳을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«출입국사범» : LegalTerm .immigration :=
  ⟨"출입국사범", "제2조제14호", "\"출입국사범\"이란 제93조의2, 제93조의3, 제94조부터 제99조까지, 제99조의2, 제99조의3 및 제100조에 규정된 죄를 범하였다고 인정되는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«생체정보» : LegalTerm .immigration :=
  ⟨"생체정보", "제2조제15호", "\"생체정보\"란 이 법에 따른 업무에서 본인 일치 여부 확인 등에 활용되는 사람의 지문ㆍ얼굴ㆍ홍채 및 손바닥 정맥 등의 개인정보를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«출국대기실» : LegalTerm .immigration :=
  ⟨"출국대기실", "제2조제16호", "\"출국대기실\"이란 지방출입국ㆍ외국인관서의 장이 제76조제1항 각 호의 어느 하나에 해당하는 외국인의 인도적 처우 및 원활한 탑승수속과 보안구역내 안전확보를 위하여 그 외국인이 출국하기 전까지 대기하도록 출입국항에 설치한 시설을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«외국인 기본인적정보» : LegalTerm .immigration :=
  ⟨"외국인 기본인적정보", "제2조제17호", "\"외국인 기본인적정보\"란 법무부장관이 이 법 및 「재외동포의 출입국과 법적 지위에 관한 법률」에 따라 보유 및 관리하고 있는 외국인에 대한 정보로서 다음 각 목의 정보를 말한다.\n가. 외국인의 여권에 기재된 해당 외국인의 성명, 성별, 생년월일, 국적, 사진 및 여권의 번호\n나. 외국인의 선원신분증명서에 기재된 해당 외국인의 성명, 성별, 생년월일, 국적, 사진 및 선원신분증명서의 번호\n다. 제31조제5항에 따른 외국인등록번호\n라. 「재외동포의 출입국과 법적 지위에 관한 법률」 제7조제1항에 따른 국내거소신고번호"⟩

/-- 제19조의5제2항. 설치 선언. -/
def «설치».«정책협의회» : Institution .immigration :=
  ⟨"정책협의회", "제19조의5제2항", .required, "계절근로 프로그램의 기본계획, 계절근로자 취업가능 업종 및 도입규모 등 결정에 관한 법무부장관의 자문에 응하기 위하여 법무부장관 소속으로 계절근로 정책협의회(이하 \"정책협의회\"라 한다)를 둔다."⟩

/-- 제66조의4제1항. 설치 선언. -/
def «설치».«외국인보호위원회» : Institution .immigration :=
  ⟨"외국인보호위원회", "제66조의4제1항", .required, "외국인 보호ㆍ재보호에 대한 이의 심사, 보호기간 연장 승인 등에 관한 업무를 수행하기 위하여 법무부에 외국인보호위원회를 둔다."⟩

/-- 제66조의14제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .immigration :=
  ⟨"분과위원회", "제66조의14제1항", .optional, "외국인보호위원회의 업무를 효율적으로 수행하기 위하여 분과위원회를 둘 수 있다."⟩

/-- 제102조의2제1항. 정의 선언. -/
def «정의».«범칙금 납부대행기관» : LegalTerm .immigration :=
  ⟨"범칙금 납부대행기관", "제102조의2제1항", "범칙금은 대통령령으로 정하는 범칙금 납부대행기관을 통하여 신용카드, 직불카드 등(이하 \"신용카드등\"이라 한다)으로 낼 수 있다. 이 경우 \"범칙금 납부대행기관\"이란 정보통신망을 이용하여 신용카드등에 의한 결제를 수행하는 기관으로서 대통령령으로 정하는 바에 따라 범칙금 납부대행기관으로 지정받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제1항. 입국일 기준 일반 외국인등록 의무의 체류기간 요건과 각 호 예외. 제3항ㆍ제4항은 별도. -/
abbrev registrationRequired (plannedDays : Nat) (diplomaticStaffOrFamily treatyExemptOrFamily
    designated : Prop) : Prop :=
  90 < plannedDays ∧ ¬(diplomaticStaffOrFamily ∨ treatyExemptOrFamily ∨ designated)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 출국의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제4조제1항. 출국의 금지 중 ‘6개월 이내’. -/
abbrev bound4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제2항. 출국의 금지 중 ‘1개월 이내’. -/
abbrev bound4p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제4조제2항제1호. 출국의 금지 중 ‘3개월 이내’. -/
abbrev bound4p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제4조의4제3항. 출국금지결정 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의5제1항. 출국금지결정 등에 대한 이의신청 중 ‘10일 이내’. -/
abbrev bound4s5p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제4조의5제2항. 출국금지결정 등에 대한 이의신청 중 ‘15일 이내’. -/
abbrev bound4s5p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제4조의6제1항. 긴급출국금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조의6제1항. 긴급출국금지 중 ‘3년 이상’. -/
abbrev bound4s6p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제4조의6제3항. 긴급출국금지 중 ‘6시간 이내’. -/
abbrev bound4s6p3 (hours : Nat) : Prop :=
  hours ≤ 6

/-- 제4조의6제4항. 긴급출국금지 중 ‘12시간 이내’. -/
abbrev bound4s6p4 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제7조제2항. 외국인의 입국 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의2. 허위초청 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의3제1항. 사전여행허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 사증 중 ‘2회 이상’. -/
abbrev bound8p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조. 체류자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제1항제1호. 일반체류자격 중 ‘90일 이하’. -/
abbrev bound10s2p1i1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제10조의3제2항. 영주자격 중 각 호의 결합(모두). -/
abbrev allItems10s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제1항. 입국의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제1항. 조건부 입국허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 조건부 입국허가 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제14조제1항. 승무원의 상륙허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 외국인을 고용한 자 등의 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 외국인을 고용한 자 등의 신고의무 중 ‘15일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조의4제2항. 외국인유학생의 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의4제2항. 외국인유학생의 관리 등 중 ‘15일 이내’. -/
abbrev bound19s4p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조의5제7항. 계절근로 프로그램 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s5p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의5제7항. 계절근로 프로그램 등 중 ‘6개월 이내’. -/
abbrev bound19s5p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의5제7항제2호. 계절근로 프로그램 등 중 ‘1년 이상’. -/
abbrev bound19s5p7i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 근무처의 변경ㆍ추가 중 ‘15일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제23조제1항. 체류자격 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 체류자격 변경허가 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의2제1항. 결혼이민자 등에 대한 특칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조. 허위서류 제출 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 여권등의 휴대 및 제시 중 ‘17세 미만’. -/
abbrev bound27p1 (age : Nat) : Prop :=
  age < 17

/-- 제30조제2항. 재입국허가 중 ‘2회 이상’. -/
abbrev bound30p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조제1항. 외국인등록 중 ‘90일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조제1항. 외국인등록증의 발급 등 중 ‘17세 미만’. -/
abbrev bound33p1 (age : Nat) : Prop :=
  age < 17

/-- 제33조제2항. 외국인등록증의 발급 등 중 ‘90일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조의2제1항제1호. 영주증 재발급에 관한 특례 등 중 ‘2년 이내’. -/
abbrev bound33s2p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조의2제1항제2호. 영주증 재발급에 관한 특례 등 중 ‘2년 이내’. -/
abbrev bound33s2p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조의3. 외국인등록증 등의 채무이행 확보수단 제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조. 외국인등록사항의 변경신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 외국인등록사항의 변경신고 중 ‘15일 이내’. -/
abbrev bound35 (days : Nat) : Prop :=
  days ≤ 15

/-- 제36조제1항. 체류지 변경의 신고 중 ‘15일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제36조제5항. 체류지 변경의 신고 중 ‘3일 이내’. -/
abbrev bound36p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제37조제5항. 외국인등록증의 반납 등 중 ‘15일 이내’. -/
abbrev bound37p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조의2제1항. 외국인등록사항의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 생체정보의 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항제1호. 생체정보의 제공 등 중 ‘17세 이상’. -/
abbrev bound38p1i1 (age : Nat) : Prop :=
  age ≥ 17

/-- 제46조제1항. 강제퇴거의 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item10s2 item11 item12 item12s2 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15

/-- 제51조제5항. 보호 중 ‘48시간 이내’. -/
abbrev bound51p5 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제52조제1항. 보호기간 및 보호장소 중 ‘10일 이내’. -/
abbrev bound52p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제54조제1항. 보호의 통지 중 ‘3일 이내’. -/
abbrev bound54p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제56조제1항. 외국인의 일시보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조의3제3항. 피보호자 인권의 존중 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s3p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조의4제1항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제1항. 이의신청 중 ‘7일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제62조제4항. 강제퇴거명령서의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조의3제1항. 보호해제된 사람의 재보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 송환국 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 보호의 일시해제 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제66조제1항. 보호 일시해제의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조의3. 의견진술 기회의 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조의6제2항. 외국인보호위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조의6제2항제3호. 외국인보호위원회의 구성 중 ‘5년 이상’. -/
abbrev bound66s6p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제66조의6제2항제4호. 외국인보호위원회의 구성 중 ‘5년 이상’. -/
abbrev bound66s6p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제66조의6제2항제5호. 외국인보호위원회의 구성 중 ‘10년 이상’. -/
abbrev bound66s6p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제66조의6제4항. 외국인보호위원회의 구성 중 ‘3명 이내’. -/
abbrev bound66s6p4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제66조의8. 위원의 해임 또는 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조의9제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조의12제3항. 심의ㆍ의결 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation66s12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제66조의13제1항. 의결정족수 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes66s13p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제67조제1항. 출국권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제1항. 출국명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제68조제3항. 출국명령 중 ‘2천만원 이하’(원 단위). -/
abbrev amount68p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제69조제7항. 선박등의 검색 및 심사 중 ‘3시간 이내’. -/
abbrev bound69p7 (hours : Nat) : Prop :=
  hours ≤ 3

/-- 제73조의2제1항. 승객예약정보의 열람 및 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항. 송환의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item3 item4 item5 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5

/-- 제76조의3제2항. 관리비용의 부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조의4제1항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제76조의5제4항. 난민여행증명서 중 ‘3개월 이상’. -/
abbrev bound76s5p4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제76조의5제4항. 난민여행증명서 중 ‘1년 미만’. -/
abbrev bound76s5p4n2 (years : Nat) : Prop :=
  years < 1

/-- 제76조의6제1항. 난민인정증명서 등의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조의6제2항. 난민인정증명서 등의 반납 중 ‘14일 이내’. -/
abbrev bound76s6p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제79조. 허가신청 등의 의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제79조. 허가신청 등의 의무자 중 ‘17세 미만’. -/
abbrev bound79 (age : Nat) : Prop :=
  age < 17

/-- 제79조의3제1항. 대행기관에 대한 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제79조의3제1항. 대행기관에 대한 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound79s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제81조제1항. 출입국관리공무원 등의 외국인 동향조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제81조의3제1항. 외국인의 정보제공 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의3제2항. 외국인의 정보제공 의무 중 ‘12시간 이내’. -/
abbrev bound81s3p2 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제82조. 증표의 휴대 및 제시 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제84조제2항. 통보의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제88조의3제2항. 외국인체류확인서 열람ㆍ교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem88s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제1항. 각종 허가 등의 취소ㆍ변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제89조의2제1항. 영주자격의 취소 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제89조의2제1항제2호. 영주자격의 취소 특례 중 ‘2년 이상’. -/
abbrev bound89s2p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제89조의2제1항제3호. 영주자격의 취소 특례 중 ‘5년 이내’. -/
abbrev bound89s2p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제89조의2제1항제3호. 영주자격의 취소 특례 중 ‘3년 이상’. -/
abbrev bound89s2p1i3n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제90조제4항. 신원보증 중 ‘300만원 이하’(원 단위). -/
abbrev amount90p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제91조의2제1항. 사증발급 및 체류허가 신청문서의 전자화 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제93조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제93조의2제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound93s2p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제93조의2제1항제2호. 벌칙 중 ‘2명 이상’. -/
abbrev bound93s2p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제93조의2제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제93조의2제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound93s2p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제93조의2제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount93s2p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제93조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제93조의3. 벌칙 중 ‘5년 이하’. -/
abbrev bound93s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제93조의3. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount93s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제94조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 item13 item14 item15 item16 item17 item17s2 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item17s2 ∨ item18 ∨ item19 ∨ item20

/-- 제94조. 벌칙 중 ‘3년 이하’. -/
abbrev bound94 (years : Nat) : Prop :=
  years ≤ 3

/-- 제94조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount94 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제95조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제95조. 벌칙 중 ‘1년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 1

/-- 제95조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제97조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제97조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount97 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제98조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount98 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제99조의3. 양벌규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s3 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제99조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare99s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제100조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제100조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제100조제1항제5호. 과태료 중 ‘1년 이내’. -/
abbrev bound100p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제100조제1항제5호. 과태료 중 ‘3회 이상’. -/
abbrev bound100p1i5n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제100조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount100p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제100조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p3 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제100조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount100p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제105조제1항. 통고처분의 불이행과 고발 중 ‘15일 이내’. -/
abbrev bound105p1 (days : Nat) : Prop :=
  days ≤ 15

end KoreanLaw.Immigration
