import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국교육방송공사법 -/

namespace KoreanLaw.EducationBroadcast

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제14조의2제1항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제14조의2제1항» : Institution .educationBroadcast :=
  ⟨"사장후보국민추천위원회", "제14조의2제1항", .required, "이사회에 공사의 사장후보자를 추천하기 위한 위원회(이하 “사장후보국민추천위원회”라 한다)를 둔다."⟩

/-- 제14조의2제7항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제14조의2제7항» : Institution .educationBroadcast :=
  ⟨"사장후보국민추천위원회", "제14조의2제7항", .required, "이사회는 특별한 사유가 없으면 사장의 임기만료 90일 전까지 사장후보국민추천위원회를 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의2제7항. 이사회의 사장 임기만료 전 사장후보국민추천위원회 구성 시기. -/
abbrev recommendation (specialReason formed : Prop) (daysBeforeEnd : Nat) : Prop :=
  ¬specialReason → formed ∧ daysBeforeEnd ≥ 90

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관의 기재사항 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제5조제3항. 정관의 기재사항 중 ‘30일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제2항. 임원의 임기 중 ‘30일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제3항. 이사회의 설치 및 운영 중 ‘14일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조제7항. 이사회의 설치 및 운영 중 ‘14일 이내’. -/
abbrev bound13p7 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조제7항. 이사회의 설치 및 운영 중 ‘5분의 3 이상’. -/
abbrev ratio13p7 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제13조제8항. 이사회의 설치 및 운영 중 ‘14일 이내’. -/
abbrev bound13p8 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조제8항. 이사회의 설치 및 운영 중 ‘14일 이내’. -/
abbrev bound13p8n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조제8항. 이사회의 설치 및 운영 중 ‘2명 이상’. -/
abbrev bound13p8n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조의2제2항. 사장후보국민추천위원회의 설치 등 중 ‘100명 이상’. -/
abbrev bound14s2p2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제14조의2제5항. 사장후보국민추천위원회의 설치 등 중 ‘3명 이하’. -/
abbrev bound14s2p5 (people : Nat) : Prop :=
  people ≤ 3

/-- 제14조의2제6항. 사장후보국민추천위원회의 설치 등 중 ‘100명 이상’. -/
abbrev bound14s2p6 (people : Nat) : Prop :=
  people ≥ 100

/-- 제20조제2항. 예산의 편성 중 ‘2개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제23조제1항. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제23조제3항. 결산서의 제출 중 ‘매년’의 주기. -/
abbrev annual23p3 (years : Nat) : Prop :=
  years = 1

/-- 제27조. 벌칙 중 ‘2년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EducationBroadcast
