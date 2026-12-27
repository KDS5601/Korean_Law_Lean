import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품등 기부 활성화에 관한 법률 -/

namespace KoreanLaw.FoodDonations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품» : LegalTerm .foodDonations :=
  ⟨"식품", "제2조제1호", "\"식품\"이란 「식품위생법」 제2조제1호에 따른 식품을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«생활용품» : LegalTerm .foodDonations :=
  ⟨"생활용품", "제2조제1호의2", "\"생활용품\"이란 세제ㆍ세면용품 등 개인 위생관리에 필요한 물품으로서 대통령령으로 정하는 물품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기부식품등» : LegalTerm .foodDonations :=
  ⟨"기부식품등", "제2조제2호", "\"기부식품등\"이란 생활이 어려운 자에게 지원할 목적으로 제공된 식품등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .foodDonations :=
  ⟨"이용자", "제2조제3호", "\"이용자\"란 기부식품등을 이용하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제공자» : LegalTerm .foodDonations :=
  ⟨"제공자", "제2조제4호", "\"제공자\"란 기부식품등을 이용자에게 직접 또는 간접으로 제공하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .foodDonations :=
  ⟨"사업자", "제2조제5호", "\"사업자\"란 제공자 중 제4조에 따른 기부식품등 제공사업을 계속적으로 영위하는 자로서 대통령령으로 정하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제6항. 제4항의 조치 전 사업자 또는 대리인에 대한 서면 통지와 급박한 사유. -/
abbrev advanceNotice (urgent writtenToOperator writtenToAgent : Prop) : Prop :=
  urgent ∨ writtenToOperator ∨ writtenToAgent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 신고 중 ‘7일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의2제4항. 기부식품등지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 민ㆍ형사상의 책임감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제2항. 사업장에 대한 평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 벌칙 중 ‘3년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제13조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare13 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제14조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FoodDonations
