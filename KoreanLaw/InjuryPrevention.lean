import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 손상 예방 및 관리에 관한 법률 -/

namespace KoreanLaw.InjuryPrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«손상» : LegalTerm .injuryPrevention :=
  ⟨"손상", "제2조제1호", "“손상”이란 질병을 제외한 각종 사고, 재해 또는 중독 등 외부적인 위험요인에 의하여 발생하는 신체적ㆍ정신적 건강상의 문제 또는 그 후유증을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«손상관리» : LegalTerm .injuryPrevention :=
  ⟨"손상관리", "제2조제2호", "“손상관리”란 손상을 초래하는 위험요인을 보건의료적으로 규명하고 이를 감시ㆍ통제함으로써 손상을 예방하고 관리하기 위한 모든 활동을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가손상관리위원회» : Institution .injuryPrevention :=
  ⟨"국가손상관리위원회", "제7조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 질병관리청장 소속으로 국가손상관리위원회(이하 “위원회”라 한다)를 둔다.\n1. 국가손상관리 체계 및 제도에 관한 사항\n2. 종합계획의 수립ㆍ변경 및 평가에 관한 사항\n3. 연도별 시행계획에 관한 사항\n4. 손상관리사업의 예산에 관한 중요사항\n5. 그 밖에 손상관리사업에 관한 중요사항으로서 위원장이 심의에 부치는 사항"⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«중앙손상관리센터» : Institution .injuryPrevention :=
  ⟨"중앙손상관리센터", "제12조제1항", .optional, "질병관리청장은 효과적인 손상관리를 위하여 중앙손상관리센터를 설치ㆍ운영할 수 있다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«지역손상관리센터» : Institution .injuryPrevention :=
  ⟨"지역손상관리센터", "제13조제1항", .optional, "시ㆍ도지사는 손상관리에 관한 다음 각 호의 업무를 수행하기 위하여 질병관리청장과 협의하여 지역손상관리센터를 설치ㆍ운영할 수 있다.\n1. 손상연구사업 및 손상조사통계사업 지원\n2. 관할 구역 내 손상 위험요인 확인 및 감시ㆍ통제\n3. 손상예방 관련 교육ㆍ홍보\n4. 손상원인조사 지원\n5. 손상관리 전문인력에 대한 교육ㆍ훈련\n6. 그 밖에 시ㆍ도지사가 손상관리에 필요하다고 인정하는 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 손상관리 종합계획 5년 주기와 제정·중요 변경 시 국가손상관리위원회 심의. -/
abbrev plan (years : Nat) (initialReview materialChange changeReview : Prop) : Prop :=
  years = 5 ∧ initialReview ∧ (materialChange → changeReview)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 손상예방의 날 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 손상관리종합계획 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 손상관리종합계획 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제4항. 손상관리종합계획 수립 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제5항. 손상관리종합계획 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 국가손상관리위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제2항. 손상조사통계사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 손상조사통계사업 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제3항. 중앙손상관리센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 지역손상관리센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조. 벌칙 중 ‘3년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.InjuryPrevention
