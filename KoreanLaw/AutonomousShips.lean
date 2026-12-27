import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자율운항선박 개발 및 상용화 촉진에 관한 법률 -/

namespace KoreanLaw.AutonomousShips

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«자율운항선박» : LegalTerm .autonomousShips :=
  ⟨"자율운항선박", "제2조제1항제1호", "“자율운항선박”이란 「선박법」 제1조의2에 따른 선박 중 자율단계에 따라 선원, 원격운항자 등 사람의 개입이 전혀 없거나 최소한의 개입 하에 자율운항시스템에 의하여 선박 스스로 운항이 가능한 선박을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«자율운항시스템» : LegalTerm .autonomousShips :=
  ⟨"자율운항시스템", "제2조제1항제2호", "“자율운항시스템”이란 자율항해시스템, 자율기관시스템 및 이와 관련된 모든 장치를 말한다.\n가. “자율항해시스템”이란 선원의 조작 없이 주변상황에 대한 외부센서 정보, 「지능형 해상교통정보서비스의 제공 및 이용 활성화에 관한 법률」 제2조제2호에 따른 해상교통정보, 「선박교통관제에 관한 법률」 제2조제1호에 따른 선박교통관제 정보, 자율운항선박의 내부기기 상태에 대한 정보 등 관련 정보를 스스로 인지하고 판단하여 선박을 운항할 수 있게 하는 자율화 장비, 소프트웨어 및 이와 관련된 모든 장치를 말한다.\n나. “자율기관시스템”이란 자율운항선박의 추진 및 전력 생산을 담당하는 핵심 기관시스템의 운전 상태를 실시간 모니터링하여 계측 데이터 기반의 진단ㆍ예측을 수행하고 장애 발생 시 원격으로 전문적 정비를 수행할 수 있게 하는 자율화 장비, 소프트웨어 및 이와 관련된 모든 장치를 말한다."⟩

/-- 제2조제1항제2호가목. 정의 선언. -/
def «정의».«자율항해시스템» : LegalTerm .autonomousShips :=
  ⟨"자율항해시스템", "제2조제1항제2호가목", "“자율항해시스템”이란 선원의 조작 없이 주변상황에 대한 외부센서 정보, 「지능형 해상교통정보서비스의 제공 및 이용 활성화에 관한 법률」 제2조제2호에 따른 해상교통정보, 「선박교통관제에 관한 법률」 제2조제1호에 따른 선박교통관제 정보, 자율운항선박의 내부기기 상태에 대한 정보 등 관련 정보를 스스로 인지하고 판단하여 선박을 운항할 수 있게 하는 자율화 장비, 소프트웨어 및 이와 관련된 모든 장치를 말한다."⟩

/-- 제2조제1항제2호나목. 정의 선언. -/
def «정의».«자율기관시스템» : LegalTerm .autonomousShips :=
  ⟨"자율기관시스템", "제2조제1항제2호나목", "“자율기관시스템”이란 자율운항선박의 추진 및 전력 생산을 담당하는 핵심 기관시스템의 운전 상태를 실시간 모니터링하여 계측 데이터 기반의 진단ㆍ예측을 수행하고 장애 발생 시 원격으로 전문적 정비를 수행할 수 있게 하는 자율화 장비, 소프트웨어 및 이와 관련된 모든 장치를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«원격운항센터» : LegalTerm .autonomousShips :=
  ⟨"원격운항센터", "제2조제1항제3호", "“원격운항센터”란 원격운항자가 선박에서 보내는 센서 기반 영상ㆍ소리, 해상 및 기상 정보 등의 데이터를 이용하여 자율운항선박의 운항 지원 또는 관리를 수행하기 위해 육상에 설치하는 시설을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«원격운항자» : LegalTerm .autonomousShips :=
  ⟨"원격운항자", "제2조제1항제4호", "“원격운항자”란 원격운항센터에서 자율운항선박에 대한 조종, 운항, 관리 등의 업무를 수행하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«자율운항선박 운항해역» : LegalTerm .autonomousShips :=
  ⟨"자율운항선박 운항해역", "제2조제1항제5호", "“자율운항선박 운항해역”이란 자율운항선박의 운항 지원을 위한 기반 등을 고려하여 자율운항선박이 안전하게 운항할 수 있는 해역으로서 제9조에 따라 지정되는 구역을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«규제특례» : LegalTerm .autonomousShips :=
  ⟨"규제특례", "제2조제1항제6호", "“규제특례”란 규제를 완화 또는 배제하거나 규제권한을 이양하는 것으로서 제21조에 규정된 사항을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«자율운항선박 산업데이터 플랫폼» : LegalTerm .autonomousShips :=
  ⟨"자율운항선박 산업데이터 플랫폼", "제2조제1항제7호", "“자율운항선박 산업데이터 플랫폼”이란 자율운항선박 및 관련 산업 데이터를 효율적으로 활용하도록 지원하는 「산업 디지털 전환 및 인공지능 활용 촉진법」 제2조제6호에 따른 산업데이터 플랫폼을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«자율운항선박 기반 해상물류체계» : LegalTerm .autonomousShips :=
  ⟨"자율운항선박 기반 해상물류체계", "제2조제1항제8호", "“자율운항선박 기반 해상물류체계”란 자율운항선박을 활용한 해상 운송ㆍ보관ㆍ하역 등 물류활동 등의 상용화를 위하여 필요한 「물류정책기본법」 제2조제1항제3호에 따른 물류체계를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«정책위원회» : Institution .autonomousShips :=
  ⟨"정책위원회", "제8조제1항", .required, "자율운항선박에 관한 정책 및 중요 사항을 심의ㆍ의결하기 위하여 산업통상부장관 및 해양수산부장관 소속으로 자율운항선박 정책위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제18조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제27조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제4항. 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 보급확산촉진시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 보급확산촉진시행계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 자율운항선박 관련 현황조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 위원회 구성 등 중 ‘13명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 13

/-- 제10조제1항. 협조요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조. 연구개발사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제15조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound15p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조. 규제특례 적용의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 운항의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제4항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AutonomousShips
