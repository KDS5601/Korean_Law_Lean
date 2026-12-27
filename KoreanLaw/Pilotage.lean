import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도선법 -/

namespace KoreanLaw.Pilotage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도선» : LegalTerm .pilotage :=
  ⟨"도선", "제2조제1호", "“도선”이란 도선구에서 도선사가 선박에 승선하여 그 선박을 안전한 수로로 안내하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도선사» : LegalTerm .pilotage :=
  ⟨"도선사", "제2조제2호", "“도선사”란 일정한 도선구에서 도선업무를 할 수 있는 도선사면허를 받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도선수습생» : LegalTerm .pilotage :=
  ⟨"도선수습생", "제2조제3호", "“도선수습생”이란 제15조에 따른 도선수습생 전형시험에 합격한 후 일정한 도선구에 배치되어 도선에 관한 실무수습을 받고 있는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 도선사에 대한 처분 통지와 통지 수령일부터 면허증 반납. -/
abbrev surrender (revoked suspended ministerNotifiesPilot pilotNotified licenseReturned : Prop)
    (days : Nat) : Prop :=
  ((revoked ∨ suspended) → ministerNotifiesPilot) ∧ (pilotNotified → licenseReturned ∧ days ≤ 30)

/-- 제9조제2항. 면허를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제6항. 도선사면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조. 도선사면허의 요건 등 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제1호. 도선사면허의 요건 등 중 ‘3년 이상’. -/
abbrev bound5i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조제1호. 도선사면허의 요건 등 중 ‘5년 이내’. -/
abbrev bound5i1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조제1호. 도선사면허의 요건 등 중 ‘1년 이상’. -/
abbrev bound5i1n3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의2제6항. 도선사면허의 유효기간 및 갱신 중 ‘1년 이상’. -/
abbrev bound6s2p6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제2항. 신체검사 중 ‘3개월 이내’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 신체검사 중 ‘3개월 이내’. -/
abbrev bound8p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제9조제1항. 면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제3항. 면허의 취소 등 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제4항. 면허의 취소 등 중 ‘4개월 이내’. -/
abbrev bound9p4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제14조제1항. 도선사의 수급계획 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 도선 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 도선 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 강제 도선 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 강제 도선 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제39조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound39s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제41조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조제1항제2호. 과태료 중 ‘30일 이내’. -/
abbrev bound41p1i2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.Pilotage
