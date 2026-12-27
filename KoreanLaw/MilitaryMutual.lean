import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인공제회법 -/

namespace KoreanLaw.MilitaryMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .militaryMutual :=
  ⟨"운영위원회", "제8조제1항", .required, "공제회에는 의결기관으로서 대의원회와 운영위원회를 두고, 집행기관으로서 이사장과 이사를 두며, 감사기관(監査機關)으로서 감사(監事)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 군인공제회의 결산보고서·재산목록·재무상태표·손익계산서 작성과 대의원회 의결 후 국방부장관 보고. -/
abbrev settlement (fourDocuments delegatesResolved reportedToDefense : Prop) (monthsFromYearEnd :
    Nat) : Prop :=
  fourDocuments ∧ delegatesResolved ∧ reportedToDefense ∧ monthsFromYearEnd ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제7조제2항. 회원의 자격 및 권리ㆍ의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 회원의 자격 및 권리ㆍ의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제4항. 회원의 자격 및 권리ㆍ의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항. 대의원회 중 ‘매년’의 주기. -/
abbrev annual9p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 대의원회 중 ‘10일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제4항제1호. 대의원회 중 ‘3분의 1 이상’. -/
abbrev ratio9p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제11조제2호. 임원의 정수 중 ‘5명 이내’. -/
abbrev bound11i2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제11조제3호. 임원의 정수 중 ‘2명 이내’. -/
abbrev bound11i3 (people : Nat) : Prop :=
  people ≤ 2

/-- 제12조제4항. 임원의 선출 및 임기 등 중 ‘1년 이상’. -/
abbrev bound12p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제4항. 임원의 선출 및 임기 등 중 ‘1년 미만’. -/
abbrev bound12p4n2 (years : Nat) : Prop :=
  years < 1

/-- 제17조제2항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MilitaryMutual
