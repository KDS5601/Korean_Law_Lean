import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기통신기본법 -/

namespace KoreanLaw.Telecommunications

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기통신» : LegalTerm .telecommunications :=
  ⟨"전기통신", "제2조제1호", "\"전기통신\"이라 함은 유선ㆍ무선ㆍ광선 및 기타의 전자적 방식에 의하여 부호ㆍ문언ㆍ음향 또는 영상을 송신하거나 수신하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기통신설비» : LegalTerm .telecommunications :=
  ⟨"전기통신설비", "제2조제2호", "\"전기통신설비\"라 함은 전기통신을 하기 위한 기계ㆍ기구ㆍ선로 기타 전기통신에 필요한 설비를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기통신회선설비» : LegalTerm .telecommunications :=
  ⟨"전기통신회선설비", "제2조제3호", "\"전기통신회선설비\"라 함은 전기통신설비중 전기통신을 행하기 위한 송ㆍ수신 장소간의 통신로 구성설비로서 전송ㆍ선로설비 및 이것과 일체로 설치되는 교환설비 및 이들의 부속설비를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업용전기통신설비» : LegalTerm .telecommunications :=
  ⟨"사업용전기통신설비", "제2조제4호", "\"사업용전기통신설비\"라 함은 전기통신사업에 제공하기 위한 전기통신설비를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자가전기통신설비» : LegalTerm .telecommunications :=
  ⟨"자가전기통신설비", "제2조제5호", "\"자가전기통신설비\"라 함은 사업용전기통신설비외의 것으로서 특정인이 자신의 전기통신에 이용하기 위하여 설치한 전기통신설비를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전기통신기자재» : LegalTerm .telecommunications :=
  ⟨"전기통신기자재", "제2조제6호", "\"전기통신기자재\"라 함은 전기통신설비에 사용하는 장치ㆍ기기ㆍ부품 또는 선조 등을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전기통신역무» : LegalTerm .telecommunications :=
  ⟨"전기통신역무", "제2조제7호", "\"전기통신역무\"라 함은 전기통신설비를 이용하여 타인의 통신을 매개하거나 전기통신설비를 타인의 통신용으로 제공하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전기통신사업» : LegalTerm .telecommunications :=
  ⟨"전기통신사업", "제2조제8호", "\"전기통신사업\"이라 함은 전기통신역무를 제공하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 전기통신의 관장. -/
abbrev jurisdiction (telecommunicationsMatter specialRuleHere specialRuleElsewhere scienceMinisterInCharge : Prop) : Prop :=
  telecommunicationsMatter ∧ ¬ (specialRuleHere ∨ specialRuleElsewhere) → scienceMinisterInCharge

/-- 제4조. 정부의 시책. -/
abbrev policy (scienceMinister basicMeasures comprehensiveMeasures : Prop) : Prop :=
  scienceMinister → basicMeasures ∧ comprehensiveMeasures

/-- 제47조제2항. 벌칙 중 수치 기준 ‘3년이하’. -/
abbrev bound47p2_1 (years : Nat) : Prop := years ≤ 3

/-- 제47조제2항. 벌칙 중 수치 기준 ‘3천만원이하’. -/
abbrev bound47p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제47조제3항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound47p3_1 (years : Nat) : Prop := years ≤ 5

/-- 제47조제3항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound47p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제47조제4항. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound47p4_1 (years : Nat) : Prop := years ≤ 10

/-- 제47조제4항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound47p4_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제47조제4항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound47p4_3 (years : Nat) : Prop := years ≤ 5

/-- 제47조제4항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound47p4_4 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

end KoreanLaw.Telecommunications
