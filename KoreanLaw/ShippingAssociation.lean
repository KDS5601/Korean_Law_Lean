import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국해운조합법 -/

namespace KoreanLaw.ShippingAssociation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .shippingAssociation :=
  ⟨"인사추천위원회", "제22조의2제1항", .required, "조합에 다음 각 호의 사람을 추천하기 위하여 인사추천위원회를 둔다.\n1. 이사장\n2. 상무이사\n3. 제22조제6항에 따라 선출되는 조합원이 아닌 이사\n4. 제22조제7항 단서에 따라 선출되는 감사"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 직위별 임기 및 해당 직위의 연임 상한. -/
abbrev tenure (president vicePresident chair executive director auditor : Prop) (years renewals :
    Nat) : Prop :=
  ((president ∨ vicePresident ∨ chair ∨ executive ∨ director) → years = 3 ∧ renewals ≤ 1) ∧ (auditor → years = 2)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 조합의 설립 중 ‘3분의 2 이상’. -/
abbrev ratio9p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 조합의 설립 중 ‘3분의 2 이상’. -/
abbrev ratio9p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 조합의 설립 중 ‘3분의 2 이상’. -/
abbrev ratio9p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems10 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제13조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조의2제1항. 준조합원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제7항. 총회 중 ‘매년’의 주기. -/
abbrev annual16p7 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 소집 요구 중 ‘5분의 1 이상’. -/
abbrev ratio17p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제17조제2항. 소집 요구 중 ‘10일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제3항. 소집 요구 중 ‘5일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제19조. 정족수 중 ‘3분의 2 이상’. -/
abbrev ratio19 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제20조. 의결권의 대리 중 ‘2명 이상’. -/
abbrev bound20 (people : Nat) : Prop :=
  people ≥ 2

/-- 제22조제1항제4호. 임원 중 ‘3인 이내’. -/
abbrev bound22p1i4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제22조제1항제5호. 임원 중 ‘9명 이내’. -/
abbrev bound22p1i5 (people : Nat) : Prop :=
  people ≤ 9

/-- 제28조제1항제6호. 이사회의 의결사항 중 ‘3분의 1 이상’. -/
abbrev ratio28p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제36조. 국고 보조 중 ‘매년’의 주기. -/
abbrev annual36 (years : Nat) : Prop :=
  years = 1

/-- 제39조제4항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항제4호. 해산 중 ‘3분의 1 미만’. -/
abbrev ratio42p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 1 * base

/-- 제44조. 설립등기 중 ‘2주 이내’. -/
abbrev bound44 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제47조. 벌칙 중 ‘10년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제48조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.ShippingAssociation
