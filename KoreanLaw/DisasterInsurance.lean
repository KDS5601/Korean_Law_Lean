import KoreanLaw.Core

/-! 풍수해ㆍ지진재해보험법 -/

namespace KoreanLaw.DisasterInsurance

/-- 제8조제2항. 위원장ㆍ부위원장 각 한 명을 포함하는 심의위원회 정원. -/
abbrev committee (chairs viceChairs total : Nat) : Prop :=
  chairs = 1 ∧ viceChairs = 1 ∧ chairs + viceChairs ≤ total ∧ total ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 풍수해ㆍ지진재해보험심의위원회 중 ‘15명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제15조제2항. 보험계약 체결 전 보험목적물에 대한 실사의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 손해평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제3항. 손해평가인 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조의3제1항. 손해평가인의 자격취소 및 자격정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의3제2항. 손해평가인의 자격취소 및 자격정지 등 중 ‘1년 이내’. -/
abbrev bound16s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 보험가입의 촉진 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 보험가입의 촉진 등 중 ‘매년’의 주기. -/
abbrev annual23p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 풍수해ㆍ지진재해 관련 통계의 집적 및 관리 중 ‘매년’의 주기. -/
abbrev annual24p2 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 풍수해ㆍ지진재해보험관리지도의 작성 등 중 ‘5년마다’. -/
abbrev cycle25p3 (years : Nat) : Prop :=
  years = 5

/-- 제27조. 업무위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisasterInsurance
