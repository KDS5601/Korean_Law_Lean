import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제상거래에 있어서 외국공무원에 대한 뇌물방지법 -/

namespace KoreanLaw.ForeignBribery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«외국공무원등» : LegalTerm .foreignBribery :=
  ⟨"외국공무원등", "제2조", "이 법에서 “외국공무원등”이란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 임명직 또는 선출직에 상관없이 외국정부(중앙으로부터 지방에 이르는 모든 단계의 정부를 포함한다. 이하 같다)의 입법, 행정 또는 사법업무에 종사하는 사람\n2. 다음 각 목의 어느 하나에 해당하는 사람으로서 외국의 공공기능 수행자\n가. 외국정부로부터 공적(公的) 업무를 위임받아 수행하는 사람\n나. 특정한 공적 업무를 수행하기 위하여 법령에 따라 설립된 공공단체 또는 공공기관의 업무에 종사하는 사람\n다. 외국정부가 납입자본금의 50퍼센트를 초과하여 출자하였거나 중요 사업의 결정 및 임원의 임면(任免) 등 운영 전반에 관하여 실질적인 지배력을 행사하고 있는 기업체의 임직원. 다만, 차별적 보조금이나 그 밖의 특혜를 받지 아니하고 일반 사경제(私經濟) 주체와 동등한 경쟁관계에서 사업을 하는 기업체의 경우는 제외한다.\n3. 공적 국제기구의 업무를 수행하는 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 제4조 법인에 대한 공소시효 진행 연수와 완성. -/
abbrev limitation (corporation expired : Prop) (elapsedYears : Nat) : Prop :=
  corporation ∧ elapsedYears ≥ 7 → expired

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 외국공무원등의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제1항. 뇌물공여자 등의 형사책임 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 뇌물공여자 등의 형사책임 중 ‘5년 이하’. -/
abbrev bound3p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 뇌물공여자 등의 형사책임 중 ‘2배 이상 5배 이하’. -/
abbrev bound3p1n3 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제3조제1항. 뇌물공여자 등의 형사책임 중 ‘5천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제4조. 양벌규정 중 ‘2배 이상 5배 이하’. -/
abbrev bound4 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제4조. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount4 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제4조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare4 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ForeignBribery
