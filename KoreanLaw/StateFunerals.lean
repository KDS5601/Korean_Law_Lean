import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가장법 -/

namespace KoreanLaw.StateFunerals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«국가장장례위원회» : Institution .stateFunerals :=
  ⟨"국가장장례위원회", "제3조제1항", .required, "국가장을 집행하기 위하여 그 때마다 국가장장례위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제3항. 장례기간의 원칙과 연장을 허용하는 사유 및 절차. -/
abbrev duration (days : Nat) (unavoidable cabinetReview : Prop) : Prop :=
  days ≤ 5 ∨ (unavoidable ∧ cabinetReview)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 국가장의 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제3항. 장례범위 및 장례기간 중 ‘5일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 5

end KoreanLaw.StateFunerals
