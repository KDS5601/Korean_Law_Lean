import KoreanLaw.Core

/-! 의료ㆍ요양 등 지역 돌봄의 통합지원에 관한 법률 -/

namespace KoreanLaw.IntegratedCare

/-- 제10조제2항. 통합지원 대상자 발굴 시 사전 설명과 동의. -/
abbrev outreach (seekingRecipients explained priorConsent : Prop) : Prop :=
  seekingRecipients → explained ∧ priorConsent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 통합지원 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 통합지원 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 지역계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 지역계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제1항. 추진성과의 평가 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제5항. 신청ㆍ발굴 및 조사 등 중 ‘1회 이상’. -/
abbrev bound10p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제5항. 신청ㆍ발굴 및 조사 등 중 ‘매년’의 주기. -/
abbrev annual10p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 퇴원환자 등의 연계 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 통합지원정보시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제3항. 정보의 제공ㆍ활용 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 벌칙 중 ‘5년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.IntegratedCare
