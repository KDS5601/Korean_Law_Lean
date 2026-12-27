import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육시설 등의 안전 및 유지관리 등에 관한 법률 -/

namespace KoreanLaw.EducationFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교육시설» : LegalTerm .educationFacilities :=
  ⟨"교육시설", "제2조제1호", "\"교육시설\"이란 다음 각 목의 어느 하나에 해당하는 학교 등의 시설 및 설비를 말한다.\n가. 「유아교육법」 제2조제2호에 따른 유치원\n나. 「초ㆍ중등교육법」 제2조에 따른 학교\n다. 「고등교육법」 제2조에 따른 학교\n라. 「평생교육법」 제31조제2항 및 제4항에 따른 학력ㆍ학위가 인정되는 평생교육시설\n마. 다른 법률에 따라 설치된 각급 학교(국방ㆍ치안 등의 사유로 정보공시가 어렵다고 대통령령으로 정하는 학교는 제외한다)\n바. 그 밖에 대통령령으로 정하는 교육관련 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교육시설이용자» : LegalTerm .educationFacilities :=
  ⟨"교육시설이용자", "제2조제2호", "\"교육시설이용자\"란 교육시설을 이용하는 학생, 교직원 및 그 밖에 교육시설을 이용하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교육시설의 장» : LegalTerm .educationFacilities :=
  ⟨"교육시설의 장", "제2조제3호", "\"교육시설의 장\"이란 교육시설에 대하여 관계 법령 또는 자치법규에 따라 관리책임자로 규정된 사람이나 소유자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«감독기관» : LegalTerm .educationFacilities :=
  ⟨"감독기관", "제2조제4호", "\"감독기관\"이란 교육시설을 지도ㆍ감독하는 중앙행정기관, 지방자치단체 또는 시ㆍ도교육청으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교육시설안전사고» : LegalTerm .educationFacilities :=
  ⟨"교육시설안전사고", "제2조제5호", "\"교육시설안전사고\"란 「재난 및 안전관리 기본법」 제3조제1호의 재난이나 그 밖의 원인으로 교육시설이 훼손된 사고 또는 교육시설의 훼손ㆍ결함 등으로 인하여 인적ㆍ물적 피해가 발생한 사고를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«안전관리» : LegalTerm .educationFacilities :=
  ⟨"안전관리", "제2조제6호", "\"안전관리\"란 교육시설안전사고로부터 사람의 생명ㆍ신체 및 재산을 보호하고 교육시설의 안전을 확보하기 위하여 하는 모든 활동을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .educationFacilities :=
  ⟨"유지관리", "제2조제7호", "\"유지관리\"란 교육시설의 기능을 보전하고 원활한 교육활동을 위하여 시설물을 일상적으로 점검ㆍ정비하고 손상된 부분을 원상복구하며 시간의 경과에 따라 요구되는 시설물의 개량ㆍ보수ㆍ보강을 하는 모든 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«안전점검» : LegalTerm .educationFacilities :=
  ⟨"안전점검", "제2조제8호", "\"안전점검\"이란 경험과 기술을 갖춘 자가 육안이나 점검 기구 등으로 검사하여 교육시설에 내재(內在)되어 있는 위험요인을 조사하는 행위를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .educationFacilities :=
  ⟨"정밀안전진단", "제2조제9호", "\"정밀안전진단\"이란 교육시설의 물리적ㆍ기능적 결함을 발견하고 그에 대한 신속하고 적절한 조치를 하기 위하여 구조적 안전성과 결함의 원인 등을 조사ㆍ측정ㆍ평가하여 보수ㆍ보강 등의 방법을 제시하는 행위를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사전기획» : LegalTerm .educationFacilities :=
  ⟨"사전기획", "제2조제10호", "\"사전기획\"이란 교육시설의 설계 전에 지역사회 연계 가능성, 발주방식 검토, 교육과정 운영 및 교수ㆍ학습 방법에 따른 공간구성, 사용자 참여를 통한 디자인 계획, 안전 및 에너지 효율화 등에 관한 사전전략 수립 등을 하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«임시교실» : LegalTerm .educationFacilities :=
  ⟨"임시교실", "제2조제11호", "\"임시교실\"이란 교실, 도서실 등 교수ㆍ학습활동에 활용하기 위하여 대통령령으로 정하는 건축기법에 따라 현장에서 조립하여 설치하는 임시시설을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«교육시설정책위원회» : Institution .educationFacilities :=
  ⟨"교육시설정책위원회", "제7조제1항", .required, "교육시설의 종합적인 관리 및 지원에 관한 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 교육시설정책위원회(이하 \"정책위원회\"라 한다)를 둔다.\n1. 기본계획의 수립ㆍ시행에 관한 사항\n2. 제10조에 따른 교육시설의 안전ㆍ유지관리기준에 관한 사항\n3. 그 밖에 교육시설의 종합적인 관리 및 지원과 관련하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제7조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .educationFacilities :=
  ⟨"분과위원회", "제7조제4항", .optional, "교육시설의 종합적인 관리 및 지원에 관한 사항을 효율적으로 심의ㆍ운영하기 위하여 정책위원회에 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«한국교육시설안전원» : Institution .educationFacilities :=
  ⟨"한국교육시설안전원", "제35조제1항", .required, "교육부장관은 교육시설 안전 및 유지관리와 교육시설 공제사업을 실시하기 위하여 한국교육시설안전원(이하 \"안전원\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제40조제3항. 교육시설안전원 이사장과 감사의 임기. 이사장 외 이사는 정관을 따른다. -/
abbrev officeTerm (chair auditor : Bool) (byCharter months : Nat) : Prop :=
  months = (if chair then 36 else if auditor then 24 else byCharter)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 교육시설기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 교육시설기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제3항. 교육시설기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제4항. 교육시설기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 실행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 교육시설정책위원회 중 ‘20명 이하’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제2항. 교육시설 관리실태 등의 평가ㆍ점검 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 소방시설의 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의3제1항. 소방시설 설치지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제3항. 교육시설안전인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 안전점검의 실시ㆍ결과보고 등 중 ‘2회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제16조제2항. 안전점검등의 결과에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제3항. 안전점검등의 결과에 따른 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제22조제1항. 통계의 작성 및 관리 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 교육시설통합정보망의 구축ㆍ운영ㆍ공개 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제3항. 교육시설안전사고 보고 및 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의2제3항. 사전기획 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 전문기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems38p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제40조제1항. 임원 중 ‘9명 이상 11명 이내’. -/
abbrev bound40p1 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 11

/-- 제40조제6항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound42p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조. 준비금의 적립 중 ‘매년’의 주기. -/
abbrev annual43 (years : Nat) : Prop :=
  years = 1

/-- 제50조. 비밀 유지의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EducationFacilities
