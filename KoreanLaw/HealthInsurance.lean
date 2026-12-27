import KoreanLaw.Core

/-! 국민건강보험법 -/

namespace KoreanLaw.HealthInsurance

/-- 제3조의2제1항. 국민건강보험종합계획의 수립 등의 주기 중 ‘5년마다’. -/
def intervalYears3a2p1 : Nat := 5

/-- 제3조의2제2항. 국민건강보험종합계획의 수립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems3a2p2
    (item1 : Prop) -- 건강보험정책의 기본목표 및 추진방향
    (item2 : Prop) -- 건강보험 보장성 강화의 추진계획 및 추진방법
    (item3 : Prop) -- 건강보험의 중장기 재정 전망 및 운영
    (item4 : Prop) -- 보험료 부과체계에 관한 사항
    (item5 : Prop) -- 요양급여비용에 관한 사항
    (item6 : Prop) -- 건강증진 사업에 관한 사항
    (item7 : Prop) -- 취약계층 지원에 관한 사항
    (item8 : Prop) -- 건강보험에 관한 통계 및 정보의 관리에 관한 사항
    (item9 : Prop) -- 그 밖에 건강보험의 개선을 위하여 필요한 사항으로 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제4조제5항. 건강보험정책심의위원회의 임기 연수. -/
def termYears4p5 : Nat := 3

/-- 제5조제1항. 적용 대상 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem5p1
    (item1 : Prop) -- 「의료급여법」에 따라 의료급여를 받는 사람(이하 "수급권자"라 한다)
    (item2 : Prop) -- 「독립유공자예우에 관한 법률」 및 「국가유공자 등 예우 및 지원에 관한 법률」에 따라 의료보호를 받는 사람(이하 "유공자등 의료보호대상자"라 한다). 다만, 다음 각 목의 어느 하나에 해당하는 사람은 가입자 또는 피부양자가 된다.
    : Prop :=
  item1 ∨ item2

/-- 제5조제2항. 적용 대상 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem5p2
    (item1 : Prop) -- 직장가입자의 배우자
    (item2 : Prop) -- 직장가입자의 직계존속(배우자의 직계존속을 포함한다)
    (item3 : Prop) -- 직장가입자의 직계비속(배우자의 직계비속을 포함한다)과 그 배우자
    (item4 : Prop) -- 직장가입자의 형제ㆍ자매
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 가입자의 종류. -/
inductive Insured where
  | employee | regional
  deriving Repr, DecidableEq

/-- 제6조제2항. 가입자의 종류 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem6p2
    (item1 : Prop) -- 고용 기간이 1개월 미만인 일용근로자
    (item2 : Prop) -- 「병역법」에 따른 현역병(지원에 의하지 아니하고 임용된 하사를 포함한다), 전환복무된 사람 및 군간부후보생
    (item3 : Prop) -- 선거에 당선되어 취임하는 공무원으로서 매월 보수 또는 보수에 준하는 급료를 받지 아니하는 사람
    (item4 : Prop) -- 그 밖에 사업장의 특성, 고용 형태 및 사업의 종류 등을 고려하여 대통령령으로 정하는 사업장의 근로자 및 사용자와 공무원 및 교직원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제3항. 지역가입자의 범위. -/
abbrev regional (insured employeeInsured dependentOfEmployee : Prop) : Prop :=
  insured ∧ ¬ employeeInsured ∧ ¬ dependentOfEmployee

/-- 제7조. 사업장의 신고 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7
    (item1 : Prop) -- 제6조제2항에 따라 직장가입자가 되는 근로자ㆍ공무원 및 교직원을 사용하는 사업장(이하 "적용대상사업장"이라 한다)이 된 경우
    (item2 : Prop) -- 휴업ㆍ폐업 등 보건복지부령으로 정하는 사유가 발생한 경우
    : Prop :=
  item1 ∨ item2

/-- 제7조. 사업장의 신고의 수치 요건 ‘14일 이내’. -/
abbrev bound7 (days : Nat) : Prop := days ≤ 14

/-- 제8조제1항. 자격의 취득 시기 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8p1
    (item1 : Prop) -- 수급권자이었던 사람은 그 대상자에서 제외된 날
    (item2 : Prop) -- 직장가입자의 피부양자이었던 사람은 그 자격을 잃은 날
    (item3 : Prop) -- 유공자등 의료보호대상자이었던 사람은 그 대상자에서 제외된 날
    (item4 : Prop) -- 제5조제1항제2호가목에 따라 보험자에게 건강보험의 적용을 신청한 유공자등 의료보호대상자는 그 신청한 날
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 자격의 취득 시기 등의 수치 요건 ‘14일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop := days ≤ 14

/-- 제9조제1항. 자격의 변동 시기 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9p1
    (item1 : Prop) -- 지역가입자가 적용대상사업장의 사용자로 되거나, 근로자ㆍ공무원 또는 교직원(이하 "근로자등"이라 한다)으로 사용된 날
    (item2 : Prop) -- 직장가입자가 다른 적용대상사업장의 사용자로 되거나 근로자등으로 사용된 날
    (item3 : Prop) -- 직장가입자인 근로자등이 그 사용관계가 끝난 날의 다음 날
    (item4 : Prop) -- 적용대상사업장에 제7조제2호에 따른 사유가 발생한 날의 다음 날
    (item5 : Prop) -- 지역가입자가 다른 세대로 전입한 날
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 자격의 변동 시기 등의 수치 요건 ‘14일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop := days ≤ 14

/-- 제9조제3항. 자격의 변동 시기 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop := months ≤ 1

/-- 제10조제1항. 자격의 상실 시기 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10p1
    (item1 : Prop) -- 사망한 날의 다음 날
    (item2 : Prop) -- 국적을 잃은 날의 다음 날
    (item3 : Prop) -- 국내에 거주하지 아니하게 된 날의 다음 날
    (item4 : Prop) -- 직장가입자의 피부양자가 된 날
    (item5 : Prop) -- 수급권자가 된 날
    (item6 : Prop) -- 건강보험을 적용받고 있던 사람이 유공자등 의료보호대상자가 되어 건강보험의 적용배제신청을 한 날
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 자격의 상실 시기 등의 수치 요건 ‘14일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop := days ≤ 14

/-- 제13조. 보험자. -/
def insurer : String := "국민건강보험공단"

/-- 제15조제1항. 공단의 법인격. -/
def hasCorporatePersonality : Bool := true

/-- 제17조제1항. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems17p1
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 사무소의 소재지
    (item4 : Prop) -- 임직원에 관한 사항
    (item5 : Prop) -- 이사회의 운영
    (item6 : Prop) -- 재정운영위원회에 관한 사항
    (item7 : Prop) -- 보험료 및 보험급여에 관한 사항
    (item8 : Prop) -- 예산 및 결산에 관한 사항
    (item9 : Prop) -- 자산 및 회계에 관한 사항
    (item10 : Prop) -- 업무와 그 집행
    (item11 : Prop) -- 정관의 변경에 관한 사항
    (item12 : Prop) -- 공고에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12

/-- 제18조. 등기 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems18
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 주된 사무소 및 분사무소의 소재지
    (item4 : Prop) -- 이사장의 성명ㆍ주소 및 주민등록번호
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제23조. 임원 결격사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23
    (item1 : Prop) -- 대한민국 국민이 아닌 사람
    (item2 : Prop) -- 「공공기관의 운영에 관한 법률」 제34조제1항 각 호의 어느 하나에 해당하는 사람
    : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 임원의 당연퇴임 및 해임 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p2
    (item1 : Prop) -- 신체장애나 정신장애로 직무를 수행할 수 없다고 인정되는 경우
    (item2 : Prop) -- 직무상 의무를 위반한 경우
    (item3 : Prop) -- 고의나 중대한 과실로 공단에 손실이 생기게 한 경우
    (item4 : Prop) -- 직무 여부와 관계없이 품위를 손상하는 행위를 한 경우
    (item5 : Prop) -- 이 법에 따른 보건복지부장관의 명령을 위반한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제3항. 재정운영위원회의 구성 등의 임기 연수. -/
def termYears34p3 : Nat := 2

/-- 제37조. 차입금의 수치 요건 ‘1년 이상’. -/
abbrev bound37 (years : Nat) : Prop := years ≥ 1

/-- 제42조제3항. 요양기관 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p3
    (item1 : Prop) -- 제2항 전단에 따른 인정기준에 미달하게 된 경우
    (item2 : Prop) -- 제2항 후단에 따라 발급받은 인정서를 반납한 경우
    : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 요양기관 현황에 대한 신고의 수치 요건 ‘15일 이내’. -/
abbrev bound43p2 (days : Nat) : Prop := days ≤ 15

/-- 제53조제1항. 급여의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem53p1
    (item1 : Prop) -- 고의 또는 중대한 과실로 인한 범죄행위에 그 원인이 있거나 고의로 사고를 일으킨 경우
    (item2 : Prop) -- 고의 또는 중대한 과실로 공단이나 요양기관의 요양에 관한 지시에 따르지 아니한 경우
    (item3 : Prop) -- 고의 또는 중대한 과실로 제55조에 따른 문서와 그 밖의 물건의 제출을 거부하거나 질문 또는 진단을 기피한 경우
    (item4 : Prop) -- 업무 또는 공무로 생긴 질병ㆍ부상ㆍ재해로 다른 법령에 따른 보험급여나 보상(報償) 또는 보상(補償)을 받게 되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제5항. 급여의 제한의 수치 요건 ‘1회 이상’. -/
abbrev bound53p5n1 (times : Nat) : Prop := times ≥ 1

/-- 제53조제5항. 급여의 제한의 수치 요건 ‘5회 미만’. -/
abbrev bound53p5n2 (times : Nat) : Prop := times < 5

/-- 제53조제6항. 급여의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem53p6
    (item1 : Prop) -- 공단이 급여제한기간에 보험급여를 받은 사실이 있음을 가입자에게 통지한 날부터 2개월이 지난 날이 속한 달의 납부기한 이내에 체납된 보험료를 완납한 경우
    (item2 : Prop) -- 공단이 급여제한기간에 보험급여를 받은 사실이 있음을 가입자에게 통지한 날부터 2개월이 지난 날이 속한 달의 납부기한 이내에 제82조에 따라 분할납부 승인을 받은 체납보험료를 1회 이상 낸 경우. 다만, 제82조에 따른 분할납부 승인을 받은 사람이 정당한 사유 없이 5회 이상 그 승인된 보험료를 내지 아니한 경우에는 그러하지 아니하다.
    : Prop :=
  item1 ∨ item2

/-- 제54조. 급여의 정지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem54
    (item2 : Prop) -- 국외에 체류하는 경우
    (item3 : Prop) -- 제6조제2항제2호에 해당하게 된 경우
    (item4 : Prop) -- 교도소, 그 밖에 이에 준하는 시설에 수용되어 있는 경우
    : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제57조제2항. 부당이득의 징수 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem57p2
    (item1 : Prop) -- 「의료법」 제33조제2항을 위반하여 의료기관을 개설할 수 없는 자가 의료인의 면허나 의료법인 등의 명의를 대여받아 개설ㆍ운영하는 의료기관
    (item2 : Prop) -- 「약사법」 제20조제1항을 위반하여 약국을 개설할 수 없는 자가 약사 등의 면허를 대여받아 개설ㆍ운영하는 약국
    (item3 : Prop) -- 「의료법」 제4조제2항 또는 제33조제8항ㆍ제10항을 위반하여 개설ㆍ운영하는 의료기관
    (item4 : Prop) -- 「약사법」 제21조제1항을 위반하여 개설ㆍ운영하는 약국
    (item5 : Prop) -- 「약사법」 제6조제3항ㆍ제4항을 위반하여 면허를 대여받아 개설ㆍ운영하는 약국
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제2항. 진료심사평가위원회의 수치 요건 ‘90명 이내’. -/
abbrev bound66p2 (persons : Nat) : Prop := persons ≤ 90

/-- 제66조제5항. 진료심사평가위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem66p5
    (item1 : Prop) -- 신체장애나 정신장애로 직무를 수행할 수 없다고 인정되는 경우
    (item2 : Prop) -- 직무상 의무를 위반하거나 직무를 게을리한 경우
    (item3 : Prop) -- 고의나 중대한 과실로 심사평가원에 손실이 생기게 한 경우
    (item4 : Prop) -- 직무 여부와 관계없이 품위를 손상하는 행위를 한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제1항. 기준금액 초과 시 보수 외 소득월액의 평가 전 산식. -/
def additionalMonthlyIncome (annual threshold : Rat) : Option Rat :=
  if annual > threshold then some ((annual - threshold) / 12) else none

/-- 제71조제2항. 지역가입자 소득월액의 평가 전 산식. -/
def regionalMonthlyIncome (annual : Rat) : Rat := annual / 12

/-- 제72조제1항. 재산보험료부과점수 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem72p1
    (item1 : Prop) -- 「금융실명거래 및 비밀보장에 관한 법률」 제2조제1호에 따른 금융회사등(이하 "금융회사등"이라 한다)으로부터 받은 대출
    (item2 : Prop) -- 「주택도시기금법」에 따른 주택도시기금을 재원으로 하는 대출 등 보건복지부장관이 정하여 고시하는 대출
    : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 직장가입자의 보험료율과 심의. -/
abbrev employeeRate (rate : Rat) (deliberated : Prop) : Prop := rate ≤ 80 / 1000 ∧ deliberated

/-- 제74조제1항. 보험료의 면제의 수치 요건 ‘1개월 이상’. -/
abbrev bound74p1 (months : Nat) : Prop := months ≥ 1

/-- 제74조제3항. 보험료의 면제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem74p3
    (item1 : Prop) -- 급여정지 사유가 매월 1일에 없어진 경우
    (item2 : Prop) -- 제54조제2호에 해당하는 가입자 또는 그 피부양자가 국내에 입국하여 입국일이 속하는 달에 보험급여를 받고 그 달에 출국하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제75조제1항. 보험료의 경감 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem75p1
    (item1 : Prop) -- 섬ㆍ벽지(僻地)ㆍ농어촌 등 대통령령으로 정하는 지역에 거주하는 사람
    (item2 : Prop) -- 65세 이상인 사람
    (item3 : Prop) -- 「장애인복지법」에 따라 등록한 장애인
    (item4 : Prop) -- 「국가유공자 등 예우 및 지원에 관한 법률」 제4조제1항제4호, 제6호, 제12호, 제15호 및 제17호에 따른 국가유공자
    (item5 : Prop) -- 휴직자
    (item6 : Prop) -- 그 밖에 생활이 어렵거나 천재지변 등의 사유로 보험료를 경감할 필요가 있다고 보건복지부장관이 정하여 고시하는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제75조제2항. 보험료의 경감 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem75p2
    (item1 : Prop) -- 제81조의6제1항에 따라 보험료의 납입 고지 또는 독촉을 전자문서로 받는 경우
    (item2 : Prop) -- 보험료를 계좌 또는 신용카드 자동이체의 방법으로 내는 경우
    : Prop :=
  item1 ∨ item2

/-- 제78조의2제1항. 직장가입자 자격이 없는 사람을 거짓 신고한 경우의 가산금 산식.
제1호와 제2호의 차액에 대한 40%를 반올림 없이 대조한다. -/
abbrev surcharge (regional assessed amount : Nat) : Prop :=
  assessed ≤ regional ∧ 100 * amount = 40 * (regional - assessed)

/-- 제78조의2제2항. 대통령령에서 정한 경우의 가산금 징수 생략 권한. -/
abbrev waiver (prescribedCase mayForgoCollection : Prop) : Prop :=
  prescribedCase → mayForgoCollection

/-- 제79조제4항. 보험료등의 납입 고지의 수치 요건 ‘2명 이상’. -/
abbrev bound79p4n1 (persons : Nat) : Prop := persons ≥ 2

/-- 제79조제4항. 보험료등의 납입 고지의 수치 요건 ‘2명 이상’. -/
abbrev bound79p4n2 (persons : Nat) : Prop := persons ≥ 2

/-- 제81조제1항. 보험료등의 독촉 및 체납처분의 수치 요건 ‘2명 이상’. -/
abbrev bound81p1n1 (persons : Nat) : Prop := persons ≥ 2

/-- 제81조제1항. 보험료등의 독촉 및 체납처분의 수치 요건 ‘2명 이상’. -/
abbrev bound81p1n2 (persons : Nat) : Prop := persons ≥ 2

/-- 제81조제2항. 보험료등의 독촉 및 체납처분의 수치 요건 ‘10일 이상’. -/
abbrev bound81p2n1 (days : Nat) : Prop := days ≥ 10

/-- 제81조제2항. 보험료등의 독촉 및 체납처분의 수치 요건 ‘15일 이내’. -/
abbrev bound81p2n2 (days : Nat) : Prop := days ≤ 15

/-- 제81조의2제1항. 부당이득 징수금의 압류 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems81a2p1
    (item1 : Prop) -- 「의료법」 제33조제2항 또는 「약사법」 제20조제1항을 위반하였다는 사실로 기소된 경우
    (item2 : Prop) -- 요양기관 또는 요양기관을 개설한 자에게 강제집행, 국세 강제징수 등 대통령령으로 정하는 사유가 있어 그 재산을 압류할 필요가 있는 경우
    : Prop :=
  item1 ∧ item2

/-- 제81조의2제3항. 부당이득 징수금의 압류 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem81a2p3
    (item1 : Prop) -- 제2항에 따른 통지를 받은 자가 제57조제1항에 따른 징수금에 상당하는 다른 재산을 담보로 제공하고 압류 해제를 요구하는 경우
    (item2 : Prop) -- 법원의 무죄 판결이 확정되는 등 대통령령으로 정하는 사유로 해당 요양기관이 「의료법」 제33조제2항 또는 「약사법」 제20조제1항을 위반한 혐의가 입증되지 아니한 경우
    : Prop :=
  item1 ∨ item2

/-- 제81조의3제1항. 체납 또는 결손처분 자료의 제공 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem81a3p1
    (item1 : Prop) -- 이 법에 따른 납부기한의 다음 날부터 1년이 지난 보험료 및 그에 따른 연체금과 체납처분비의 총액이 500만원 이상인 자
    (item2 : Prop) -- 이 법에 따른 납부기한의 다음 날부터 1년이 지난 부당이득금 및 그에 따른 연체금과 체납처분비의 총액이 1억원 이상인 자
    (item3 : Prop) -- 제84조에 따라 결손처분한 금액의 총액이 500만원 이상인 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제1항. 체납보험료의 분할납부의 수치 요건 ‘3회 이상’. -/
abbrev bound82p1 (times : Nat) : Prop := times ≥ 3

/-- 제82조제2항. 체납보험료의 분할납부의 수치 요건 ‘3회 이상’. -/
abbrev bound82p2 (times : Nat) : Prop := times ≥ 3

/-- 제82조제3항. 체납보험료의 분할납부의 수치 요건 ‘5회 미만’. -/
abbrev bound82p3 (times : Nat) : Prop := times < 5

/-- 제84조제1항. 결손처분 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem84p1
    (item1 : Prop) -- 체납처분이 끝나고 체납액에 충당될 배분금액이 그 체납액에 미치지 못하는 경우
    (item2 : Prop) -- 해당 권리에 대한 소멸시효가 완성된 경우
    (item3 : Prop) -- 그 밖에 징수할 가능성이 없다고 인정되는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제3항. 이의신청의 수치 요건 ‘90일 이내’. -/
abbrev bound87p3 (days : Nat) : Prop := days ≤ 90

/-- 제87조제4항. 이의신청의 수치 요건 ‘30일 이내’. -/
abbrev bound87p4 (days : Nat) : Prop := days ≤ 30

/-- 제89조제2항. 건강보험분쟁조정위원회의 수치 요건 ‘60명 이내’. -/
abbrev bound89p2 (persons : Nat) : Prop := persons ≤ 60

/-- 제91조제2항. 시효 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem91p2
    (item1 : Prop) -- 보험료의 고지 또는 독촉
    (item2 : Prop) -- 보험급여 또는 보험급여 비용의 청구
    : Prop :=
  item1 ∨ item2

/-- 제98조제1항. 업무정지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem98p1
    (item1 : Prop) -- 속임수나 그 밖의 부당한 방법으로 보험자ㆍ가입자 및 피부양자에게 요양급여비용을 부담하게 한 경우
    (item2 : Prop) -- 제97조제2항에 따른 명령에 위반하거나 거짓 보고를 하거나 거짓 서류를 제출하거나, 소속 공무원의 검사 또는 질문을 거부ㆍ방해 또는 기피한 경우
    (item3 : Prop) -- 정당한 사유 없이 요양기관이 제41조의3제1항에 따른 결정을 신청하지 아니하고 속임수나 그 밖의 부당한 방법으로 행위ㆍ치료재료를 가입자 또는 피부양자에게 실시 또는 사용하고 비용을 부담시킨 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제2항. 과징금 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem99p2
    (item1 : Prop) -- 환자 진료에 불편을 초래하는 등 공공복리에 지장을 줄 것으로 예상되는 때: 해당 약제에 대한 요양급여비용 총액의 100분의 200을 넘지 아니하는 범위
    (item2 : Prop) -- 국민 건강에 심각한 위험을 초래할 것이 예상되는 등 특별한 사유가 있다고 인정되는 때: 해당 약제에 대한 요양급여비용 총액의 100분의 60을 넘지 아니하는 범위
    : Prop :=
  item1 ∨ item2

/-- 제100조제1항. 위반사실의 공표 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem100p1
    (item1 : Prop) -- 거짓으로 청구한 금액이 1천 500만원 이상인 경우
    (item2 : Prop) -- 요양급여비용 총액 중 거짓으로 청구한 금액의 비율이 100분의 20 이상인 경우
    : Prop :=
  item1 ∨ item2

/-- 제101조의2제1항. 약제에 대한 쟁송 시 손실상당액의 징수 및 지급 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems101a2p1
    (item1 : Prop) -- 행정심판위원회 또는 법원이 집행정지 결정을 한 경우
    (item2 : Prop) -- 행정심판이나 행정소송에 대한 각하 또는 기각(일부 기각을 포함한다) 재결 또는 판결이 확정되거나 청구취하 또는 소취하로 심판 또는 소송이 종결된 경우
    : Prop :=
  item1 ∧ item2

/-- 제101조의2제2항. 약제에 대한 쟁송 시 손실상당액의 징수 및 지급 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems101a2p2
    (item1 : Prop) -- 행정심판위원회 또는 법원의 집행정지 결정이 없거나 집행정지 결정이 취소된 경우
    (item2 : Prop) -- 행정심판이나 행정소송에 대한 인용(일부 인용을 포함한다) 재결 또는 판결이 확정된 경우
    : Prop :=
  item1 ∧ item2

/-- 제104조제1항. 포상금 등의 지급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem104p1
    (item1 : Prop) -- 속임수나 그 밖의 부당한 방법으로 보험급여를 받은 사람
    (item2 : Prop) -- 속임수나 그 밖의 부당한 방법으로 다른 사람이 보험급여를 받도록 한 자
    (item3 : Prop) -- 속임수나 그 밖의 부당한 방법으로 보험급여 비용을 받은 요양기관 또는 보험급여를 받은 준요양기관 및 보조기기 판매업자
    (item4 : Prop) -- 제57조에 따라 징수금을 납부하여야 하는 자의 은닉재산
    (item5 : Prop) -- 제78조의2제1항에 따른 직장가입자 자격이 없는 사람을 거짓으로 신고한 사용자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제104조제3항. 포상금 등의 지급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem104p3
    (item1 : Prop) -- 「민법」 제406조 등 관계 법령에 따라 사해행위(詐害行爲) 취소소송의 대상이 되어 있는 재산
    (item2 : Prop) -- 공단이 은닉사실을 알고 조사 또는 강제징수 절차에 착수한 재산
    (item3 : Prop) -- 그 밖에 은닉재산 신고를 받을 필요가 없다고 인정되어 대통령령으로 정하는 재산
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제109조제2항. 외국인 등에 대한 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem109p2
    (item1 : Prop) -- 「주민등록법」 제6조제1항제3호에 따라 등록한 사람
    (item2 : Prop) -- 「재외동포의 출입국과 법적 지위에 관한 법률」 제6조에 따라 국내거소신고를 한 사람
    (item3 : Prop) -- 「출입국관리법」 제31조에 따라 외국인등록을 한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제109조제3항. 외국인 등에 대한 특례 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems109p3
    (item1 : Prop) -- 보건복지부령으로 정하는 기간 동안 국내에 거주하였거나 해당 기간 동안 국내에 지속적으로 거주할 것으로 예상할 수 있는 사유로서 보건복지부령으로 정하는 사유에 해당될 것
    (item2 : Prop) -- 다음 각 목의 어느 하나에 해당할 것
    : Prop :=
  item1 ∧ item2

/-- 제109조제4항. 외국인 등에 대한 특례 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems109p4
    (item1 : Prop) -- 직장가입자와의 관계가 제5조제2항 각 호의 어느 하나에 해당할 것
    (item2 : Prop) -- 제5조제3항에 따른 피부양자 자격의 인정 기준에 해당할 것
    (item3 : Prop) -- 국내 거주기간 또는 거주사유가 제3항제1호에 따른 기준에 해당할 것. 다만, 직장가입자의 배우자 및 19세 미만 자녀(배우자의 자녀를 포함한다)에 대해서는 그러하지 아니하다.
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제110조제1항. 실업자에 대한 특례의 수치 요건 ‘1년 이상’. -/
abbrev bound110p1 (years : Nat) : Prop := years ≥ 1

/-- 제115조제1항. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound115p1 (years : Nat) : Prop := years ≤ 5

/-- 제115조제2항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem115p2
    (item1 : Prop) -- 대행청구단체의 종사자로서 거짓이나 그 밖의 부정한 방법으로 요양급여비용을 청구한 자
    (item2 : Prop) -- 제102조제2호를 위반하여 업무를 수행하면서 알게 된 정보를 누설하거나 직무상 목적 외의 용도로 이용 또는 제3자에게 제공한 자
    : Prop :=
  item1 ∨ item2

/-- 제115조제2항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound115p2 (years : Nat) : Prop := years ≤ 3

/-- 제115조제3항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound115p3 (years : Nat) : Prop := years ≤ 3

/-- 제115조제4항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound115p4 (years : Nat) : Prop := years ≤ 2

/-- 제115조제5항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem115p5
    (item1 : Prop) -- 제42조의2제1항 및 제3항을 위반하여 선별급여를 제공한 요양기관의 개설자
    (item2 : Prop) -- 제47조제7항을 위반하여 대행청구단체가 아닌 자로 하여금 대행하게 한 자
    (item3 : Prop) -- 제93조를 위반한 사용자
    (item4 : Prop) -- 제98조제2항을 위반한 요양기관의 개설자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제115조제5항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound115p5 (years : Nat) : Prop := years ≤ 1

/-- 제119조제3항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem119p3
    (item1 : Prop) -- 제7조를 위반하여 신고를 하지 아니하거나 거짓으로 신고한 사용자
    (item2 : Prop) -- 정당한 사유 없이 제94조제1항을 위반하여 신고ㆍ서류제출을 하지 아니하거나 거짓으로 신고ㆍ서류제출을 한 자
    (item3 : Prop) -- 정당한 사유 없이 제97조제1항, 제3항, 제4항, 제5항을 위반하여 보고ㆍ서류제출을 하지 아니하거나 거짓으로 보고ㆍ서류제출을 한 자
    (item4 : Prop) -- 제98조제4항을 위반하여 행정처분을 받은 사실 또는 행정처분절차가 진행 중인 사실을 지체 없이 알리지 아니한 자
    (item5 : Prop) -- 정당한 사유 없이 제101조제2항을 위반하여 서류를 제출하지 아니하거나 거짓으로 제출한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제119조제4항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem119p4
    (item3 : Prop) -- 제12조제4항을 위반하여 정당한 사유 없이 건강보험증이나 신분증명서로 가입자 또는 피부양자의 본인 여부 및 그 자격을 확인하지 아니하고 요양급여를 실시한 자
    (item4 : Prop) -- 제96조의4를 위반하여 서류를 보존하지 아니한 자
    (item5 : Prop) -- 제103조에 따른 명령을 위반한 자
    (item6 : Prop) -- 제105조를 위반한 자
    : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item6

end KoreanLaw.HealthInsurance
