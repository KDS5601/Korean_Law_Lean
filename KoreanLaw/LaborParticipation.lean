import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 근로자참여 및 협력증진에 관한 법률 -/

namespace KoreanLaw.LaborParticipation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«노사협의회» : LegalTerm .laborParticipation :=
  ⟨"노사협의회", "제3조제1호", "“노사협의회”란 근로자와 사용자가 참여와 협력을 통하여 근로자의 복지증진과 기업의 건전한 발전을 도모하기 위하여 구성하는 협의기구를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .laborParticipation :=
  ⟨"근로자", "제3조제2호", "“근로자”란 「근로기준법」 제2조에 따른 근로자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .laborParticipation :=
  ⟨"사용자", "제3조제3호", "“사용자”란 「근로기준법」 제2조에 따른 사용자를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«노사협의회» : Institution .laborParticipation :=
  ⟨"노사협의회", "제4조제1항", .qualified, "노사협의회(이하 “협의회”라 한다)는 근로조건에 대한 결정권이 있는 사업이나 사업장 단위로 설치하여야 한다. 다만, 상시(常時) 30명 미만의 근로자를 사용하는 사업이나 사업장은 그러하지 아니하다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조. 고충처리위원 설치의무가 발생하는 상시근로자 수. -/
abbrev grievanceOfficerRequired (regularWorkers : Nat) : Prop :=
  30 ≤ regularWorkers

/-- 제4조제1항. 근로조건 결정권이 있는 단위에 적용하는 노사협의회 설치 기준.
제26조의 고충처리위원과는 설치 요건이 다르다. -/
abbrev councilRequired (controlsConditions : Prop) (regularWorkers : Nat) : Prop :=
  controlsConditions ∧ 30 ≤ regularWorkers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 노사협의회의 설치 중 ‘30명 미만’. -/
abbrev bound4p1 (people : Nat) : Prop :=
  people < 30

/-- 제6조제1항. 협의회의 구성 중 ‘3명 이상 10명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 10

/-- 제12조제1항. 회의 중 ‘3개월마다’. -/
abbrev cycle12p1 (months : Nat) : Prop :=
  months = 3

/-- 제15조. 정족수 중 ‘3분의 2 이상’. -/
abbrev ratio15 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항. 협의회규정 중 ‘15일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제21조. 의결 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제1항. 보고 사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 임의 중재 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 고충처리위원 중 ‘30명 미만’. -/
abbrev bound26 (people : Nat) : Prop :=
  people < 30

/-- 제27조제1항. 고충처리위원의 구성 및 임기 중 ‘3명 이내’. -/
abbrev bound27p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제28조제1항. 고충의 처리 중 ‘10일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제33조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LaborParticipation
