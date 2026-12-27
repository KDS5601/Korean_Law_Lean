import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 임금채권보장법 -/

namespace KoreanLaw.WageGuarantee

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .wageGuarantee :=
  ⟨"근로자", "제2조제1호", "“근로자”란 「근로기준법」 제2조에 따른 근로자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .wageGuarantee :=
  ⟨"사업주", "제2조제2호", "“사업주”란 근로자를 사용하여 사업을 하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«임금등» : LegalTerm .wageGuarantee :=
  ⟨"임금등", "제2조제3호", "“임금등”이란 「근로기준법」 제2조ㆍ제34조ㆍ제46조 및 제74조제4항에 따른 임금ㆍ퇴직금ㆍ휴업수당 및 출산전후휴가기간 중 급여를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보수» : LegalTerm .wageGuarantee :=
  ⟨"보수", "제2조제4호", "“보수”란 「고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률」 제2조제3호에 따른 보수를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«임금채권보장기금심의위원회» : Institution .wageGuarantee :=
  ⟨"임금채권보장기금심의위원회", "제6조제1항", .required, "제17조에 따른 임금채권보장기금의 관리ㆍ운용에 관한 중요사항을 심의하기 위하여 고용노동부에 임금채권보장기금심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 제출명령을 받은 사업주의 구체적인 재산목록 제출 기한. -/
abbrev assetList (ordered specialReason submitted : Prop) (days : Nat) : Prop :=
  ordered ∧ ¬specialReason → submitted ∧ days ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 퇴직한 근로자에 대한 대지급금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조. 부담금의 경감 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제12조제1항. 체불 임금등의 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 재산목록의 제출명령 중 ‘7일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제2항. 부당이득의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제3항. 부당이득의 환수 중 ‘5배 이하’. -/
abbrev bound14p3 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제23조제1항. 관계 기관 등에 대한 협조요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item7s2 item7s3 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제23조제1항. 관계 기관 등에 대한 협조요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의3제1항. 미회수된 대지급금 자료의 제공 중 각 호의 결합(모두). -/
abbrev allItems23s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조의3제1항제1호. 미회수된 대지급금 자료의 제공 중 ‘500만원 이상’(원 단위). -/
abbrev amount23s3p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제23조의3제1항제2호. 미회수된 대지급금 자료의 제공 중 ‘1년 이상’. -/
abbrev bound23s3p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 벌칙 중 ‘10년 이하’. -/
abbrev bound27s2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제27조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount27s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1s2 item2 item3 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.WageGuarantee
