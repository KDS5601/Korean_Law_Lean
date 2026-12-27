import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가보안법 -/

namespace KoreanLaw.NationalSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«반국가단체» : LegalTerm .nationalSecurity :=
  ⟨"반국가단체", "제2조제1항", "이 법에서 \"반국가단체\"라 함은 정부를 참칭하거나 국가를 변란할 것을 목적으로 하는 국내외의 결사 또는 집단으로서 지휘통솔체제를 갖춘 단체를 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«국가보안유공자 심사위원회» : Institution .nationalSecurity :=
  ⟨"국가보안유공자 심사위원회", "제24조제1항", .required, "이 법에 의한 상금과 보로금의 지급 및 제23조에 의한 보상대상자를 심의ㆍ결정하기 위하여 법무부장관소속하에 국가보안유공자 심사위원회(이하 \"委員會\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 제1항의 공소보류 뒤 공소 제기 없이 2년이 지난 때의 소추 제한. -/
abbrev deferredProsecution (deferred twoYearsWithoutCharge prosecutionAllowed : Prop) : Prop :=
  deferred ∧ twoYearsWithoutCharge → ¬prosecutionAllowed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제2호. 반국가단체의 구성등 중 ‘5년 이상’. -/
abbrev bound3p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조제1항제3호. 반국가단체의 구성등 중 ‘2년 이상’. -/
abbrev bound3p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제3조제2항. 반국가단체의 구성등 중 ‘2년 이상’. -/
abbrev bound3p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제3조제4항. 반국가단체의 구성등 중 ‘2년 이상’. -/
abbrev bound3p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제3조제5항. 반국가단체의 구성등 중 ‘10년 이하’. -/
abbrev bound3p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제4조제1항제3호. 목적수행 중 ‘10년 이상’. -/
abbrev bound4p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조제1항제4호. 목적수행 중 ‘5년 이상’. -/
abbrev bound4p1i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조제1항제5호. 목적수행 중 ‘3년 이상’. -/
abbrev bound4p1i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제4조제1항제6호. 목적수행 중 ‘2년 이상’. -/
abbrev bound4p1i6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제4조제3항. 목적수행 중 ‘2년 이상’. -/
abbrev bound4p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제4조제4항. 목적수행 중 ‘10년 이하’. -/
abbrev bound4p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제2항. 자진지원ㆍ금품수수 중 ‘7년 이하’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제5조제4항. 자진지원ㆍ금품수수 중 ‘10년 이하’. -/
abbrev bound5p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제6조제1항. 잠입ㆍ탈출 중 ‘10년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제6조제2항. 잠입ㆍ탈출 중 ‘5년 이상’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제5항. 잠입ㆍ탈출 중 ‘7년 이하’. -/
abbrev bound6p5 (years : Nat) : Prop :=
  years ≤ 7

/-- 제6조제6항. 잠입ㆍ탈출 중 ‘2년 이상’. -/
abbrev bound6p6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제7조제1항. 찬양ㆍ고무등 중 ‘7년 이하’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제7조제3항. 찬양ㆍ고무등 중 ‘1년 이상’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제4항. 찬양ㆍ고무등 중 ‘2년 이상’. -/
abbrev bound7p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제7조제7항. 찬양ㆍ고무등 중 ‘5년 이하’. -/
abbrev bound7p7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제8조제1항. 회합ㆍ통신등 중 ‘10년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제9조제1항. 편의제공 중 ‘5년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제2항. 편의제공 중 ‘10년 이하’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제9조제4항. 편의제공 중 ‘1년 이상’. -/
abbrev bound9p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조. 불고지 중 ‘5년 이하’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조. 불고지 중 ‘200만원 이하’(원 단위). -/
abbrev amount10 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제11조. 특수직무유기 중 ‘10년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 10

/-- 제12조제2항. 무고, 날조 중 ‘2년미만’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years < 2

/-- 제18조제1항. 참고인의 구인ㆍ유치 중 ‘2회 이상’. -/
abbrev bound18p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제3항. 구속기간의 연장 중 ‘10일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 10

end KoreanLaw.NationalSecurity
