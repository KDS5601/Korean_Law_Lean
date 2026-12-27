import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료기기법 -/

namespace KoreanLaw.MedicalDevices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«의료기기» : LegalTerm .medicalDevices :=
  ⟨"의료기기", "제2조제1항", "이 법에서 “의료기기”란 사람이나 동물에게 단독 또는 조합하여 사용되는 기구ㆍ기계ㆍ장치ㆍ재료ㆍ소프트웨어 또는 이와 유사한 제품으로서 다음 각 호의 어느 하나에 해당하는 제품을 말한다. 다만, 「약사법」에 따른 의약품과 의약외품 및 「장애인복지법」 제65조에 따른 장애인보조기구 중 의지(義肢)ㆍ보조기(補助器)는 제외한다.\n1. 질병을 진단ㆍ치료ㆍ경감ㆍ처치 또는 예방할 목적으로 사용되는 제품\n2. 상해(傷害) 또는 장애를 진단ㆍ치료ㆍ경감 또는 보정할 목적으로 사용되는 제품\n3. 구조 또는 기능을 검사ㆍ대체 또는 변형할 목적으로 사용되는 제품\n4. 임신을 조절할 목적으로 사용되는 제품"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«기술문서» : LegalTerm .medicalDevices :=
  ⟨"기술문서", "제2조제2항", "이 법에서 “기술문서”란 의료기기의 성능과 안전성 등 품질에 관한 자료로서 해당 품목의 원자재, 구조, 사용목적, 사용방법, 작용원리, 사용 시 주의사항, 시험규격 등이 포함된 문서를 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«의료기기취급자» : LegalTerm .medicalDevices :=
  ⟨"의료기기취급자", "제2조제3항", "이 법에서 “의료기기취급자”란 의료기기를 업무상 취급하는 다음 각 호의 어느 하나에 해당하는 자로서 이 법에 따라 허가를 받거나 신고를 한 자, 「의료법」에 따른 의료기관 개설자 및 「수의사법」에 따른 동물병원 개설자를 말한다.\n1. 의료기기 제조업자\n2. 의료기기 수입업자\n3. 의료기기 수리업자\n4. 의료기기 판매업자\n5. 의료기기 임대업자"⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«의료기기 표준코드» : LegalTerm .medicalDevices :=
  ⟨"의료기기 표준코드", "제2조제4항", "이 법에서 “의료기기 표준코드”란 의료기기를 식별하고 체계적ㆍ효율적으로 관리하기 위하여 용기나 외장 등에 표준화된 체계에 따라 표기되는 숫자, 바코드[전자태그(RFID tag)를 포함한다] 등을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«의료기기위원회» : Institution .medicalDevices :=
  ⟨"의료기기위원회", "제5조제1항", .required, "보건복지부장관 또는 식품의약품안전처장의 자문에 응하여 다음 각 호의 사항을 조사ㆍ심의하기 위하여 식품의약품안전처에 의료기기위원회(이하 “위원회”라 한다)를 둔다.\n1. 의료기기의 기준규격에 관한 사항\n2. 의료기기의 시판 후 조사ㆍ재평가에 관한 사항\n3. 추적관리대상 의료기기에 관한 사항\n4. 의료기기의 등급 분류 및 지정에 관한 사항\n5. 의료기기 인증 및 신고 위탁 범위 등에 관한 사항\n6. 그 밖에 의료기기에 관한 중요 사항"⟩

/-- 제5조제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .medicalDevices :=
  ⟨"분과위원회", "제5조제6항", .optional, "위원회는 위원회의 원활한 운영을 위하여 필요한 경우 20명 이내의 위원으로 구성된 분과위원회를 둘 수 있다."⟩

/-- 제25조의3제1항. 설치 선언. -/
def «설치».«의료기기광고심의위원회» : Institution .medicalDevices :=
  ⟨"의료기기광고심의위원회", "제25조의3제1항", .required, "자율심의기구는 의료기기 광고를 심의하기 위하여 의료기기광고심의위원회(이하 “심의위원회”라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제5항. 의료기기위원회 위원 임기. 공무원은 해당 직의 재직기간. -/
abbrev memberTerm (official : Bool) (office months : Nat) : Prop :=
  months = (if official then office else 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조의2제1항. 의료기기의 날 중 ‘매년’의 주기. -/
abbrev annual2s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제1항. 의료기기 안전관리 종합계획 등 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 의료기기 안전관리 종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조의2제3항. 의료기기 안전관리 종합계획 등 중 ‘매년’의 주기. -/
abbrev annual4s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 의료기기위원회 중 ‘100명 이상 200명 이하’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≥ 100 ∧ people ≤ 200

/-- 제5조제4항. 의료기기위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제6항. 의료기기위원회 중 ‘20명 이내’. -/
abbrev bound5p6 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제8항. 제조업의 허가 등 중 ‘25일 이내’. -/
abbrev bound6p8 (days : Nat) : Prop :=
  days ≤ 25

/-- 제6조의2제2항. 품질책임자 준수사항 등 중 ‘1회 이상’. -/
abbrev bound6s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조의2제2항. 품질책임자 준수사항 등 중 ‘매년’의 주기. -/
abbrev annual6s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제3항. 품질책임자 준수사항 등 중 ‘1회 이상’. -/
abbrev bound6s2p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조의2제3항. 품질책임자 준수사항 등 중 ‘매년’의 주기. -/
abbrev annual6s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조의3제1항. 제조허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조의3제2항. 제조허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 신개발의료기기 등의 시판 후 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 신개발의료기기 등의 시판 후 조사 중 ‘4년 이상 7년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 4 ∧ years ≤ 7

/-- 제8조의2제1항. 신개발의료기기 등의 시판 후 조사에 따른 후속조치 중 ‘3개월 이내’. -/
abbrev bound8s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제6항. 임상시험계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제2항. 변경허가 등 중 ‘15일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제13조의2제1항. 경제적 이익등 제공 내역에 관한 지출보고서 제출 등 중 ‘3개월 이내’. -/
abbrev bound13s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제1항. 폐업ㆍ휴업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 폐업ㆍ휴업 등의 신고 중 ‘1개월 미만’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months < 1

/-- 제14조제2항. 폐업ㆍ휴업 등의 신고 중 ‘7일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제16조제5항. 수리업의 신고 중 ‘10일 이내’. -/
abbrev bound16p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제5항. 수리업의 신고 중 ‘7일 이내’. -/
abbrev bound16p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제2항. 판매업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 판매업 등의 신고 중 ‘3일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제18조의2제2항. 의료기기 판촉영업자 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의2제2항. 의료기기 판촉영업자 신고 중 ‘1개월 미만’. -/
abbrev bound18s2p2 (months : Nat) : Prop :=
  months < 1

/-- 제18조의2제4항. 의료기기 판촉영업자 신고 중 ‘3일 이내’. -/
abbrev bound18s2p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제22조제2항. 첨부문서의 기재사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 기재 및 광고의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제25조제1항. 광고의 자율심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제3항. 광고의 자율심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제4항. 광고의 자율심의 중 ‘30일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제5항. 광고의 자율심의 중 ‘30일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의3제2항. 의료기기광고에 관한 심의위원회 중 ‘10명 이상 20명 이하’. -/
abbrev bound25s3p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제25조의3제3항. 의료기기광고에 관한 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조의3제3항. 의료기기광고에 관한 심의위원회 중 ‘1명 이상’. -/
abbrev bound25s3p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제25조의3제3항. 의료기기광고에 관한 심의위원회 중 ‘3분의 1 미만’. -/
abbrev ratio25s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 1 * base

/-- 제25조의5. 봉함 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 일반행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제5항. 일반행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의4. 적합성인정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 추적관리대상 의료기기 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항제1호. 추적관리대상 의료기기 중 ‘1년 이상’. -/
abbrev bound29p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조의2제1항. 해외제조소에 대한 현지실사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항제1호. 허가 등의 취소와 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound36p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제2항. 지정의 취소 등 중 ‘3년 이내’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제38조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2제1항. 위해 의료기기 제조 등에 대한 과징금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제1항. 위해 의료기기 제조 등에 대한 과징금 부과 등 중 ‘3개월 이상’. -/
abbrev bound38s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제38조의2제1항. 위해 의료기기 제조 등에 대한 과징금 부과 등 중 ‘6개월 이상’. -/
abbrev bound38s2p1n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제38조의2제1항. 위해 의료기기 제조 등에 대한 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound38s2p1n3 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제40조의2제5항. 소비자의료기기감시원 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조의2제1항. 의료기기 제조허가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의3제3항. 정보원의 지도ㆍ감독 등 중 ‘매년’의 주기. -/
abbrev annual43s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제43조의4제1항. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation43s4p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제2항. 제조업자등의 지위 승계 등 중 ‘6개월 이내’. -/
abbrev bound47p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item4s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item6

/-- 제51조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item1s2 item1s3 item2 item2s2 item3 item3s2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2

/-- 제51조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item1s8 item1s9 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item1s8 ∨ item1s9 ∨ item2

/-- 제52조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2 (item1 item2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제53조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound53s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제54조의2제1항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount54s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제54조의2제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p2 (item4 item5 : Prop) : Prop :=
  item4 ∨ item5

/-- 제54조의2제2항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount54s2p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item1s2 item2 item2s2 item2s3 item2s4 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3

/-- 제56조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MedicalDevices
