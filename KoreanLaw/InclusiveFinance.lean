import KoreanLaw.Core

/-! 서민의 금융생활 지원에 관한 법률 -/

namespace KoreanLaw.InclusiveFinance

/-- 제9조제1항. 서민금융진흥원 운영위원회 위원장 수와 위원장 포함 총원. -/
abbrev committee (chairs total : Nat) : Prop :=
  chairs = 1 ∧ total = 11

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제10조제4항. 운영위원회의 운영 중 ‘3분의 1 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제10조제5항. 운영위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes10p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제11조제1항. 임원 중 ‘6명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 6

/-- 제13조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 관리위원회의 운영 중 ‘3분의 1이상’. -/
abbrev ratio21p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제22조. 관리위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 관리위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제4항. 사업연도 및 예산ㆍ결산 중 ‘3개월 이내’. -/
abbrev bound30p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조제3항. 보증관계의 성립 중 ‘60일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제51조. 채권자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제3항. 구상권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems59p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제64조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 위원회의 회의 중 ‘3분의 1 이상’. -/
abbrev ratio66p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제66조제2항. 위원회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes66p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제69조제3항. 업무계획서 등의 제출 등 중 ‘3개월 이내’. -/
abbrev bound69p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제71조제2항. 채무조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제3항. 자료제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제85조. 벌칙 중 ‘2년 이하’. -/
abbrev bound85 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제86조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제86조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InclusiveFinance
