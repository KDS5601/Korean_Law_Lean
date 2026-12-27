import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료 해외진출 및 외국인환자 유치 지원에 관한 법률 -/

namespace KoreanLaw.ForeignPatients

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«의료 해외진출» : LegalTerm .foreignPatients :=
  ⟨"의료 해외진출", "제2조제1호", "“의료 해외진출”이란 해외에서 보건의료서비스를 제공하기 위하여 하는 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 국외 의료기관의 개설ㆍ운영\n나. 국외 의료기관의 수탁 운영 또는 운영에 대한 컨설팅\n다. 국외 의료기관에 대한 보건의료인 등 관련 종사자의 파견\n라. 국외 의료기관 또는 의료인에 대한 의료기술 또는 정보시스템 등의 이전\n마. 국외에서 보건의료서비스 제공에 필요한 의약품, 의료기기 등의 제공\n바. 그 밖에 국외에서 보건의료서비스를 제공하기 위하여 하는 행위로서 대통령령으로 정하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인환자» : LegalTerm .foreignPatients :=
  ⟨"외국인환자", "제2조제2호", "“외국인환자”란 「국민건강보험법」 제109조에 따른 가입자나 피부양자가 아닌 외국인(보건복지부령으로 정하는 바에 따라 국내에 거주하는 외국인은 제외한다)환자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국인환자 유치» : LegalTerm .foreignPatients :=
  ⟨"외국인환자 유치", "제2조제3호", "“외국인환자 유치”란 외국인환자의 국내 의료기관 이용 증진을 위하여 진료예약ㆍ계약 체결 및 그 대리, 외국인환자에 대한 진료정보 제공 및 교통ㆍ숙박 안내 등 진료에 관련된 편의를 제공하는 활동을 말한다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«정책협의회» : Institution .foreignPatients :=
  ⟨"정책협의회", "제19조제1항", .optional, "보건복지부장관은 의료 해외진출 및 외국인환자 유치 지원에 필요한 관계 행정기관 간 업무 협의 및 종합계획의 수립을 위하여 필요한 경우 정책협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제28조 및 제29조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 의료 해외진출의 신고 중 ‘10일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제5조. 우회투자의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항제1호. 외국인환자 유치에 대한 등록 중 ‘1명 이상’. -/
abbrev bound6p1i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제6조제3항. 외국인환자 유치에 대한 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 보고의무 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 보고의무 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 의료광고에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조의2제2항. 외국 보건의료인 연수에 대한 사후관리 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle18p1 (years : Nat) : Prop :=
  years = 5

/-- 제18조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제18조제3항. 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual18p3 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2. 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 연차보고 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제22조제2항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제24조제1항제4호의2. 등록의 취소 중 ‘2년 이내’. -/
abbrev bound24p1i4s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제1항제4호의2. 등록의 취소 중 ‘2년 이상’. -/
abbrev bound24p1i4s2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제24조제1항제9호. 등록의 취소 중 ‘2회 이상’. -/
abbrev bound24p1i9 (times : Nat) : Prop :=
  times ≥ 2

/-- 제25조제1항. 인증등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제2항. 인증등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항제3호. 인증등의 취소 등 중 ‘1개월 이상’. -/
abbrev bound25p2i3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제27조제1항. 신고자포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.ForeignPatients
