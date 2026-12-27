import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방송문화진흥회법 -/

namespace KoreanLaw.BroadcastFoundation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조의3제1항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제10조의3제1항» : Institution .broadcastFoundation :=
  ⟨"사장후보국민추천위원회", "제10조의3제1항", .required, "이사회에 진흥회가 최다출자자인 방송사업자의 사장후보자를 추천하기 위한 위원회(이하 “사장후보국민추천위원회”라 한다)를 둔다."⟩

/-- 제10조의3제7항. 설치 선언. -/
def «설치».«사장후보국민추천위원회_제10조의3제7항» : Institution .broadcastFoundation :=
  ⟨"사장후보국민추천위원회", "제10조의3제7항", .required, "이사회는 특별한 사유가 없으면 사장의 임기만료 90일 전까지 사장후보국민추천위원회를 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 진흥회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제4조제3항. 정관 중 ‘30일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제4항. 임원 중 ‘14일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제8조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제4항. 이사회의 구성 중 ‘14일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제4항. 이사회의 구성 중 ‘5분의 3 이상’. -/
abbrev ratio9p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제9조제5항. 이사회의 구성 중 ‘14일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제5항. 이사회의 구성 중 ‘14일 이내’. -/
abbrev bound9p5n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제5항. 이사회의 구성 중 ‘2명 이상’. -/
abbrev bound9p5n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조의2제1항. 진흥회가 최다출자자인 방송사업자의 사장 추천 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의3제2항. 사장후보국민추천위원회 설치 등 중 ‘100명 이상’. -/
abbrev bound10s3p2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제10조의3제5항. 사장후보국민추천위원회 설치 등 중 ‘3명 이하’. -/
abbrev bound10s3p5 (people : Nat) : Prop :=
  people ≤ 3

/-- 제10조의3제6항. 사장후보국민추천위원회 설치 등 중 ‘100명 이상’. -/
abbrev bound10s3p6 (people : Nat) : Prop :=
  people ≥ 100

/-- 제15조제2항. 예산 및 결산 등 중 ‘2개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 2

end KoreanLaw.BroadcastFoundation
