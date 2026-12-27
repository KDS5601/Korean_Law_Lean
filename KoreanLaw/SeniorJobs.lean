import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노인 일자리 및 사회활동 지원에 관한 법률 -/

namespace KoreanLaw.SeniorJobs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노인일자리» : LegalTerm .seniorJobs :=
  ⟨"노인일자리", "제2조제1호", "“노인일자리”란 사회적으로 유용한 가치를 창출하면서 노인의 능력과 적성에 맞으며 건강증진, 사회참여 및 소득증대의 효과를 얻을 수 있는 재정지원 일자리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«노인사회활동» : LegalTerm .seniorJobs :=
  ⟨"노인사회활동", "제2조제2호", "“노인사회활동”이란 노인이 자기만족과 성취감 향상 및 지역사회 공익증진을 위하여 자발적으로 참여하는 봉사 성격의 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«노인 일자리 및 사회활동» : LegalTerm .seniorJobs :=
  ⟨"노인 일자리 및 사회활동", "제2조제3호", "“노인 일자리 및 사회활동”이란 노인일자리 및 노인사회활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«노인 일자리 및 사회활동 지원» : LegalTerm .seniorJobs :=
  ⟨"노인 일자리 및 사회활동 지원", "제2조제4호", "“노인 일자리 및 사회활동 지원”이란 노인에게 노인 일자리 및 사회활동의 기회를 제공함으로써 노인의 소득, 건강 및 복지를 증진시키는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«노인 일자리 및 사회활동 지원 대상 노인» : LegalTerm .seniorJobs :=
  ⟨"노인 일자리 및 사회활동 지원 대상 노인", "제2조제5호", "“노인 일자리 및 사회활동 지원 대상 노인”(이하 “노인”이라 한다)이란 대통령령으로 정하는 연령 및 기준에 해당하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 노인 일자리 및 사회활동 지원에 이 법을 적용하는 원칙. -/
abbrev defaultRule (support otherSpecialRule : Prop) : Prop :=
  support ∧ ¬otherSpecialRule

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제1항. 노인친화기업ㆍ기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 참여자 보호 중 ‘매년’의 주기. -/
abbrev annual23p2 (years : Nat) : Prop :=
  years = 1

/-- 제25조제1항. 자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeniorJobs
