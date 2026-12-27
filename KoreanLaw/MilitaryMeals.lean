import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군급식기본법 -/

namespace KoreanLaw.MilitaryMeals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군급식» : LegalTerm .militaryMeals :=
  ⟨"군급식", "제2조제1호", "\"군급식\"이라 함은 제1조의 목적을 달성하기 위하여 군인을 대상으로 국방부장관이 실시하는 급식을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군급식위탁공급업자» : LegalTerm .militaryMeals :=
  ⟨"군급식위탁공급업자", "제2조제2호", "\"군급식위탁공급업자\"라 함은 제10조에 따라 각군 부대의 장과 계약에 의하여 군급식에 관한 업무를 위탁받아 행하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«군급식운영관계관» : LegalTerm .militaryMeals :=
  ⟨"군급식운영관계관", "제2조제3호", "\"군급식운영관계관\"이라 함은 식단작성, 식품수납ㆍ검사, 조리ㆍ배치 등 군급식 운영과 관련된 업무 등을 담당하는 자를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«군급식위원회» : Institution .militaryMeals :=
  ⟨"군급식위원회", "제5조제1항", .required, "국방부장관은 군급식의 운영 및 지원에 관한 사항을 심의하기 위하여 전군(全軍) 군급식위원회와 각 사단급 이상 부대의 군급식위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 국가의 임무 중 주기 ‘매년’. -/
def intervalYears3p2 : Nat := 1

/-- 제5조제1항. 군급식위원회. -/
abbrev committees (defenseMinister jointCommittee divisionAndHigherCommittees : Prop) : Prop :=
  defenseMinister → jointCommittee ∧ divisionAndHigherCommittees

/-- 제6조제1항. 군급식시설ㆍ설비. -/
abbrev facilities (militaryUnit necessaryFacilities necessaryEquipment : Prop) : Prop :=
  militaryUnit → necessaryFacilities ∧ necessaryEquipment

/-- 제11조제1항. 품질 및 안전을 위한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 군급식 실태조사 중 주기 ‘매년’. -/
def intervalYears12p1 : Nat := 1

/-- 제16조제1항. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound16p1_1 (years : Nat) : Prop := years ≤ 7

/-- 제16조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound16p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제16조제2항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound16p2_1 (years : Nat) : Prop := years ≤ 5

/-- 제16조제2항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound16p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제16조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items16p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound16p3_1 (years : Nat) : Prop := years ≤ 3

/-- 제16조제3항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound16p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제18조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound18p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제18조제2항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound18p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

end KoreanLaw.MilitaryMeals
