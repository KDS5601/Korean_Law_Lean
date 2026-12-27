import KoreanLaw.Core

/-! 도서관법 -/

namespace KoreanLaw.Libraries

/-- 제12조제1항. 국가도서관위원회의 위원장 수 및 위원장을 포함한 위원 정원. -/
abbrev membership (chairs members : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ members ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제4항. 국가도서관위원회의 설치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 국가도서관위원회의 구성 중 ‘30명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제13조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 도서관발전종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제2항. 도서관발전종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제1항. 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제3항. 광역도서관위원회의 설치 등 중 ‘15명 이내’. -/
abbrev bound17p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제17조제4항. 광역도서관위원회의 설치 등 중 ‘2명 이상’. -/
abbrev bound17p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제1항. 도서관자료의 납본 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 온라인 자료의 수집 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제3항. 국립장애인도서관의 설치 등 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 광역대표도서관을 위한 도서관자료 제출 중 ‘30일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제4항. 등록 등 중 ‘30일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound38p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항. 도서관의 날 중 ‘매년’의 주기. -/
abbrev annual42p1 (years : Nat) : Prop :=
  years = 1

/-- 제44조. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 보고 등 중 ‘매년’의 주기. -/
abbrev annual49p1 (years : Nat) : Prop :=
  years = 1

/-- 제49조제2항. 보고 등 중 ‘7일 이내’. -/
abbrev bound49p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Libraries
