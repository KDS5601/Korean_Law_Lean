import KoreanLaw.Core

/-! 공공재정 부정청구 금지 및 부정이익 환수 등에 관한 법률 -/

namespace KoreanLaw.PublicFundsRecovery

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound9p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제11조제1항. 제재부가금의 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 명단 공표 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제16조제1항제1호. 명단 공표 중 ‘2회 이상’. -/
abbrev bound16p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제16조제1항제2호. 명단 공표 중 ‘3천만원 이상’(원 단위). -/
abbrev amount16p1i2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제17조. 부정청구등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 신고자 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제3항. 신고자등의 비밀보장 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제3항. 책임의 감면 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제2항. 신고자 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 신고자 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2. 공소제기 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2. 공소제기 등의 통보 중 ‘10일 이내’. -/
abbrev bound24s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제1항. 이행실태의 점검 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조. 인적사항 공개 등 금지 위반의 죄 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 인적사항 공개 등 금지 위반의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조의2제1항. 부정청구등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제1항. 부정청구등의 죄 중 ‘3년 이하’. -/
abbrev bound28s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조의2제1항. 부정청구등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조의2제2항. 부정청구등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제2항. 부정청구등의 죄 중 ‘1년 이하’. -/
abbrev bound28s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제2항. 부정청구등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 신고 방해 등의 죄 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 신고 방해 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 조치 요구에 대한 불이행의 죄 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 조치 요구에 대한 불이행의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PublicFundsRecovery
