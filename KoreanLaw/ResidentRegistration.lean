import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주민등록법 -/

namespace KoreanLaw.ResidentRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조의5제1항. 설치 선언. -/
def «설치».«주민등록번호변경위원회» : Institution .residentRegistration :=
  ⟨"주민등록번호변경위원회", "제7조의5제1항", .required, "주민등록번호의 변경에 관한 사항을 심사ㆍ의결하기 위하여 행정안전부에 주민등록번호변경위원회(이하 \"변경위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 주민등록 대상의 공통 요건. -/
abbrev registration (listedPerson addressOrResidence foreigner : Prop) (intendedDays : Nat) : Prop :=
  listedPerson ∧ addressOrResidence ∧ 30 ≤ intendedDays ∧ ¬ foreigner

/-- 제7조의2제1항. 주민등록번호의 개인별 고유성. -/
abbrev uniqueNumbers {Person : Type} (number : Person → Nat) : Prop :=
  ∀ a b, number a = number b → a = b

/-- 제7조의3제1항. 주민등록번호의 정정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7a3p1
    (item1 : Prop) -- 제14조제2항 및 제3항에 따른 등록 사항의 정정으로 인하여 주민등록번호를 정정하여야 하는 경우
    (item2 : Prop) -- 주민으로부터 주민등록번호의 오류를 이유로 정정신청을 받은 경우
    (item3 : Prop) -- 주민등록번호에 오류가 있음을 발견한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의4제1항. 주민등록번호의 변경 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7a4p1
    (item1 : Prop) -- 유출된 주민등록번호로 인하여 생명ㆍ신체에 위해(危害)를 입거나 입을 우려가 있다고 인정되는 사람
    (item2 : Prop) -- 유출된 주민등록번호로 인하여 재산에 피해를 입거나 입을 우려가 있다고 인정되는 사람
    (item3 : Prop) -- 다음 각 목의 어느 하나에 해당하는 사람으로서 유출된 주민등록번호로 인하여 피해를 입거나 입을 우려가 있다고 인정되는 사람
    (item4 : Prop) -- 그 밖에 제1호부터 제3호까지의 규정에 준하는 사람으로서 대통령령으로 정하는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의4제4항. 주민등록번호의 변경의 수치 요건 ‘30일 이내’. -/
abbrev bound7a4p4 (days : Nat) : Prop := days ≤ 30

/-- 제7조의5제3항. 주민등록번호변경위원회의 수치 요건 ‘90일 이내’. -/
abbrev bound7a5p3 (days : Nat) : Prop := days ≤ 90

/-- 제7조의5제4항. 주민등록번호변경위원회의 수치 요건 ‘45일 이내’. -/
abbrev bound7a5p4 (days : Nat) : Prop := days ≤ 45

/-- 제7조의5제5항. 주민등록번호변경위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7a5p5
    (item1 : Prop) -- 범죄경력을 은폐하거나 법령상의 의무를 회피할 목적이 있는 경우
    (item2 : Prop) -- 수사나 재판을 방해할 목적이 있는 경우
    (item3 : Prop) -- 선량한 풍속 기타 사회질서에 위반되는 경우
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의5제6항. 주민등록번호변경위원회의 수치 요건 ‘11명 이내’. -/
abbrev bound7a5p6 (persons : Nat) : Prop := persons ≤ 11

/-- 제7조의5제7항. 주민등록번호변경위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7a5p7
    (item1 : Prop) -- 행정안전부 및 관계 행정기관 소속 공무원
    (item2 : Prop) -- 판사, 검사, 변호사 또는 의사의 직에 5년 이상 재직한 사람
    (item3 : Prop) -- 금융 관련 업무에 5년 이상 종사한 사람
    (item4 : Prop) -- 개인정보 보호 업무 또는 주민등록 업무에 관하여 전문적 학식과 경험이 풍부한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의5제9항. 주민등록번호변경위원회의 임기 연수. -/
def termYears7a5p9 : Nat := 2

/-- 제8조. 등록·정정·말소의 신고 원칙. -/
abbrev byReport (exception reported : Prop) : Prop := ¬ exception → reported

/-- 제10조의2제1항. 재외국민의 신고의 수치 요건 ‘30일 이상’. -/
abbrev bound10a2p1 (days : Nat) : Prop := days ≥ 30

/-- 제10조의3제1항. 해외체류에 관한 신고의 수치 요건 ‘90일 이상’. -/
abbrev bound10a3p1 (days : Nat) : Prop := days ≥ 90

/-- 제11조제1항. 신고의무자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem11p1
    (item1 : Prop) -- 세대를 관리하는 자
    (item2 : Prop) -- 본인
    (item3 : Prop) -- 세대주의 위임을 받은 자로서 다음 각 목의 어느 하나에 해당하는 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 신고의무자의 수치 요건 ‘14일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop := days ≤ 14

/-- 제11조제2항. 신고의무자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem11p2
    (item1 : Prop) -- 재외국민이 거주하는 세대의 세대주
    (item2 : Prop) -- 재외국민 본인의 위임을 받은 사람으로서 다음 각 목의 어느 하나에 해당하는 사람
    : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 합숙하는 곳에서의 신고의무자의 수치 요건 ‘14일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 14

/-- 제13조제1항. 신고사항의 변동에 따른 정정신고. -/
abbrev correction (changed reported : Prop) (days : Nat) : Prop :=
  changed → reported ∧ days ≤ 14

/-- 제16조제1항. 신거주지 전입신고. -/
abbrev moveIn (wholeHousehold partOfHousehold reportedToNewLocality : Prop) (days : Nat) : Prop :=
  (wholeHousehold ∨ partOfHousehold) → reportedToNewLocality ∧ days ≤ 14

/-- 제19조제2항. 국외이주신고 등의 수치 요건 ‘30일 이상’. -/
abbrev bound19p2 (days : Nat) : Prop := days ≥ 30

/-- 제20조제1항. 사실조사와 직권조치 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20p1
    (item1 : Prop) -- 제10조 및 제10조의2에 규정된 사항을 이 법에 규정된 기간 내에 신고하지 아니한 때
    (item2 : Prop) -- 제10조 및 제10조의2에 규정된 사항을 부실하게 신고한 때
    (item3 : Prop) -- 제10조 및 제10조의2에 규정된 사항의 신고된 내용이 사실과 다르다고 인정할 만한 상당한 이유가 있는 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제6항. 사실조사와 직권조치의 수치 요건 ‘2회 이상’. -/
abbrev bound20p6 (times : Nat) : Prop := times ≥ 2

/-- 제20조제7항. 사실조사와 직권조치의 수치 요건 ‘14일 이내’. -/
abbrev bound20p7 (days : Nat) : Prop := days ≤ 14

/-- 제20조의2제2항. 거주불명자에 대한 사실조사와 직권조치 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20a2p2
    (item1 : Prop) -- 거주자 또는 재외국민으로의 등록
    (item2 : Prop) -- 등록사항의 말소(사망 사실을 확인한 경우 또는 그 밖에 거주불명자의 주민등록을 유지할 필요가 없다고 인정되는 경우로서 대통령령으로 정하는 경우로 한정한다)
    (item3 : Prop) -- 거주불명 등록의 유지
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의2제3항. 거주불명자에 대한 사실조사와 직권조치의 수치 요건 ‘14일 이내’. -/
abbrev bound20a2p3 (days : Nat) : Prop := days ≤ 14

/-- 제21조제1항. 이의신청 등의 수치 요건 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop := days ≤ 30

/-- 제21조제2항. 이의신청 등의 수치 요건 ‘10일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop := days ≤ 10

/-- 제22조제1항. 주민등록표의 재작성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem22p1
    (item1 : Prop) -- 재해ㆍ재난 등으로 주민등록표가 멸실되거나 손상되어 복구가 불가능한 때
    (item2 : Prop) -- 세대주가 변경된 때
    : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 주민등록증 발급 대상. -/
abbrev identityCard (registeredLocally : Prop) (age : Nat) : Prop :=
  registeredLocally ∧ 17 ≤ age

/-- 제24조제5항. 주민등록증의 발급 등의 수치 요건 ‘17세 이상’. -/
abbrev bound24p5n1 (age : Nat) : Prop := age ≥ 17

/-- 제24조제5항. 주민등록증의 발급 등의 수치 요건 ‘30일 이상’. -/
abbrev bound24p5n2 (days : Nat) : Prop := days ≥ 30

/-- 제24조의2제2항. 모바일 주민등록증 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24a2p2
    (item1 : Prop) -- 제7조의3에 따라 주민등록번호가 정정되어 주민등록증을 재발급받은 경우
    (item2 : Prop) -- 제24조제2항에 따른 주민등록증의 기재사항 중 주소 외의 사항이 변경되어 주민등록증을 재발급받은 경우
    (item3 : Prop) -- 제27조제1항제2호에 따라 주민등록증을 재발급받은 경우
    (item4 : Prop) -- 모바일 주민등록증이 설치된 이동통신단말장치의 분실이나 훼손으로 모바일 주민등록증의 사용이 불가능한 경우
    (item5 : Prop) -- 그 밖에 모바일 주민등록증의 재발급이 필요하다고 인정되는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 주민등록증 등의 확인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem25p1
    (item1 : Prop) -- 민원서류나 그 밖의 서류를 접수할 때
    (item2 : Prop) -- 특정인에게 자격을 인정하는 증서를 발급할 때
    (item3 : Prop) -- 그 밖에 신분을 확인하기 위하여 필요할 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 주민등록증 등의 확인의 수치 요건 ‘17세 이상’. -/
abbrev bound25p1 (age : Nat) : Prop := age ≥ 17

/-- 제26조제1항. 주민등록증등의 제시요구의 수치 요건 ‘17세 이상’. -/
abbrev bound26p1 (age : Nat) : Prop := age ≥ 17

/-- 제27조제1항. 주민등록증의 재발급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27p1
    (item1 : Prop) -- 주민등록증의 분실이나 훼손
    (item2 : Prop) -- 성명, 생년월일 또는 성별의 변경
    (item3 : Prop) -- 그 밖에 대통령령으로 정하는 사유
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 주민등록증의 재발급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27p2
    (item1 : Prop) -- 주민등록증이 훼손되거나 그 밖의 사유로 그 내용을 알아보기 어려운 경우
    (item2 : Prop) -- 주민등록증의 주요 기재내용이 변경된 경우
    : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 주민등록증의 재발급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27p3
    (item1 : Prop) -- 주민등록증 발급상의 잘못으로 인하여 재발급하는 경우
    (item2 : Prop) -- 그 밖에 행정안전부령으로 정하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 열람 또는 등ㆍ초본의 교부 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem29p2
    (item1 : Prop) -- 국가나 지방자치단체가 공무상 필요로 하는 경우
    (item2 : Prop) -- 관계 법령에 따른 소송ㆍ비송사건ㆍ경매목적 수행상 필요한 경우
    (item3 : Prop) -- 다른 법령에 주민등록자료를 요청할 수 있는 근거가 있는 경우
    (item4 : Prop) -- 다른 법령에서 본인이나 세대원이 아닌 자에게 등ㆍ초본의 제출을 의무화하고 있는 경우
    (item5 : Prop) -- 다음 각 목의 어느 하나에 해당하는 자가 신청하는 경우
    (item6 : Prop) -- 채권ㆍ채무관계 등 대통령령으로 정하는 정당한 이해관계가 있는 사람이 신청하는 경우(주민등록표 초본에 한정한다)
    (item7 : Prop) -- 그 밖에 공익상 필요하여 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조제9항. 열람 또는 등ㆍ초본의 교부 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem29p9
    (item1 : Prop) -- 제6항에 따라 주민등록표의 열람 또는 등ㆍ초본의 교부 제한을 신청한 사람이 제한대상자에 대하여 제7항 및 제8항에 따른 제한조치를 하지 말 것을 시장ㆍ군수 또는 구청장에게 신청하는 경우
    (item2 : Prop) -- 그 밖에 대통령령으로 정하는 불가피한 사유가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제35조. 주민등록사항의 진위확인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem35
    (item1 : Prop) -- 「공직선거법」에 따라 인터넷 언론사ㆍ정당 또는 후보자가 해당 인터넷 사이트의 게시판ㆍ대화방 등에 선거에 관한 의견게시를 하려는 자의 성명 및 주민등록번호의 진위 확인을 위하여 필요한 경우
    (item2 : Prop) -- 주민등록정보시스템에 따라 주민등록증등의 진위 확인이 필요한 경우
    (item3 : Prop) -- 제25조제2항에 따른 주민등록확인서비스를 통하여 제공된 주민등록사항의 진위 확인이 필요한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37p1
    (item1 : Prop) -- 제7조의2에 따른 주민등록번호 부여방법으로 거짓의 주민등록번호를 만들어 자기 또는 다른 사람의 재물이나 재산상의 이익을 위하여 사용한 자
    (item2 : Prop) -- 주민등록증등을 채무이행의 확보 등의 수단으로 제공한 자 또는 그 제공을 받은 자
    (item3 : Prop) -- 제10조제2항 또는 제10조의2제2항을 위반하여 이중으로 신고한 사람
    (item3a2 : Prop) -- 주민등록 또는 주민등록증등에 관하여 거짓의 사실을 신고 또는 신청한 사람
    (item4 : Prop) -- 거짓의 주민등록번호를 만드는 프로그램을 다른 사람에게 전달하거나 유포한 자
    (item4a2 : Prop) -- 제25조제2항에 따른 주민등록확인서비스를 통하여 정보통신기기에 제공된 주민등록사항을 조작하여 사용하거나 부정하게 사용한 자
    (item5 : Prop) -- 제29조제2항 또는 제3항을 위반하여 거짓이나 그 밖의 부정한 방법으로 다른 사람의 주민등록표를 열람하거나 그 등본 또는 초본을 교부받은 자
    (item6 : Prop) -- 제30조제5항을 위반한 자
    (item7 : Prop) -- 제31조제2항 또는 제3항을 위반한 자
    (item7a2 : Prop) -- 제36조의3을 위반하여 직무상 알게 된 비밀을 누설하거나 목적 외에 이용한 사람
    (item8 : Prop) -- 다른 사람의 주민등록증등을 부정하게 사용한 자
    (item8a2 : Prop) -- 다른 사람의 주민등록증등의 이미지 파일 또는 복사본을 부정하게 사용한 자
    (item9 : Prop) -- 법률에 따르지 아니하고 영리의 목적으로 다른 사람의 주민등록번호에 관한 정보를 알려주는 자
    (item10 : Prop) -- 다른 사람의 주민등록번호를 부정하게 사용한 자. 다만, 직계혈족ㆍ배우자ㆍ동거친족 또는 그 배우자 간에는 피해자가 명시한 의사에 반하여 공소를 제기할 수 없다.
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3a2 ∨ item4 ∨ item4a2 ∨ item5 ∨ item6 ∨ item7 ∨ item7a2 ∨
    item8 ∨ item8a2 ∨ item9 ∨ item10

/-- 제37조제1항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop := years ≤ 3

/-- 제37조제2항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop := years ≤ 1

end KoreanLaw.ResidentRegistration
