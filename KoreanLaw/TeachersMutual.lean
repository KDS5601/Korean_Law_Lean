import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국교직원공제회법 -/

namespace KoreanLaw.TeachersMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .teachersMutual :=
  ⟨"운영위원회", "제10조제1항", .required, "공제회에 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제4항. 한국교직원공제회 이사장의 임시대의원회 소집과 대의원 3분의 1 이상 요구 시 2주 기한. -/
abbrev specialMeeting (necessary convened : Prop) (delegates requests days : Nat) : Prop :=
  (necessary → convened) ∧ (delegates > 0 ∧ 3 * requests ≥ delegates → convened ∧ days ≤ 14)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제7조의2제1항. 회원자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제7조의2제2항. 회원자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 item3 item4 item5 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제7조의2제4항. 회원자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 대의원회 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 대의원회 중 ‘3분의 1 이상’. -/
abbrev ratio8p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제14조. 임원 중 ‘4명 이내’. -/
abbrev bound14 (people : Nat) : Prop :=
  people ≤ 4

/-- 제14조. 임원 중 ‘2명 이내’. -/
abbrev bound14n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TeachersMutual
