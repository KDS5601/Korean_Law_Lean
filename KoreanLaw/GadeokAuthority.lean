import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가덕도신공항건설공단법 -/

namespace KoreanLaw.GadeokAuthority

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«신공항건설사업» : LegalTerm .gadeokAuthority :=
  ⟨"신공항건설사업", "제2조", "이 법에서 “신공항건설사업”이란 「가덕도신공항 건설을 위한 특별법」 제2조제2호 각 목에 규정된 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제1항. 공단 목적상 필요한 토지·정착물 매매 재량과 부령상 규모 이상 토지에 대한 국토교통부장관 사전 승인. -/
abbrev landTransfer (necessary mayTrade prescribedScale intendsTrade preapproved : Prop) : Prop :=
  (necessary ∧ (¬prescribedScale ∨ preapproved) → mayTrade) ∧ (prescribedScale ∧
    intendsTrade → preapproved)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조. 벌칙 중 ‘2년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.GadeokAuthority
