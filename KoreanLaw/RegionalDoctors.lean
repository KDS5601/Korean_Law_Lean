import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역의사의 양성 및 지원 등에 관한 법률 -/

namespace KoreanLaw.RegionalDoctors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역의사» : LegalTerm .regionalDoctors :=
  ⟨"지역의사", "제2조제1호", "“지역의사”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 제2호에 따른 지역의사선발전형으로 선발되어 해당 교육과정을 졸업하고, 「의료법」 제5조에 따라 의사 면허를 받은 사람으로서 특정 지역에서 일정 기간 동안 의무적으로 근무하여야 하는 사람(이하 “복무형 지역의사”라 한다)\n나. 「의료법」 제77조에 따라 전문의 자격을 인정받은 의사(이하 “전문의”라 한다)로서 특정 지역에서 일정 기간 동안 종사하기로 국가 또는 지방자치단체 및 의료기관과 계약을 체결한 사람(이하 “계약형 지역의사”라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역의사선발전형» : LegalTerm .regionalDoctors :=
  ⟨"지역의사선발전형", "제2조제2호", "“지역의사선발전형”이란 복무형 지역의사가 되려는 사람을 선발하기 위하여 대학의 장이 실시하는 대학 입학전형을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«의무복무기관» : LegalTerm .regionalDoctors :=
  ⟨"의무복무기관", "제2조제3호", "“의무복무기관”이란 복무형 지역의사가 일정 기간 동안 근무하여야 하는 지역에서 실제 근무하는 의료기관을 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«지역의사지원센터» : Institution .regionalDoctors :=
  ⟨"지역의사지원센터", "제14조제1항", .optional, "보건복지부장관은 직무교육, 경력개발 및 진로선택 등 제12조에 따른 지역의사에 대한 지원 업무를 수행하기 위하여 지역의사지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 선정 의료기관의 전문의 계약기간은 법정 범위에 있고 대통령령이 정한 기간이어야 한다. -/
abbrev contractTerm (years prescribedYears : Nat) : Prop :=
  5 ≤ years ∧ years ≤ 10 ∧ years = prescribedYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 지역의사선발전형 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제6조제2항. 학비등의 지원 중단 및 반환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제2항제2호. 학비등의 지원 중단 및 반환 등 중 ‘3년 이내’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제1항. 의무복무 중 ‘10년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제7조제4항. 의무복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제2항. 계약형 지역의사의 계약절차 및 계약기간 등 중 ‘5년 이상 10년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제13조. 지역의사에 대한 지원 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제3항. 자료제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 면허정지 등 중 ‘3회 이상’. -/
abbrev bound17p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RegionalDoctors
