import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고향사랑 기부금에 관한 법률 -/

namespace KoreanLaw.HometownDonations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고향사랑 기부금» : LegalTerm .hometownDonations :=
  ⟨"고향사랑 기부금", "제2조제1호", "“고향사랑 기부금”이란 지방자치단체가 주민복리 증진 등의 용도로 사용하기 위한 재원을 마련하기 위하여 해당 지방자치단체의 주민이 아닌 사람으로부터 자발적으로 제공받거나 모금을 통하여 취득하는 금전을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«고향사랑 기부금의 모금» : LegalTerm .hometownDonations :=
  ⟨"고향사랑 기부금의 모금", "제2조제2호", "“고향사랑 기부금의 모금”이란 지방자치단체가 광고, 정보통신망의 이용, 그 밖의 방법으로 해당 지방자치단체에 고향사랑 기부금을 제공하여 줄 것을 다른 사람에게 의뢰ㆍ권유 또는 요구하는 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 한 사람이 올해 이미 낸 금액과 이번 기부금을 합한 연간 상한액(원). -/
abbrev withinAnnualLimit (alreadyDonated donation : Nat) : Prop :=
  alreadyDonated + donation ≤ 20000000

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 고향사랑 기부금의 모금 주체 및 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제2항. 고향사랑 기부금의 모금 주체 및 대상 중 ‘1년 이내’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제1항. 고향사랑 기부금의 모금 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 답례품의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항. 답례품의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 위법행위의 신고 및 신고자 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제2항. 고향사랑기금의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 고향사랑기금의 설치 등 중 ‘100분의 15 이내’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제14조제1항. 불법 고향사랑 기부금의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조의2제1항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HometownDonations
