import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고독사 예방 및 관리에 관한 법률 -/

namespace KoreanLaw.LonelyDeaths

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«고독사» : LegalTerm .lonelyDeaths :=
  ⟨"고독사", "제2조", "이 법에서 “고독사”란 가족, 친척 등 주변 사람들과 단절된 채 사회적 고립상태로 생활하던 사람이 자살ㆍ병사 등으로 임종하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 고독사 예방 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 고독사 예방 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 계획수립 등을 위한 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 고독사 실태조사 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제3항. 고독사 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제3항. 고독사위기대응시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제2항. 고독사 예방 협의회 중 ‘20명 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제14조제3항. 고독사 예방 협의회 중 ‘2분의 1 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제14조제3항제2호. 고독사 예방 협의회 중 ‘2명 이상’. -/
abbrev bound14p3i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제1항. 고독사 예방을 위한 상담ㆍ교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제21조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.LonelyDeaths
