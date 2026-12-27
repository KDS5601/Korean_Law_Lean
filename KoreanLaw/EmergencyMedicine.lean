import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 응급의료에 관한 법률 -/

namespace KoreanLaw.EmergencyMedicine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«응급환자» : LegalTerm .emergencyMedicine :=
  ⟨"응급환자", "제2조제1호", "“응급환자”란 질병, 분만, 각종 사고 및 재해로 인한 부상이나 그 밖의 위급한 상태로 인하여 즉시 필요한 응급처치를 받지 아니하면 생명을 보존할 수 없거나 심신에 중대한 위해(危害)가 발생할 가능성이 있는 환자 또는 이에 준하는 사람으로서 보건복지부령으로 정하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«응급의료» : LegalTerm .emergencyMedicine :=
  ⟨"응급의료", "제2조제2호", "“응급의료”란 응급환자가 발생한 때부터 생명의 위험에서 회복되거나 심신상의 중대한 위해가 제거되기까지의 과정에서 응급환자를 위하여 하는 상담ㆍ구조(救助)ㆍ이송ㆍ응급처치 및 진료 등의 조치를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«응급처치» : LegalTerm .emergencyMedicine :=
  ⟨"응급처치", "제2조제3호", "“응급처치”란 응급의료행위의 하나로서 응급환자의 기도를 확보하고 심장박동의 회복, 그 밖에 생명의 위험이나 증상의 현저한 악화를 방지하기 위하여 긴급히 필요로 하는 처치를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«응급의료종사자» : LegalTerm .emergencyMedicine :=
  ⟨"응급의료종사자", "제2조제4호", "“응급의료종사자”란 관계 법령에서 정하는 바에 따라 취득한 면허 또는 자격의 범위에서 응급환자에 대한 응급의료를 제공하는 의료인과 응급구조사를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«응급의료기관» : LegalTerm .emergencyMedicine :=
  ⟨"응급의료기관", "제2조제5호", "“응급의료기관”이란 「의료법」 제3조에 따른 의료기관 중에서 이 법에 따라 지정된 권역응급의료센터, 전문응급의료센터, 지역응급의료센터 및 지역응급의료기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«구급차등» : LegalTerm .emergencyMedicine :=
  ⟨"구급차등", "제2조제6호", "“구급차등”이란 응급환자의 이송 등 응급의료의 목적에 이용되는 자동차, 선박 및 항공기 등의 이송수단을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«응급의료기관등» : LegalTerm .emergencyMedicine :=
  ⟨"응급의료기관등", "제2조제7호", "“응급의료기관등”이란 응급의료기관, 구급차등의 운용자 및 응급의료지원센터를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«응급환자이송업» : LegalTerm .emergencyMedicine :=
  ⟨"응급환자이송업", "제2조제8호", "“응급환자이송업”이란 구급차등을 이용하여 응급환자 등을 이송하는 업(業)을 말한다."⟩

/-- 제13조의5제1항. 설치 선언. -/
def «설치».«중앙응급의료위원회» : Institution .emergencyMedicine :=
  ⟨"중앙응급의료위원회", "제13조의5제1항", .required, "응급의료에 관한 주요 시책을 심의하기 위하여 보건복지부에 중앙응급의료위원회(이하 “중앙위원회”라 한다)를 둔다."⟩

/-- 제13조의6제1항. 설치 선언. -/
def «설치».«시ㆍ도응급의료위원회» : Institution .emergencyMedicine :=
  ⟨"시ㆍ도응급의료위원회", "제13조의6제1항", .required, "응급의료에 관한 중요 사항을 심의하기 위하여 시ㆍ도에 시ㆍ도응급의료위원회(이하 “시ㆍ도위원회”라 한다)를 둔다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«중앙응급의료센터» : Institution .emergencyMedicine :=
  ⟨"중앙응급의료센터", "제25조제1항", .optional, "보건복지부장관은 응급의료에 관한 다음 각 호의 업무를 수행하게 하기 위하여 중앙응급의료센터를 설치ㆍ운영할 수 있다.\n1. 응급의료기관등에 대한 평가 및 질을 향상시키는 활동에 대한 지원\n2. 응급의료종사자에 대한 교육훈련\n3. 응급의료기관등 간의 업무조정 및 지원, 관련 정보의 수집ㆍ제공 및 응급환자 현황 파악과 추적 관리\n4. 응급의료 관련 연구\n5. 국내외 재난 등의 발생 시 응급의료 관련 업무의 조정, 관련 정보의 수집ㆍ제공 및 응급환자 현황 파악과 추적 관리\n6. 응급의료정보통신망의 구축 및 관리ㆍ운영과 그에 따른 업무\n7. 제15조의2에 따른 응급의료 관련 조사ㆍ통계사업에 관한 업무\n8. 응급처치 관련 교육 및 응급장비 관리에 관한 지원\n9. 응급환자 이송체계 운영 및 관리에 관한 지원\n10. 응급의료분야 의료취약지 관리 업무\n11. 그 밖에 보건복지부장관이 정하는 응급의료 관련 업무"⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«응급의료지원센터» : Institution .emergencyMedicine :=
  ⟨"응급의료지원센터", "제27조제1항", .required, "보건복지부장관은 응급의료를 효율적으로 제공할 수 있도록 응급의료자원의 분포와 주민의 생활권을 고려하여 지역별로 응급의료지원센터를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 업무 중 요청 또는 응급환자 발견 시 즉시 응급의료를 하고 정당한 사유 없이 거부ㆍ기피할 수 없음. -/
abbrev immediateCare (onDuty requested patientFound treatedImmediately justified refused avoided :
    Prop) : Prop :=
  onDuty ∧ (requested ∨ patientFound) →
    treatedImmediately ∧ (¬justified → ¬refused ∧ ¬avoided)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2. 선의의 응급의료에 대한 면책 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 응급환자에 대한 우선 응급의료 등 중 ‘2명 이상’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제1항. 응급의료의 설명ㆍ동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 응급의료기본계획 및 연차별 시행계획 중 ‘5년마다’. -/
abbrev cycle13s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조의2제2항. 응급의료기본계획 및 연차별 시행계획 중 각 호의 결합(모두). -/
abbrev allItems13s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제13조의3제1항. 지역응급의료시행계획 중 ‘매년’의 주기. -/
abbrev annual13s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조의3제2항. 지역응급의료시행계획 중 각 호의 결합(모두). -/
abbrev allItems13s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조의4제2항. 응급의료계획에 대한 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의5제2항. 중앙응급의료위원회 중 ‘15명 이내’. -/
abbrev bound13s5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제13조의5제7항. 중앙응급의료위원회 중 ‘2회 이상’. -/
abbrev bound13s5p7 (times : Nat) : Prop :=
  times ≥ 2

/-- 제13조의5제7항. 중앙응급의료위원회 중 ‘매년’의 주기. -/
abbrev annual13s5p7 (years : Nat) : Prop :=
  years = 1

/-- 제13조의6제4항. 시ㆍ도응급의료위원회 중 ‘2회 이상’. -/
abbrev bound13s6p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제13조의6제4항. 시ㆍ도응급의료위원회 중 ‘매년’의 주기. -/
abbrev annual13s6p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조의7제1항. 응급의료 실태조사 중 ‘5년마다’. -/
abbrev cycle13s7p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조의7제2항. 응급의료 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 구조 및 응급처치에 관한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제14조제2항. 구조 및 응급처치에 관한 교육 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조제4항. 응급의료정보통신망의 구축 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 응급의료기관등에 대한 평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의2제2항. 자료의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제3항. 응급의료지원센터에 대한 협조 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조의3제1항. 응급의료기관의 재지정 중 ‘3년마다’. -/
abbrev cycle31s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제31조의5제1항. 응급실 출입 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제4항. 비상진료체계 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 응급의료기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항. 응급구조사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항제3호. 응급구조사의 자격 중 ‘3년 이상’. -/
abbrev bound36p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제36조제3항. 응급구조사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의3제1항. 응급구조사 실태 등의 신고 중 ‘3년마다’. -/
abbrev cycle36s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제36조의4제4항. 응급구조사 양성대학 등 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s4p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제2항. 응급구조사의 업무 중 ‘5년마다’. -/
abbrev cycle41p2 (years : Nat) : Prop :=
  years = 5

/-- 제43조제1항. 응급구조사의 보수교육 등 중 ‘매년’의 주기. -/
abbrev annual43p1 (years : Nat) : Prop :=
  years = 1

/-- 제43조제3항. 응급구조사의 보수교육 등 중 ‘1회 이상’. -/
abbrev bound43p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제43조제3항. 응급구조사의 보수교육 등 중 ‘매년’의 주기. -/
abbrev annual43p3 (years : Nat) : Prop :=
  years = 1

/-- 제44조제1항. 구급차등의 운용자 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조의3제1항. 구급차등의 말소신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 다른 용도에의 사용 금지 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조의2제1항. 심폐소생을 위한 응급장비의 구비 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제47조의2제1항제6호의2. 심폐소생을 위한 응급장비의 구비 등의 의무 중 ‘300명 이상’. -/
abbrev bound47s2p1i6s2 (people : Nat) : Prop :=
  people ≥ 300

/-- 제47조의2제3항. 심폐소생을 위한 응급장비의 구비 등의 의무 중 ‘1회 이상’. -/
abbrev bound47s2p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제50조제1항. 지도ㆍ감독 중 ‘매년’의 주기. -/
abbrev annual50p1 (years : Nat) : Prop :=
  years = 1

/-- 제50조제2항. 지도ㆍ감독 중 ‘매년’의 주기. -/
abbrev annual50p2 (years : Nat) : Prop :=
  years = 1

/-- 제51조제4항. 이송업의 허가 등 중 ‘15일 이내’. -/
abbrev bound51p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제54조제1항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제3항. 영업의 승계 중 ‘60일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제55조제1항. 응급의료종사자의 면허ㆍ자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제55조제1항. 응급의료종사자의 면허ㆍ자격 정지 등 중 ‘6개월 이내’. -/
abbrev bound55p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제55조제3항. 응급의료종사자의 면허ㆍ자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제3항. 응급의료종사자의 면허ㆍ자격 정지 등 중 ‘6개월 이내’. -/
abbrev bound55p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제55조제4항. 응급의료종사자의 면허ㆍ자격 정지 등 중 ‘1년 이내’. -/
abbrev bound55p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제56조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제60조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound60p1n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제60조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound60p1n3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound60p1n4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제1항. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount60p1n2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제60조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60p1n3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound60p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item1s2 item1s3 item1s4 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3

/-- 제60조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제60조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound60p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제61조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare61 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item1s2 item2 item3 item3s2 item3s3 item3s4 item3s5 item4 item4s2 item4s3 item4s4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7

/-- 제62조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제62조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EmergencyMedicine
