import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 감사원법 -/

namespace KoreanLaw.BoardOfAudit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .boardOfAudit :=
  ⟨"소위원회", "제12조의2제1항", .optional, "감사위원회의에는 분과위원회 및 소위원회를 둘 수 있다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .boardOfAudit :=
  ⟨"분과위원회", "제12조의2제1항", .optional, "감사위원회의에는 분과위원회 및 소위원회를 둘 수 있다."⟩

/-- 제17조의2제2항. 정의 선언. -/
def «정의».«고위감사공무원단» : LegalTerm .boardOfAudit :=
  ⟨"고위감사공무원단", "제17조의2제2항", "\"고위감사공무원단\"이란 다음 각 호의 군(群)을 말한다.\n1. 직무의 곤란성과 책임도가 높은 감사원 사무차장ㆍ감사교육원장ㆍ감사연구원장ㆍ실장ㆍ국장\n2. 제1호에 상당하는 보좌기관\n3. 감사원규칙으로 고위감사공무원단에 속하는 공무원으로 임명하도록 정한 직위에 임용되어 재직 중이거나 파견ㆍ휴직 등으로 인사관리되고 있는 일반직공무원ㆍ별정직공무원"⟩

/-- 제17조의3제5항. 설치 선언. -/
def «설치».«고위감사공무원단 적격심사위원회» : Institution .boardOfAudit :=
  ⟨"고위감사공무원단 적격심사위원회", "제17조의3제5항", .required, "적격심사를 위하여 감사원에 고위감사공무원단 적격심사위원회를 둔다."⟩

/-- 제18조의2제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .boardOfAudit :=
  ⟨"징계위원회", "제18조의2제1항", .required, "감사원 소속 직원의 징계처분을 의결하기 위하여 감사원에 징계위원회를 두되, 징계위원회의 구성, 종류, 권한, 심의절차, 그 밖에 필요한 사항은 감사원규칙으로 정한다."⟩

/-- 제19조의2제1항. 설치 선언. -/
def «설치».«감사교육원» : Institution .boardOfAudit :=
  ⟨"감사교육원", "제19조의2제1항", .required, "감사원 소속 직원 및 이 법에 따른 감사대상 기관의 감사 또는 회계업무 종사자에 대한 교육을 위하여 감사원에 감사교육원을 둔다."⟩

/-- 제19조의4제1항. 설치 선언. -/
def «설치».«감사연구원» : Institution .boardOfAudit :=
  ⟨"감사연구원", "제19조의4제1항", .required, "감사대상 기관의 주요 정책ㆍ사업ㆍ기관운영 등의 회계검사, 성과감사 및 직무감찰과 관련된 감사제도 및 방법 등을 연구하고 개발하기 위하여 감사원에 감사연구원을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 원장 중 ‘2명 이상’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조. 임용자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1호. 임용자격 중 ‘8년 이상’. -/
abbrev bound7i1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제7조제2호. 임용자격 중 ‘10년 이상’. -/
abbrev bound7i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제3호. 임용자격 중 ‘8년 이상’. -/
abbrev bound7i3 (years : Nat) : Prop :=
  years ≥ 8

/-- 제7조제4호. 임용자격 중 ‘20년 이상’. -/
abbrev bound7i4 (years : Nat) : Prop :=
  years ≥ 20

/-- 제7조제4호. 임용자격 중 ‘5년 이상’. -/
abbrev bound7i4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제1항. 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 겸직 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의2제1항. 개방형 직위 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의3제1항. 적격심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의3제1항제2호. 적격심사 중 ‘2년 이상’. -/
abbrev bound17s3p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제17조의3제2항. 적격심사 중 ‘6개월 이내’. -/
abbrev bound17s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의3제6항. 적격심사 중 ‘5명 이상’. -/
abbrev bound17s3p6 (people : Nat) : Prop :=
  people ≥ 5

/-- 제22조제1항제3호. 필요적 검사사항 중 ‘2분의 1 이상’. -/
abbrev ratio22p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제24조제4항. 감찰 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 범죄 및 망실·훼손 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 변상책임의 판정 등 중 ‘20일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제31조제4항. 변상책임의 판정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제2항. 징계 요구 등 중 ‘10일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제32조제2항. 징계 요구 등 중 ‘15일 이내’. -/
abbrev bound32p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조제3항. 징계 요구 등 중 ‘1개월 이내’. -/
abbrev bound32p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제4항. 징계 요구 등 중 ‘1개월 이내’. -/
abbrev bound32p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제5항. 징계 요구 등 중 ‘15일 이내’. -/
abbrev bound32p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조제6항. 징계 요구 등 중 ‘1개월 이내’. -/
abbrev bound32p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조의2제2항. 징계·문책 사유의 시효 정지 등 중 ‘10일 이내’. -/
abbrev bound32s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제32조의2제3항. 징계·문책 사유의 시효 정지 등 중 ‘1개월 미만’. -/
abbrev bound32s2p3 (months : Nat) : Prop :=
  months < 1

/-- 제34조의2제1항. 권고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 재심의 청구 중 ‘3개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제2항. 재심의 청구 중 ‘1개월 이내’. -/
abbrev bound36p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제38조제3항. 재심의 청구의 처리 중 ‘2개월 이내’. -/
abbrev bound38p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제39조제1항. 직권 재심의 중 ‘2년 이내’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제3항. 심사의 청구 중 ‘1개월 이내’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제44조제1항. 제척기간 중 ‘90일 이내’. -/
abbrev bound44p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제44조제1항. 제척기간 중 ‘180일 이내’. -/
abbrev bound44p1n2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제46조제3항. 심사청구에 대한 결정 중 ‘3개월 이내’. -/
abbrev bound46p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제4항. 심사청구에 대한 결정 중 ‘7일 이내’. -/
abbrev bound46p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제46조의2. 행정소송과의 관계 중 ‘90일 이내’. -/
abbrev bound46s2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제51조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.BoardOfAudit
