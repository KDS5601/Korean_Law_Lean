import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국국제보건의료재단법 -/

namespace KoreanLaw.GlobalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재외동포» : LegalTerm .globalHealth :=
  ⟨"재외동포", "제2조제1호", "“재외동포”라 함은 「재외동포의 출입국과 법적 지위에 관한 법률」 제2조에 따른 재외동포를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인근로자등» : LegalTerm .globalHealth :=
  ⟨"외국인근로자등", "제2조제2호", "“외국인근로자등”이라 함은 대한민국의 국적을 가지지 아니한 자로서 국내에 소재하고 있는 사업장에서 근로를 제공하고 있는 자 그 밖에 대통령령이 정하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제4항. 회의목적을 명시한 재적이사 3분의 1 이상 요구 시 이사장의 이사회 소집. -/
abbrev board (purposeSpecified called : Prop) (directors requesting : Nat) : Prop :=
  purposeSpecified ∧ directors > 0 ∧ 3 * requesting ≥ directors → called

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 임원 중 ‘15인 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제4항. 임원 중 ‘5인 이내’. -/
abbrev bound8p4 (people : Nat) : Prop :=
  people ≤ 5

/-- 제9조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제25조제2항. 임원의 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조. 벌칙 중 ‘2년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.GlobalHealth
