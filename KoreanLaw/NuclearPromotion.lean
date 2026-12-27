import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력 진흥법 -/

namespace KoreanLaw.NuclearPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«원자력» : LegalTerm .nuclearPromotion :=
  ⟨"원자력", "제2조제1호", "“원자력”(原子力)이란 「원자력안전법」 제2조제1호에 따른 원자력을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원자로» : LegalTerm .nuclearPromotion :=
  ⟨"원자로", "제2조제2호", "“원자로”(原子爐)란 「원자력안전법」 제2조제8호에 따른 원자로를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사용후핵연료처리» : LegalTerm .nuclearPromotion :=
  ⟨"사용후핵연료처리", "제2조제3호", "“사용후핵연료처리”란 「원자력안전법」 제2조제14호에 따른 사용후핵연료처리를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«방사성폐기물» : LegalTerm .nuclearPromotion :=
  ⟨"방사성폐기물", "제2조제4호", "“방사성폐기물”이란 「원자력안전법」 제2조제18호에 따른 방사성폐기물을 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«원자력진흥위원회» : Institution .nuclearPromotion :=
  ⟨"원자력진흥위원회", "제3조", .required, "원자력이용에 관한 중요 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 원자력진흥위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 원자력진흥종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제21조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중 공무원이 아닌 사람 및 제16조에 따라 위탁을 받아 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 위원회의 구성 중 ‘9명 이상 11명 이하’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 11

/-- 제9조제1항. 원자력진흥종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 원자력진흥종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조제1항. 종합계획의 시행 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제1항. 원자력연구개발사업의 추진 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 원자력연구개발사업 비용의 부담 중 ‘15일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제13조제6항. 원자력연구개발사업 비용의 부담 중 ‘60일 이내’. -/
abbrev bound13p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제7항. 원자력연구개발사업 비용의 부담 중 ‘15일 이내’. -/
abbrev bound13p7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조제1항. 강제징수 중 ‘7일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제3항. 강제징수 중 ‘10일 이상 60일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 60

/-- 제22조. 벌칙 중 ‘10년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 10

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.NuclearPromotion
