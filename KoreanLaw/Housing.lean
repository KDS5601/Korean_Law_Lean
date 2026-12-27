import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주거기본법 -/

namespace KoreanLaw.Housing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조제1항. 설치 선언. -/
def «설치».«주거정책심의위원회» : Institution .housing :=
  ⟨"주거정책심의위원회", "제8조제1항", .required, "주거정책에 관한 다음 각 호의 사항을 심의하기 위하여 국토교통부에 주거정책심의위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다.\n1. 제17조에 따른 최저주거기준 및 제19조에 따른 유도주거기준의 설정 및 변경\n2. 주거종합계획의 수립 및 변경\n3. 「택지개발촉진법」에 따른 택지개발지구의 지정ㆍ변경 또는 해제(지정권자가 국토교통부장관인 경우에 한정하되, 같은 법 제3조제2항에 따라 국토교통부장관의 승인을 받아야 하는 경우를 포함한다)\n4. 「주택법」 제58조에 따른 분양가상한제 적용 지역의 지정 및 해제\n5. 「주택법」 제63조에 따른 투기과열지구의 지정 및 해제\n6. 다른 법령에서 위원회의 심의를 거치도록 한 사항\n7. 그 밖에 주거복지 등 주거정책 및 주택의 건설ㆍ공급ㆍ거래에 관한 중요한 정책으로서 국토교통부장관이 심의에 부치는 사항"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«시ㆍ도 주거정책심의위원회» : Institution .housing :=
  ⟨"시ㆍ도 주거정책심의위원회", "제9조제1항", .required, "시ㆍ도 주거종합계획 및 「택지개발촉진법」에 따른 택지개발지구의 지정ㆍ변경 또는 해제(지정권자가 시ㆍ도지사인 경우에 한정하되, 같은 법 제3조제2항에 따라 국토교통부장관의 승인을 받아야 하는 경우는 제외한다) 등에 관한 사항을 심의하기 위하여 시ㆍ도에 시ㆍ도 주거정책심의위원회를 둔다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«주거복지센터» : Institution .housing :=
  ⟨"주거복지센터", "제22조제1항", .optional, "국가 및 지방자치단체는 다음 각 호의 업무를 수행하기 위하여 주거복지센터를 둘 수 있다.\n1. 주거복지 관련 정보제공 및 상담\n2. 제20조 및 관계 법령에 따른 주거 관련 조사 지원\n3. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (state enactHousingLaw amendHousingLaw conforms : Prop) : Prop :=
  state ∧ (enactHousingLaw ∨ amendHousingLaw) → conforms

/-- 제5조제2항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p2_1 (years : Nat) : Prop := years = 10

/-- 제5조제2항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p2_2 (years : Nat) : Prop := years = 10

/-- 제5조제3항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p3_1 (years : Nat) : Prop := years = 10

/-- 제5조제3항. 주거종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound5p3_2 (years : Nat) : Prop := years = 5

/-- 제5조제6항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p6 (years : Nat) : Prop := years = 10

/-- 제6조제1항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p1_1 (years : Nat) : Prop := years = 10

/-- 제6조제1항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p1_2 (years : Nat) : Prop := years = 10

/-- 제6조제2항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p2 (years : Nat) : Prop := years = 10

/-- 제6조제3항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p3_1 (years : Nat) : Prop := years = 10

/-- 제6조제3항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound6p3_2 (years : Nat) : Prop := years = 5

/-- 제6조제4항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p4 (years : Nat) : Prop := years = 10

/-- 제8조제2항. 주거정책심의위원회 중 수치 기준 ‘29명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 29

/-- 제17조제5항. 최저주거기준의 설정 중 수치 기준 ‘5년마다’. -/
abbrev bound17p5 (years : Nat) : Prop := years = 5

/-- 제19조제4항. 유도주거기준의 설정 중 수치 기준 ‘5년마다’. -/
abbrev bound19p4 (years : Nat) : Prop := years = 5

/-- 제25조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound25_1 (years : Nat) : Prop := years ≤ 3

/-- 제25조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound25_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.Housing
