import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화염병 사용 등의 처벌에 관한 법률 -/

namespace KoreanLaw.IncendiaryBottles

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«화염병» : LegalTerm .incendiaryBottles :=
  ⟨"화염병", "제2조", "이 법에서 \"화염병\"이란 유리병이나 그 밖의 용기에 휘발유나 등유, 그 밖에 불붙기 쉬운 물질을 넣고 그 물질이 흘러나오거나 흩날리는 경우 이것을 연소(燃燒)시키기 위하여 발화장치 또는 점화장치를 한 물건으로서 사람의 생명ㆍ신체 또는 재산에 위해(危害)를 끼치는 데에 사용되는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 화염병 사용으로 생명·신체·재산에 위험을 야기한 경우의 선택형과 상한. -/
abbrev endangerment (used dangerToLife bodilyRisk dangerToProperty imprisonment fine : Prop) (years
    won : Nat) : Prop :=
  used ∧ (dangerToLife ∨ bodilyRisk ∨ dangerToProperty) → (imprisonment ∧ years ≤ 5) ∨ (fine
    ∧ won ≤ 50_000_000)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 화염병의 사용 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 화염병의 사용 중 ‘5천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제4조제1항. 화염병의 제조ㆍ소지 등 중 ‘3년 이하’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조제1항. 화염병의 제조ㆍ소지 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount4p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제4조제3항. 화염병의 제조ㆍ소지 등 중 ‘1년 이하’. -/
abbrev bound4p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제4조제3항. 화염병의 제조ㆍ소지 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount4p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IncendiaryBottles
