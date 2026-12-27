import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 밀항단속법 -/

namespace KoreanLaw.Stowaways

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«밀항» : LegalTerm .stowaways :=
  ⟨"밀항", "제2조제1호", "\"밀항\"(密航)이란 관계 기관에서 발행한 여권, 선원수첩, 그 밖에 출국에 필요한 유효한 증명 없이 대한민국 외의 지역으로 도항하거나 국경을 넘는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이선ㆍ이기» : LegalTerm .stowaways :=
  ⟨"이선ㆍ이기", "제2조제2호", "\"이선ㆍ이기\"(離船ㆍ離機)란 대한민국 외의 지역에서 승선한 선박이나 탑승한 항공기로부터 무단이탈하거나 선장 또는 기장, 그 밖의 책임자가 지정한 시간 내에 귀환하지 아니하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 제3조·제4조 상습범의 각 형에 대한 동일 단위 가중분 상한. -/
abbrev habitualOffense (habitual articleThree articleFour : Prop) (baseUnits increment : Nat) : Prop
    :=
  habitual ∧ (articleThree ∨ articleFour) → 2 * increment ≤ baseUnits

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 밀항ㆍ이선 등 중 ‘3년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제3조제1항. 밀항ㆍ이선 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제3조제3항. 밀항ㆍ이선 등 중 ‘1년 이하’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제3조제3항. 밀항ㆍ이선 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제4조제1항. 밀항 등 알선 중 ‘3년 이하’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조제1항. 밀항 등 알선 중 ‘3천만원 이하’(원 단위). -/
abbrev amount4p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제4조제2항. 밀항 등 알선 중 ‘5년 이하’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제4조제2항. 밀항 등 알선 중 ‘5천만원 이하’(원 단위). -/
abbrev amount4p2 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.Stowaways
