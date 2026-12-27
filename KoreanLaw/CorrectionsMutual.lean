import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교정공제회법 -/

namespace KoreanLaw.CorrectionsMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .correctionsMutual :=
  ⟨"운영위원회", "제7조제1항", .required, "공제회는 의결기관으로서 대의원회와 운영위원회를 두고, 집행기관으로서 이사장과 이사를 두며, 감사기관(監査機關)으로서 감사(監事)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제2항. 교정공제회의 결산 서류 4종 작성과 대의원회 승인 후 법무부장관 보고. -/
abbrev accounts (fourStatements delegatesApproved justiceMinisterInformed : Prop) (monthsFromYearEnd
    : Nat) : Prop :=
  fourStatements ∧ delegatesApproved ∧ justiceMinisterInformed ∧ monthsFromYearEnd ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제5조제1항. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 대의원회 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 대의원회 중 ‘14일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제5항제1호. 대의원회 중 ‘3분의 1 이상’. -/
abbrev ratio9p5i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제18조제2항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.CorrectionsMutual
