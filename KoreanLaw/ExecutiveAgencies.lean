import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 책임운영기관의 설치ㆍ운영에 관한 법률 -/

namespace KoreanLaw.ExecutiveAgencies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«책임운영기관» : LegalTerm .executiveAgencies :=
  ⟨"책임운영기관", "제2조제1항", "이 법에서 “책임운영기관”이란 정부가 수행하는 사무 중 공공성(公共性)을 유지하면서도 경쟁 원리에 따라 운영하는 것이 바람직하거나 전문성이 있어 성과관리를 강화할 필요가 있는 사무에 대하여 책임운영기관의 장에게 행정 및 재정상의 자율성을 부여하고 그 운영 성과에 대하여 책임을 지도록 하는 행정기관을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«소속책임운영기관운영심의회» : Institution .executiveAgencies :=
  ⟨"소속책임운영기관운영심의회", "제12조제1항", .required, "소속책임운영기관의 사업성과를 평가하고 소속책임운영기관의 운영에 관한 중요 사항을 심의하기 위하여 중앙행정기관의 장의 소속으로 소속책임운영기관운영심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«중앙책임운영기관운영심의회» : Institution .executiveAgencies :=
  ⟨"중앙책임운영기관운영심의회", "제43조제1항", .required, "중앙책임운영기관의 사업성과를 평가하고 기관의 운영에 관한 중요 사항을 심의하기 위하여 중앙책임운영기관의 장 소속으로 중앙책임운영기관운영심의회(이하 “운영심의회”라 한다)를 둔다."⟩

/-- 제49조제1항. 설치 선언. -/
def «설치».«책임운영기관운영위원회» : Institution .executiveAgencies :=
  ⟨"책임운영기관운영위원회", "제49조제1항", .required, "책임운영기관의 존속 여부 및 제도의 개선 등에 관한 중요 사항을 심의하기 위하여 행정안전부장관 소속으로 책임운영기관운영위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제3항. 기본운영규정 개정 시 소속 중앙행정기관장 통보와 제2항제2호 승인 예외. -/
abbrev operatingRules (amended priorApproval notified : Prop) : Prop :=
  amended ∧ ¬priorApproval → notified

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 중기관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제3항. 기관장의 임용 중 ‘2년 이상’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제8조의2제3항. 기관장의 면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 기본운영규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 소속책임운영기관운영심의회 중 ‘9명 이내’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제43조제3항. 중앙책임운영기관운영심의회 중 ‘9명 이내’. -/
abbrev bound43p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제50조제1항. 위원회의 구성 및 운영 중 ‘15명 이내’. -/
abbrev bound50p1 (people : Nat) : Prop :=
  people ≤ 15

end KoreanLaw.ExecutiveAgencies
