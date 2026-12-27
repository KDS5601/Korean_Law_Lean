import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국과학기술원법 -/

namespace KoreanLaw.Kaist

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제16조의2제1항. 설치 선언. -/
def «설치».«교원인사위원회» : Institution .kaist :=
  ⟨"교원인사위원회", "제16조의2제1항", .required, "과학기술원의 교원의 임용 등 인사에 관한 중요사항을 심의하기 위하여 교원인사위원회(이하 “교원인사위원회”라 한다)를 둔다. 과학영재학교에는 과학영재학교 교원인사위원회(이하 “과학영재학교 교원인사위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제4항. 제3항 통지를 받은 교원의 총장에 대한 재임용 심의 신청 기한. -/
abbrev reappointment (notified seeksReappointment appliedToPresident : Prop) (daysFromNotice : Nat)
    : Prop :=
  notified ∧ seeksReappointment → appliedToPresident ∧ daysFromNotice ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제1항. 임원 중 ‘20명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제14조의2제1항제5호. 평의원회 중 ‘3분의 1 이상’. -/
abbrev ratio14s2p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제14조의2제2항. 평의원회 중 ‘11명 이상’. -/
abbrev bound14s2p2 (people : Nat) : Prop :=
  people ≥ 11

/-- 제15조의4제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle15s4p2 (years : Nat) : Prop :=
  years = 3

/-- 제15조의4제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제4항. 교원의 임면 중 ‘15일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조제7항. 교원의 임면 중 ‘30일 이내’. -/
abbrev bound16p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Kaist
