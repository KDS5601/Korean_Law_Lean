import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중재법 -/

namespace KoreanLaw.Arbitration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«중재» : LegalTerm .arbitration :=
  ⟨"중재", "제3조제1호", "\"중재\"란 당사자 간의 합의로 재산권상의 분쟁 및 당사자가 화해에 의하여 해결할 수 있는 비재산권상의 분쟁을 법원의 재판에 의하지 아니하고 중재인(仲裁人)의 판정에 의하여 해결하는 절차를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«중재합의» : LegalTerm .arbitration :=
  ⟨"중재합의", "제3조제2호", "\"중재합의\"란 계약상의 분쟁인지 여부에 관계없이 일정한 법률관계에 관하여 당사자 간에 이미 발생하였거나 앞으로 발생할 수 있는 분쟁의 전부 또는 일부를 중재에 의하여 해결하도록 하는 당사자 간의 합의를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«중재판정부» : LegalTerm .arbitration :=
  ⟨"중재판정부", "제3조제3호", "\"중재판정부\"(仲裁判定部)란 중재절차를 진행하고 중재판정을 내리는 단독중재인 또는 여러 명의 중재인으로 구성되는 중재인단을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제4항. 관할법원 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p4
    (item1 : Prop) -- 중재합의에서 지정한 법원
    (item2 : Prop) -- 중재지를 관할하는 법원
    (item3 : Prop) -- 피고 소유의 재산이 있는 곳을 관할하는 법원
    (item4 : Prop) -- 피고의 주소 또는 영업소, 주소 또는 영업소를 알 수 없는 경우에는 거소, 거소도 알 수 없는 경우에는 최후로 알려진 주소 또는 영업소를 관할하는 법원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제3항. 중재합의의 방식 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8p3
    (item1 : Prop) -- 구두나 행위, 그 밖의 어떠한 수단에 의하여 이루어진 것인지 여부와 관계없이 중재합의의 내용이 기록된 경우
    (item2 : Prop) -- 전보(電報), 전신(電信), 팩스, 전자우편 또는 그 밖의 통신수단에 의하여 교환된 전자적 의사표시에 중재합의가 포함된 경우. 다만, 그 중재합의의 내용을 확인할 수 없는 경우는 제외한다.
    (item3 : Prop) -- 어느 한쪽 당사자가 당사자 간에 교환된 신청서 또는 답변서의 내용에 중재합의가 있는 것을 주장하고 상대방 당사자가 이에 대하여 다투지 아니하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 당사자 합의가 없는 경우의 중재인 수. -/
def arbitratorCount (agreed : Option Nat) : Nat := agreed.getD 3

/-- 제12조제1항. 달리 합의하지 않은 경우 국적 제한. -/
abbrev selection (differentAgreement nationalityRestriction : Prop) : Prop :=
  ¬ differentAgreement → ¬ nationalityRestriction

/-- 제12조제4항. 중재인의 선정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem12p4
    (item1 : Prop) -- 어느 한쪽 당사자가 합의된 절차에 따라 중재인을 선정하지 아니하였을 때
    (item2 : Prop) -- 양쪽 당사자 또는 중재인들이 합의된 절차에 따라 중재인을 선정하지 못하였을 때
    (item3 : Prop) -- 중재인의 선정을 위임받은 기관 또는 그 밖의 제3자가 중재인을 선정할 수 없을 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 중재인에 대한 기피절차의 수치 요건 ‘15일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop := days ≤ 15

/-- 제14조제3항. 중재인에 대한 기피절차의 수치 요건 ‘30일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop := days ≤ 30

/-- 제17조제6항. 중재판정부의 판정 권한에 관한 결정의 수치 요건 ‘30일 이내’. -/
abbrev bound17p6 (days : Nat) : Prop := days ≤ 30

/-- 제18조의2제1항. 임시적 처분의 요건 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems18a2p1
    (item1 : Prop) -- 신청인이 임시적 처분을 받지 못하는 경우 신청인에게 중재판정에 포함된 손해배상으로 적절히 보상되지 아니하는 손해가 발생할 가능성이 있고, 그러한 손해가 임시적 처분으로 인하여 상대방에게 발생할 것으로 예상되는 손해를 상당히 초과할 것
    (item2 : Prop) -- 본안에 대하여 합리적으로 인용가능성이 있을 것. 다만, 중재판정부는 본안 심리를 할 때 임시적 처분 결정 시의 인용가능성에 대한 판단에 구속되지 아니한다.
    : Prop :=
  item1 ∧ item2

/-- 제18조의8제1항. 승인 및 집행의 거부사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem18a8p1
    (item1 : Prop) -- 임시적 처분의 상대방 당사자의 이의에 따라 법원이 다음 각 목의 어느 하나에 해당한다고 인정하는 경우
    (item2 : Prop) -- 법원이 직권으로 다음 각 목의 어느 하나에 해당한다고 인정하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제19조. 당사자에 대한 대우와 변론 기회. -/
abbrev hearing (equalTreatment sufficientOpportunity : Prop) : Prop :=
  equalTreatment ∧ sufficientOpportunity

/-- 제30조. 달리 합의하지 않은 경우 3명 이상 중재판정부의 결의. -/
abbrev decision (members votes : Nat) : Prop :=
  3 ≤ members ∧ votes ≤ members ∧ majority votes members

/-- 제30조. 절차 주관 중재인의 단독 결정 사유. -/
abbrev procedure (partiesAgree allArbitratorsAuthorize : Prop) : Prop :=
  partiesAgree ∨ allArbitratorsAuthorize

/-- 제32조제1항. 중재판정의 형식과 내용의 수치 요건 ‘3명 이상’. -/
abbrev bound32p1 (persons : Nat) : Prop := persons ≥ 3

/-- 제33조제2항. 중재절차의 종료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem33p2
    (item1 : Prop) -- 신청인이 중재신청을 철회하는 경우. 다만, 피신청인이 이에 동의하지 아니하고 중재판정부가 피신청인에게 분쟁의 최종적 해결을 구할 정당한 이익이 있다고 인정하는 경우는 제외한다.
    (item2 : Prop) -- 당사자들이 중재절차를 종료하기로 합의하는 경우
    (item3 : Prop) -- 중재판정부가 중재절차를 계속 진행하는 것이 불필요하거나 불가능하다고 인정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 중재판정의 정정ㆍ해석 및 추가 판정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem34p1
    (item1 : Prop) -- 중재판정의 오산(誤算)ㆍ오기(誤記), 그 밖에 이와 유사한 오류의 정정
    (item2 : Prop) -- 당사자 간의 합의가 있는 경우에 중재판정의 일부 또는 특정 쟁점에 대한 해석
    (item3 : Prop) -- 중재절차에서 주장되었으나 중재판정에 포함되지 아니한 청구에 관한 추가 판정. 다만, 당사자 간에 다른 합의가 있는 경우는 제외한다.
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 중재판정의 정정ㆍ해석 및 추가 판정의 수치 요건 ‘30일 이내’. -/
abbrev bound34p1 (days : Nat) : Prop := days ≤ 30

/-- 제34조제3항. 중재판정의 정정ㆍ해석 및 추가 판정의 수치 요건 ‘30일 이내’. -/
abbrev bound34p3n1 (days : Nat) : Prop := days ≤ 30

/-- 제34조제3항. 중재판정의 정정ㆍ해석 및 추가 판정의 수치 요건 ‘60일 이내’. -/
abbrev bound34p3n2 (days : Nat) : Prop := days ≤ 60

/-- 제34조제4항. 중재판정의 정정ㆍ해석 및 추가 판정의 수치 요건 ‘30일 이내’. -/
abbrev bound34p4 (days : Nat) : Prop := days ≤ 30

/-- 제36조제2항. 중재판정 취소의 소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem36p2
    (item1 : Prop) -- 중재판정의 취소를 구하는 당사자가 다음 각 목의 어느 하나에 해당하는 사실을 증명하는 경우
    (item2 : Prop) -- 법원이 직권으로 다음 각 목의 어느 하나에 해당하는 사유가 있다고 인정하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제36조제3항. 중재판정 취소의 소의 수치 요건 ‘3개월 이내’. -/
abbrev bound36p3 (months : Nat) : Prop := months ≤ 3

/-- 제38조. 국내 중재판정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38
    (item1 : Prop) -- 중재판정의 당사자가 다음 각 목의 어느 하나에 해당하는 사실을 증명한 경우
    (item2 : Prop) -- 제36조제2항제2호에 해당하는 경우
    : Prop :=
  item1 ∨ item2

end KoreanLaw.Arbitration
