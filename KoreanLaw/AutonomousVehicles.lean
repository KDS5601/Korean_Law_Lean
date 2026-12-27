import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자율주행자동차 상용화 촉진 및 지원에 관한 법률 -/

namespace KoreanLaw.AutonomousVehicles

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«자율주행자동차» : LegalTerm .autonomousVehicles :=
  ⟨"자율주행자동차", "제2조제1항제1호", "“자율주행자동차”란 「자동차관리법」 제2조제1호의3에 따른 운전자 또는 승객의 조작 없이 자동차 스스로 운행이 가능한 자동차를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«자율주행시스템» : LegalTerm .autonomousVehicles :=
  ⟨"자율주행시스템", "제2조제1항제2호", "“자율주행시스템”이란 운전자 또는 승객의 조작 없이 주변상황과 도로 정보 등을 스스로 인지하고 판단하여 자동차를 운행할 수 있게 하는 자동화 장비, 소프트웨어 및 이와 관련한 모든 장치를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«자율협력주행시스템» : LegalTerm .autonomousVehicles :=
  ⟨"자율협력주행시스템", "제2조제1항제3호", "“자율협력주행시스템”이란 「도로교통법」 제2조제15호에 따른 신호기, 같은 조 제16호에 따른 안전표지, 「국가통합교통체계효율화법」 제2조제4호에 따른 교통시설 등을 활용하여 국토교통부령으로 정하는 바에 따라 자율주행기능을 지원ㆍ보완하여 효율성과 안전성을 향상시키는 「국가통합교통체계효율화법」 제2조제16호에 따른 지능형교통체계를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«정밀도로지도» : LegalTerm .autonomousVehicles :=
  ⟨"정밀도로지도", "제2조제1항제4호", "“정밀도로지도”란 「공간정보의 구축 및 관리 등에 관한 법률」 제2조제8호에 따른 측량성과로서 국토교통부령으로 정하는 바에 따라 자율주행자동차의 운행에 활용 가능하도록 도로 등의 위치정보 등이 포함된 정밀전자지도를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«자율주행자동차 시범운행지구» : LegalTerm .autonomousVehicles :=
  ⟨"자율주행자동차 시범운행지구", "제2조제1항제5호", "“자율주행자동차 시범운행지구”란 자율주행자동차의 연구ㆍ시범운행을 촉진하기 위하여 규제특례가 적용되는 구역으로서 제7조에 따라 지정되는 구역을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«규제특례» : LegalTerm .autonomousVehicles :=
  ⟨"규제특례", "제2조제1항제6호", "“규제특례”란 규제를 완화 또는 배제하거나 규제권한을 이양하는 것으로서 제9조부터 제13조까지 규정된 사항을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«자율협력주행 인증» : LegalTerm .autonomousVehicles :=
  ⟨"자율협력주행 인증", "제2조제1항제7호", "“자율협력주행 인증”이란 자율협력주행 과정에서 일어나는 통신 등의 안전성 및 신뢰성을 확보하기 위하여 자동차, 노변기지국 등 도로교통의 구성요소들을 식별하고 증명하는 행위를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«인증서» : LegalTerm .autonomousVehicles :=
  ⟨"인증서", "제2조제1항제8호", "“인증서”란 자율협력주행 인증을 위한 전자적 정보를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«자율협력주행 인증업무» : LegalTerm .autonomousVehicles :=
  ⟨"자율협력주행 인증업무", "제2조제1항제9호", "“자율협력주행 인증업무”란 자율협력주행 인증, 인증서의 발급ㆍ관리 및 폐지 등 자율협력주행 인증서비스를 제공하는 업무를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«인증기관» : LegalTerm .autonomousVehicles :=
  ⟨"인증기관", "제2조제1항제10호", "“인증기관”이란 자율협력주행 인증업무를 수행하는 기관으로서 제28조제1항에 따라 지정받은 자를 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«가입자» : LegalTerm .autonomousVehicles :=
  ⟨"가입자", "제2조제1항제11호", "“가입자”란 인증기관으로부터 인증서를 발급받은 자동차, 노변기지국 등의 소유자 또는 관리자를 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«자율주행 영상정보처리기기» : LegalTerm .autonomousVehicles :=
  ⟨"자율주행 영상정보처리기기", "제2조제1항제12호", "“자율주행 영상정보처리기기”란 자동차에 설치되어 사람 또는 사물의 영상 등을 촬영하거나 이를 유선망ㆍ무선망을 통하여 전송하는 장치로서 대통령령으로 정하는 장치를 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«영상정보» : LegalTerm .autonomousVehicles :=
  ⟨"영상정보", "제2조제1항제13호", "“영상정보”란 자동차를 운행하는 중에 자율주행 영상정보처리기기로 촬영된 영상 등의 정보를 말한다."⟩

/-- 제16조의2제1항. 설치 선언. -/
def «설치».«지방위원회» : Institution .autonomousVehicles :=
  ⟨"지방위원회", "제16조의2제1항", .optional, "시ㆍ도지사는 시범운행지구에 관한 정책 및 중요 사항을 심의ㆍ의결하기 위하여 필요한 경우 자율주행자동차 시범운행지구 지방위원회(이하 “지방위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제27조제2항. 설치 선언. -/
def «설치».«자율협력주행 인증관리센터» : Institution .autonomousVehicles :=
  ⟨"자율협력주행 인증관리센터", "제27조제2항", .optional, "국토교통부장관은 제1항에 따른 업무를 효율적으로 수행하기 위하여 자율협력주행 인증관리센터(이하 “인증관리센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제4항. 인증기관에 대한 검사계획 사전 통지와 예외. -/
abbrev inspection (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ leadDays ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제1항. 자율주행자동차 관련 현황조사 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 여객의 유상운송에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제4항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조. 규제특례 적용의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 위원회의 구성 등 중 ‘20명 이내’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제24조제2항. 기술개발을 위한 지원시책 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제25조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound25p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제1항. 자율협력주행 인증업무의 정지 및 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제32조제1항. 자율협력주행 인증업무의 정지 및 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제3호. 자율협력주행 인증업무의 정지 및 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제4호. 자율협력주행 인증업무의 정지 및 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제5호. 자율협력주행 인증업무의 정지 및 지정취소 등 중 ‘3개월 이내’. -/
abbrev bound32p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항제5호. 자율협력주행 인증업무의 정지 및 지정취소 등 중 ‘3개월 이상’. -/
abbrev bound32p1i5n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제33조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제2항. 시설 및 장비에 대한 안전조치 이행 의무 중 ‘매년’의 주기. -/
abbrev annual34p2 (years : Nat) : Prop :=
  years = 1

/-- 제36조. 인증서 효력의 소멸 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 인증서의 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과징금의 부과 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제1항. 성능인증을 받은 자율주행자동차의 적합성 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 성능인증 및 적합성 승인 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 성능인증 및 적합성 승인 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제46조제1항. 자율주행자동차 운행을 위한 관리 조치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제54조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound54p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제6항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount54p6 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제55조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제55조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제55조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제55조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount55p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AutonomousVehicles
