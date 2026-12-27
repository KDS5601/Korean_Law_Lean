import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사도법 -/

namespace KoreanLaw.PrivateRoads

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«사도» : LegalTerm .privateRoads :=
  ⟨"사도", "제2조", "이 법에서 “사도”란 다음 각 호의 도로가 아닌 것으로서 그 도로에 연결되는 길을 말한다. 다만, 제3호 및 제4호의 도로는 「도로법」 제50조에 따라 시도(市道) 또는 군도(郡道) 이상에 적용되는 도로 구조를 갖춘 도로에 한정한다.\n1. 「도로법」 제2조제1호에 따른 도로\n2. 「도로법」의 준용을 받는 도로\n3. 「농어촌도로 정비법」 제2조제1항에 따른 농어촌도로\n4. 「농어촌정비법」에 따라 설치된 도로"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제3항. 신고 수령일부터 신고인에게 수리 여부 통지. -/
abbrev notice (reportReceived acceptanceDecisionNotified : Prop) (days : Nat) : Prop :=
  reportReceived → acceptanceDecisionNotified ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 개설허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 권리ㆍ의무의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 벌칙 중 ‘700만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PrivateRoads
