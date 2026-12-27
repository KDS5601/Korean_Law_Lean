import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주택임대차보호법 -/

namespace KoreanLaw.HousingLease

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조의2제1항. 설치 선언. -/
def «설치».«주택임대차위원회» : Institution .housingLease :=
  ⟨"주택임대차위원회", "제8조의2제1항", .required, "제8조에 따라 우선변제를 받을 임차인 및 보증금 중 일정액의 범위와 기준을 심의하기 위하여 법무부에 주택임대차위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«주택임대차분쟁조정위원회» : Institution .housingLease :=
  ⟨"주택임대차분쟁조정위원회", "제14조제1항", .required, "이 법의 적용을 받는 주택임대차와 관련된 분쟁을 심의ㆍ조정하기 위하여 대통령령으로 정하는 바에 따라 「법률구조법」 제8조에 따른 대한법률구조공단(이하 \"공단\"이라 한다)의 지부, 「한국토지주택공사법」에 따른 한국토지주택공사(이하 \"공사\"라 한다)의 지사 또는 사무소 및 「한국감정원법」에 따른 한국감정원(이하 \"감정원\"이라 한다)의 지사 또는 사무소에 주택임대차분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)는 그 지방자치단체의 실정을 고려하여 조정위원회를 둘 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«조정위원회» : Institution .housingLease :=
  ⟨"조정위원회", "제14조제1항", .optional, "이 법의 적용을 받는 주택임대차와 관련된 분쟁을 심의ㆍ조정하기 위하여 대통령령으로 정하는 바에 따라 「법률구조법」 제8조에 따른 대한법률구조공단(이하 \"공단\"이라 한다)의 지부, 「한국토지주택공사법」에 따른 한국토지주택공사(이하 \"공사\"라 한다)의 지사 또는 사무소 및 「한국감정원법」에 따른 한국감정원(이하 \"감정원\"이라 한다)의 지사 또는 사무소에 주택임대차분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)는 그 지방자치단체의 실정을 고려하여 조정위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 인도와 주민등록(전입신고 포함)을 모두 마친 다음 날부터의 대항력. -/
abbrev opposable (delivered registered moveReported : Prop) (daysSinceCompletion : Nat) : Prop :=
  delivered ∧ (registered ∨ moveReported) ∧ 1 ≤ daysSinceCompletion

/-- 제3조의2제2항. 경매ㆍ공매에서 우선변제권을 갖기 위한 대항요건과 확정일자. -/
abbrev priority (opposability fixedDate auction publicSale : Prop) : Prop :=
  opposability ∧ fixedDate ∧ (auction ∨ publicSale)

/-- 제4조제1항. 약정한 개월 수가 없거나 24개월 미만일 때 임차인의 단기 약정 주장 반영. -/
def termMonths (agreed : Option Nat) (tenantInvokesShortTerm : Bool) : Nat :=
  match agreed with
  | none => 24
  | some months => if tenantInvokesShortTerm then months else max 24 months

/-- 제4조제2항. 기간이 끝나도 보증금을 반환받기 전까지 존속하는 임대차관계. -/
abbrev continuation (expired returned stillInForce : Prop) : Prop :=
  expired ∧ ¬returned → stillInForce

/-- 제6조의2제2항. 묵시적으로 갱신된 계약의 해지 통지 수령 후 3개월 경과. -/
abbrev termination (implicitlyRenewed noticeReceived : Prop) (elapsedMonths : Nat) : Prop :=
  implicitlyRenewed ∧ noticeReceived ∧ 3 ≤ elapsedMonths

/-- 제10조. 이 법을 위반한 약정 중 임차인에게 불리한 약정의 효력 배제. -/
abbrev ineffectiveTerm (violatesAct adverseToTenant : Prop) := violatesAct ∧ adverseToTenant

/-- 제11조. 일시사용 목적이 명백하면 이 법을 적용하지 않는다. -/
abbrev temporaryUse (clearlyTemporary actApplies : Prop) := clearlyTemporary → ¬actApplies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제6항. 보증금의 회수 중 ‘7일 이내’. -/
abbrev bound3s2p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의2제8항. 보증금의 회수 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 임대차기간 등 중 ‘2년 미만’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years < 2

/-- 제4조제1항. 임대차기간 등 중 ‘2년 미만’. -/
abbrev bound4p1n2 (years : Nat) : Prop :=
  years < 2

/-- 제7조제1항. 차임 등의 증감청구권 중 ‘1년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조의2제2항. 주택임대차위원회 중 ‘9명 이상 15명 이하’. -/
abbrev bound8s2p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제8조의2제4항. 주택임대차위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조의2제4항. 주택임대차위원회 중 ‘1명 이상’. -/
abbrev bound8s2p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제8조의2제4항. 주택임대차위원회 중 ‘2분의 1 이상’. -/
abbrev ratio8s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제8조의2제4항제1호. 주택임대차위원회 중 ‘5년 이상’. -/
abbrev bound8s2p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조의2제4항제2호. 주택임대차위원회 중 ‘5년 이상’. -/
abbrev bound8s2p4i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제3항. 주택 임차권의 승계 중 ‘1개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 조정위원회의 구성 및 운영 중 ‘5명 이상 30명 이하’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 30

/-- 제16조제3항. 조정위원회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제3항. 조정위원회의 구성 및 운영 중 ‘1명 이상’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제16조제3항. 조정위원회의 구성 및 운영 중 ‘5분의 2 이상’. -/
abbrev ratio16p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 2 * base

/-- 제16조제3항제2호. 조정위원회의 구성 및 운영 중 ‘6년 이상’. -/
abbrev bound16p3i2 (years : Nat) : Prop :=
  years ≥ 6

/-- 제16조제3항제3호. 조정위원회의 구성 및 운영 중 ‘6년 이상’. -/
abbrev bound16p3i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제16조제3항제4호. 조정위원회의 구성 및 운영 중 ‘6년 이상’. -/
abbrev bound16p3i4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제16조제8항. 조정위원회의 구성 및 운영 중 ‘1명 이상’. -/
abbrev bound16p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제16조제8항. 조정위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p8 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조제2항. 조정부의 구성 및 운영 중 ‘1명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제17조제4항. 조정부의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes17p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제19조제2항. 조정위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 조정위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제3항제6호. 조정의 신청 등 중 ‘2회 이상’. -/
abbrev bound21p3i6 (times : Nat) : Prop :=
  times ≥ 2

/-- 제23조제1항. 처리기간 중 ‘60일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제26조제2항. 조정의 성립 중 ‘14일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 14

end KoreanLaw.HousingLease
