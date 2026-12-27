import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가정보원직원법 -/

namespace KoreanLaw.IntelligenceStaff

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제1호. 정의 선언. -/
def «정의».«임용» : LegalTerm .intelligenceStaff :=
  ⟨"임용", "제5조제1호", "“임용”이란 신규채용ㆍ승진임용ㆍ승급ㆍ전직ㆍ전보ㆍ파견ㆍ강임(降任)ㆍ휴직ㆍ정직ㆍ강등ㆍ복직ㆍ면직ㆍ해임 및 파면을 말한다."⟩

/-- 제5조제2호. 정의 선언. -/
def «정의».«강임» : LegalTerm .intelligenceStaff :=
  ⟨"강임", "제5조제2호", "“강임”이란 같은 직렬 내에서의 하위 계급에 임명하거나 하위 계급이 없어 다른 직렬의 하위 계급으로 임명하는 것을 말한다."⟩

/-- 제5조제3호. 정의 선언. -/
def «정의».«전직» : LegalTerm .intelligenceStaff :=
  ⟨"전직", "제5조제3호", "“전직”이란 직렬을 달리하는 임명을 말한다."⟩

/-- 제5조제4호. 정의 선언. -/
def «정의».«전보» : LegalTerm .intelligenceStaff :=
  ⟨"전보", "제5조제4호", "“전보”란 같은 계급 내에서의 보직 변경을 말한다."⟩

/-- 제5조제5호. 정의 선언. -/
def «정의».«복직» : LegalTerm .intelligenceStaff :=
  ⟨"복직", "제5조제5호", "“복직”이란 휴직ㆍ정직 중이거나 강등으로 직무에 종사하지 못한 직원을 직위에 복귀시키는 것을 말한다."⟩

/-- 제21조의2제2항. 설치 선언. -/
def «설치».«적격심사위원회» : Institution .intelligenceStaff :=
  ⟨"적격심사위원회", "제21조의2제2항", .required, "적격심사를 하기 위하여 국가정보원에 적격심사위원회를 둔다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .intelligenceStaff :=
  ⟨"징계위원회", "제25조제1항", .required, "직원의 징계사건을 심사ㆍ의결하기 위하여 국가정보원에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조의2제3항. 적격심사위원의 수와 2급 이상 지명 및 위원장 직위. -/
abbrev screening (designated seniorStaff deputyChairs planningChiefChairs : Prop) (members : Nat) :
    Prop :=
  5 ≤ members ∧ members ≤ 7 ∧ designated ∧ seniorStaff ∧ (deputyChairs ∨ planningChiefChairs)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 임용자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제1항. 직권 면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제5항. 직권 면직 중 ‘5명 이상 7명 이하’. -/
abbrev bound21p5 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제21조제5항. 직권 면직 중 ‘4명 이내’. -/
abbrev bound21p5n2 (people : Nat) : Prop :=
  people ≤ 4

/-- 제21조의2제1항. 적격심사 중 ‘10년 이내’. -/
abbrev bound21s2p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조의2제1항. 적격심사 중 ‘3회 이상’. -/
abbrev bound21s2p1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조의2제3항. 적격심사 중 ‘5명 이상 7명 이하’. -/
abbrev bound21s2p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제24조. 징계 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 징계 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound29p2 (months : Nat) : Prop :=
  months < 1

/-- 제29조제3항. 징계 사유의 시효 중 ‘3개월 이내’. -/
abbrev bound29p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조. 벌칙 중 ‘10년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 10

/-- 제32조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IntelligenceStaff
