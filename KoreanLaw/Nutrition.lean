import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민영양관리법 -/

namespace KoreanLaw.Nutrition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식생활» : LegalTerm .nutrition :=
  ⟨"식생활", "제2조제1호", "\"식생활\"이란 식문화, 식습관, 식품의 선택 및 소비 등 식품의 섭취와 관련된 모든 양식화된 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«영양관리» : LegalTerm .nutrition :=
  ⟨"영양관리", "제2조제2호", "\"영양관리\"란 적절한 영양의 공급과 올바른 식생활 개선을 통하여 국민이 질병을 예방하고 건강한 상태를 유지하도록 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«영양관리사업» : LegalTerm .nutrition :=
  ⟨"영양관리사업", "제2조제3호", "\"영양관리사업\"이란 국민의 영양관리를 위하여 생애주기 등 영양관리 특성을 고려하여 실시하는 교육ㆍ상담 등의 사업을 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«영양사협회» : Institution .nutrition :=
  ⟨"영양사협회", "제22조제1항", .optional, "영양사는 영양에 관한 연구, 영양사의 윤리 확립 및 영양사의 권익증진 및 자질향상을 위하여 대통령령으로 정하는 바에 따라 영양사협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국민영양관리기본계획 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 국민영양관리기본계획 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 국민영양관리시행계획 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 영양관리를 위한 영양 및 식생활 조사 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 영양관리를 위한 영양 및 식생활 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 영양사의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제1항. 실태 등의 신고 중 ‘3년마다’. -/
abbrev cycle20s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제21조제1항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항제3호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound21p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조제2항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의2제2항. 임상영양사의 자격취소 등 중 ‘3회 이상’. -/
abbrev bound23s2p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Nutrition
