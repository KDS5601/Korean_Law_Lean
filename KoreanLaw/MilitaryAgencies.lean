import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군 책임운영기관의 지정ㆍ운영에 관한 법률 -/

namespace KoreanLaw.MilitaryAgencies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«군 책임운영기관» : LegalTerm .militaryAgencies :=
  ⟨"군 책임운영기관", "제2조", "이 법에서 \"군 책임운영기관\"이란 국군이 수행하는 업무 중 국방목표를 효율적으로 달성하기 위하여 경쟁원리에 따라 운영하는 것이 바람직한 업무에 대하여 군 책임운영기관의 장(이하 \"기관장\"이라 한다)에게 행정 및 재정상의 자율성을 부여하고 그 운영성과에 대하여 책임을 지도록 하는 국군의 부대 및 기관을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«군 책임운영기관운영심의회» : Institution .militaryAgencies :=
  ⟨"군 책임운영기관운영심의회", "제12조제1항", .required, "군 책임운영기관의 사업성과의 평가와 그 밖에 군 책임운영기관의 운영에 관한 중요 사항을 심의하기 위하여 국방부장관 및 참모총장 소속으로 각각 군 책임운영기관운영심의회(이하 \"심의회\"라 한다)를 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«군 책임운영기관운영위원회» : Institution .militaryAgencies :=
  ⟨"군 책임운영기관운영위원회", "제13조제1항", .required, "군 책임운영기관의 지정 및 해제 여부, 군 책임운영기관 관련 제도의 개선 등에 관한 중요 사항을 심의ㆍ평가하기 위하여 국방부장관 소속으로 군 책임운영기관운영위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의2제1항. 국방부장관의 군 책임운영기관 중기관리계획 수립 단위. -/
abbrev mediumPlan (established : Prop) (years : Nat) : Prop :=
  established ∧ years = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 군 책임운영기관의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조의2제2항. 중기관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조제3항. 군 책임운영기관운영심의회 중 ‘9명 이내’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제12조제3항. 군 책임운영기관운영심의회 중 ‘15명 이내’. -/
abbrev bound12p3n2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제4항. 군 책임운영기관운영심의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 군 책임운영기관운영위원회 중 ‘15명 이내’. -/
abbrev bound13p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제13조제5항. 군 책임운영기관운영위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.MilitaryAgencies
