import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상가건물 임대차보호법 -/

namespace KoreanLaw.CommercialLease

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조의3제1항. 정의 선언. -/
def «정의».«권리금» : LegalTerm .commercialLease :=
  ⟨"권리금", "제10조의3제1항", "권리금이란 임대차 목적물인 상가건물에서 영업을 하는 자 또는 영업을 하려는 자가 영업시설ㆍ비품, 거래처, 신용, 영업상의 노하우, 상가건물의 위치에 따른 영업상의 이점 등 유형ㆍ무형의 재산적 가치의 양도 또는 이용대가로서 임대인, 임차인에게 보증금과 차임 이외에 지급하는 금전 등의 대가를 말한다."⟩

/-- 제10조의3제2항. 정의 선언. -/
def «정의».«권리금 계약» : LegalTerm .commercialLease :=
  ⟨"권리금 계약", "제10조의3제2항", "권리금 계약이란 신규임차인이 되려는 자가 임차인에게 권리금을 지급하기로 하는 계약을 말한다."⟩

/-- 제14조의2제1항. 설치 선언. -/
def «설치».«상가건물임대차위원회» : Institution .commercialLease :=
  ⟨"상가건물임대차위원회", "제14조의2제1항", .required, "상가건물 임대차에 관한 다음 각 호의 사항을 심의하기 위하여 법무부에 상가건물임대차위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 제2조제1항 단서에 따른 보증금액\n2. 제14조에 따라 우선변제를 받을 임차인 및 보증금 중 일정액의 범위와 기준"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«상가건물임대차분쟁조정위원회» : Institution .commercialLease :=
  ⟨"상가건물임대차분쟁조정위원회", "제20조제1항", .required, "이 법의 적용을 받는 상가건물 임대차와 관련된 분쟁을 심의ㆍ조정하기 위하여 대통령령으로 정하는 바에 따라 「법률구조법」 제8조에 따른 대한법률구조공단의 지부, 「한국토지주택공사법」에 따른 한국토지주택공사의 지사 또는 사무소 및 「한국감정원법」에 따른 한국감정원의 지사 또는 사무소에 상가건물임대차분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도는 그 지방자치단체의 실정을 고려하여 조정위원회를 둘 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«조정위원회» : Institution .commercialLease :=
  ⟨"조정위원회", "제20조제1항", .optional, "이 법의 적용을 받는 상가건물 임대차와 관련된 분쟁을 심의ㆍ조정하기 위하여 대통령령으로 정하는 바에 따라 「법률구조법」 제8조에 따른 대한법률구조공단의 지부, 「한국토지주택공사법」에 따른 한국토지주택공사의 지사 또는 사무소 및 「한국감정원법」에 따른 한국감정원의 지사 또는 사무소에 상가건물임대차분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도는 그 지방자치단체의 실정을 고려하여 조정위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 건물 인도와 사업자등록 신청을 모두 마친 다음 날부터의 대항력. -/
abbrev opposable (delivered businessRegistrationApplied : Prop) (elapsedDays : Nat) : Prop :=
  delivered ∧ businessRegistrationApplied ∧ 1 ≤ elapsedDays

/-- 제9조제1항. 약정 기간이 없거나 1년 미만인 경우와 임차인의 단기 약정 주장. -/
def termMonths (agreed : Option Nat) (tenantInvokesShortTerm : Bool) : Nat :=
  match agreed with
  | none => 12
  | some months => if tenantInvokesShortTerm then months else max 12 months

/-- 제9조제2항. 종료 후 보증금을 돌려받을 때까지의 임대차 관계 존속. -/
abbrev continuation (ended depositReturned continues : Prop) : Prop :=
  ended ∧ ¬depositReturned → continues

/-- 제15조. 이 법이 적용되는 경우 임차인에게 불리한 위반 약정의 효력 배제. -/
abbrev ineffectiveTerm (violatesAct adverseToTenant : Prop) := violatesAct ∧ adverseToTenant

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제6항. 보증금의 회수 중 ‘7일 이내’. -/
abbrev bound5p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조제8항. 보증금의 회수 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 임대차기간 등 중 ‘1년 미만’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years < 1

/-- 제9조제1항. 임대차기간 등 중 ‘1년 미만’. -/
abbrev bound9p1n2 (years : Nat) : Prop :=
  years < 1

/-- 제10조의4제1항. 권리금 회수기회 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제2항. 권리금 회수기회 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제4항. 권리금 회수기회 보호 등 중 ‘3년 이내’. -/
abbrev bound10s4p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조의5. 권리금 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 차임 등의 증감청구권 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의2제1항. 폐업으로 인한 임차인의 해지권 중 ‘3개월 이상’. -/
abbrev bound11s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조의2제2항. 상가건물임대차위원회 중 ‘10명 이상 15명 이하’. -/
abbrev bound14s2p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제14조의2제4항. 상가건물임대차위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조의2제4항. 상가건물임대차위원회 중 ‘1명 이상’. -/
abbrev bound14s2p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조의2제4항. 상가건물임대차위원회 중 ‘2분의 1 이상’. -/
abbrev ratio14s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제14조의2제4항제1호. 상가건물임대차위원회 중 ‘5년 이상’. -/
abbrev bound14s2p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조의2제4항제2호. 상가건물임대차위원회 중 ‘5년 이상’. -/
abbrev bound14s2p4i2 (years : Nat) : Prop :=
  years ≥ 5

end KoreanLaw.CommercialLease
