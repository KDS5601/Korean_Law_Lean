import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민영교도소 등의 설치ㆍ운영에 관한 법률 -/

namespace KoreanLaw.PrivatePrisons

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교정업무» : LegalTerm .privatePrisons :=
  ⟨"교정업무", "제2조제1호", "“교정업무(矯正業務)”란 「형의 집행 및 수용자의 처우에 관한 법률」 제2조제4호에 따른 수용자(이하 “수용자”라 한다)의 수용ㆍ관리, 교정(矯正)ㆍ교화(敎化), 직업교육, 교도작업(矯導作業), 분류ㆍ처우, 그 밖에 「형의 집행 및 수용자의 처우에 관한 법률」에서 정하는 업무를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수탁자» : LegalTerm .privatePrisons :=
  ⟨"수탁자", "제2조제2호", "“수탁자(受託者)”란 제3조에 따라 교정업무를 위탁받기로 선정된 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교정법인» : LegalTerm .privatePrisons :=
  ⟨"교정법인", "제2조제3호", "“교정법인”이란 법무부장관으로부터 교정업무를 포괄적으로 위탁받아 교도소ㆍ소년교도소 또는 구치소 및 그 지소(이하 “교도소등”이라 한다)를 설치ㆍ운영하는 법인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«민영교도소등» : LegalTerm .privatePrisons :=
  ⟨"민영교도소등", "제2조제4호", "“민영교도소등”이란 교정법인이 운영하는 교도소등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제33조제1항. 법무부장관의 민영교도소·관련 교정법인 지도감독과 필요시 지시·명령 재량, 교육·교화에 관한 의견 최대 존중. -/
abbrev supervision (supervised needed ordersAllowed educationOrRehabilitation viewsRespected : Prop)
    : Prop :=
  (supervised ∧ (needed → ordersAllowed)) ∧ (educationOrRehabilitation → viewsRespected)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항제1호. 위탁계약의 체결 중 ‘10년 이상 20년 이하’. -/
abbrev bound4p4i1 (years : Nat) : Prop :=
  years ≥ 10 ∧ years ≤ 20

/-- 제4조제4항제2호. 위탁계약의 체결 중 ‘1년 이상 5년 이하’. -/
abbrev bound4p4i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제5조제1항. 위탁계약의 내용 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 위탁업무의 정지 중 ‘6개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제1항. 위탁계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 임원 중 ‘5년 이상’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제11조제3항. 임원 중 ‘5분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제11조제4항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 임원취임의 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 합병 및 해산의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 운영 경비 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 위탁업무의 감사 중 ‘1회 이상’. -/
abbrev bound35p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제35조제1항. 위탁업무의 감사 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제42조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PrivatePrisons
