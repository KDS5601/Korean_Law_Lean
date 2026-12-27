import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 간호법 -/

namespace KoreanLaw.Nursing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«간호사» : LegalTerm .nursing :=
  ⟨"간호사", "제2조제1호", "“간호사”란 제4조에 따른 면허를 받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전문간호사» : LegalTerm .nursing :=
  ⟨"전문간호사", "제2조제2호", "“전문간호사”란 제5조에 따른 자격인정을 받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«간호조무사» : LegalTerm .nursing :=
  ⟨"간호조무사", "제2조제3호", "“간호조무사”란 제6조에 따른 자격인정을 받은 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«간호사등» : LegalTerm .nursing :=
  ⟨"간호사등", "제2조제4호", "“간호사등”이란 간호사ㆍ전문간호사ㆍ간호조무사를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의료기관» : LegalTerm .nursing :=
  ⟨"의료기관", "제2조제5호", "“의료기관”이란 「의료법」 제3조제1항에 따른 의료기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보건의료기관» : LegalTerm .nursing :=
  ⟨"보건의료기관", "제2조제6호", "“보건의료기관”이란 「보건의료기본법」 제3조제4호에 따른 보건의료기관을 말한다."⟩

/-- 제18조제6항. 설치 선언. -/
def «설치».«윤리위원회_제18조제6항» : Institution .nursing :=
  ⟨"윤리위원회", "제18조제6항", .required, "간호사중앙회는 제21조에 따른 자격정지 처분 요구에 관한 사항 등을 심의ㆍ의결하기 위하여 윤리위원회를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«간호조무사협회» : Institution .nursing :=
  ⟨"간호조무사협회", "제20조제1항", .optional, "간호조무사는 대통령령으로 정하는 바에 따라 전국적 조직을 두는 간호조무사협회(이하 “간호조무사협회”라 한다)를 설립할 수 있다."⟩

/-- 제20조제4항. 설치 선언. -/
def «설치».«윤리위원회_제20조제4항» : Institution .nursing :=
  ⟨"윤리위원회", "제20조제4항", .required, "간호조무사협회는 제21조에 따른 자격정지 처분 요구에 관한 사항 등을 심의ㆍ의결하기 위하여 윤리위원회를 둔다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«간호정책심의위원회» : Institution .nursing :=
  ⟨"간호정책심의위원회", "제38조제1항", .required, "간호사등의 양성 및 처우 개선에 관한 다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 간호정책심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다.\n1. 종합계획 및 시행계획의 수립에 관한 사항\n2. 간호사등의 수급, 양성 및 적정 배치에 관한 사항\n3. 간호사등의 근무환경 및 처우 개선을 위하여 필요한 시책에 관한 사항\n4. 간호사등의 장기근속 유도 및 숙련인력 확보에 필요한 시책에 관한 사항\n5. 의료기관 등에서 교대근무 및 야간근무를 하는 간호사등의 건강권 보호, 적정 보상 및 지원에 관한 사항\n6. 우수 간호사 양성을 위한 대학 및 의료기관의 교육 여건 지원에 관한 사항\n7. 지역의료 강화 및 필수의료 분야에 필요한 간호사의 양성, 확보 및 지원에 관한 사항\n8. 간호사등에 대한 지역별 수요를 고려한 적정수급에 관한 사항\n9. 그 밖에 위원장이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제3항. 인증받은 간호학 과정 졸업예정자의 자격 간주. 실제 면허 취득에는 예정 시기의 졸업ㆍ학위 취득 필요. -/
abbrev prospectiveGraduate (accreditedProgram degreeExpected : Prop) (monthsToGraduation : Nat) :
    Prop :=
  accreditedProgram ∧ degreeExpected ∧ monthsToGraduation ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 간호사 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 간호사 면허 중 ‘6개월 이내’. -/
abbrev bound4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제2항. 전문간호사 자격인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 간호조무사 자격인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항제1호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조제1항제2호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조제1항제3호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 국가시험 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 면허 또는 자격의 등록과 조건 중 ‘3년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제1항. 진료지원업무의 수행 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 실태 및 취업상황 등의 신고 중 ‘3년마다’. -/
abbrev cycle17p1 (years : Nat) : Prop :=
  years = 3

/-- 제17조제4항. 실태 및 취업상황 등의 신고 중 ‘3년마다’. -/
abbrev cycle17p4 (years : Nat) : Prop :=
  years = 3

/-- 제34조제1항. 간호종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle34p1 (years : Nat) : Prop :=
  years = 5

/-- 제35조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual35p2 (years : Nat) : Prop :=
  years = 1

/-- 제36조제2항. 계획수립의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle37p1 (years : Nat) : Prop :=
  years = 5

/-- 제37조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 면허 또는 자격의 취소와 재교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조제1항제2호. 면허 또는 자격의 취소와 재교부 중 ‘3회 이상’. -/
abbrev bound39p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘1년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘2년 이내’. -/
abbrev bound39p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘3년 이내’. -/
abbrev bound39p2n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘10년 이내’. -/
abbrev bound39p2n4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Nursing
