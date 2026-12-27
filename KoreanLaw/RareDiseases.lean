import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 희귀질환관리법 -/

namespace KoreanLaw.RareDiseases

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«희귀질환» : LegalTerm .rareDiseases :=
  ⟨"희귀질환", "제2조제1호", "\"희귀질환\"이란 유병(有病)인구가 2만명 이하이거나 진단이 어려워 유병인구를 알 수 없는 질환으로 보건복지부령으로 정한 절차와 기준에 따라 정한 질환을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희귀질환관리» : LegalTerm .rareDiseases :=
  ⟨"희귀질환관리", "제2조제2호", "\"희귀질환관리\"란 희귀질환의 예방, 진단, 치료 등을 목적으로 하는 제반 활동을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«희귀질환관리위원회» : Institution .rareDiseases :=
  ⟨"희귀질환관리위원회", "제7조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 희귀질환관리위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획의 수립 및 평가에 관한 사항\n2. 희귀질환 등록 및 지원에 관한 주요 사항\n3. 희귀질환 조사 및 연구에 관한 주요 사항\n4. 그 밖에 보건복지부장관이 부의하는 사항"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«희귀질환지원센터» : Institution .rareDiseases :=
  ⟨"희귀질환지원센터", "제8조제1항", .required, "효과적인 희귀질환관리를 위하여 질병관리청에 희귀질환지원센터를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 희귀질환 극복의 날 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 희귀질환관리종합계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 희귀질환관리종합계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제4항. 희귀질환관리종합계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 희귀질환관리위원회 중 ‘15인 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제2항. 희귀질환 등록통계사업 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 희귀질환전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 희귀질환전문기관의 지정 등 중 ‘2년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제4항. 의약품 등 생산 및 판매 지원 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘3년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.RareDiseases
