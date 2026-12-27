import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군복 및 군용장구의 단속에 관한 법률 -/

namespace KoreanLaw.MilitaryUniforms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군복» : LegalTerm .militaryUniforms :=
  ⟨"군복", "제2조제1호", "\"군복\"이라 함은 「군인사법」 제47조의3의 규정에 따른 군모ㆍ제복ㆍ군화ㆍ계급장ㆍ표지장ㆍ피아식별띠 및 국방부령이 정하는 특수군복을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군용장구» : LegalTerm .militaryUniforms :=
  ⟨"군용장구", "제2조제2호", "\"군용장구\"라 함은 군용표지가 있는 물품으로서 「군수품관리법」에 따른 일반물자의 장구류 중 국방부령이 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유사군복» : LegalTerm .militaryUniforms :=
  ⟨"유사군복", "제2조제3호", "\"유사군복\" 이라 함은 군복과 형태ㆍ색상 및 구조 등이 유사하여 외관상으로는 식별이 극히 곤란한 물품으로서 국방부령이 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 국방부장관의 허가·변경허가 신청인에 대한 결정 통지. -/
abbrev permitNotice (application changeRequest notified : Prop) (daysFromReceipt : Nat) : Prop :=
  application ∨ changeRequest → notified ∧ daysFromReceipt ≤ 40

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 제조ㆍ판매의 허가 중 ‘40일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 40

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제5조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제5조제1항제1호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound5p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제1항제1호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound5p1i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조제2항. 벌칙 중 ‘10만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제14조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare14 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.MilitaryUniforms
