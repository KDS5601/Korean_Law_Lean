import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경륜ㆍ경정법 -/

namespace KoreanLaw.CycleRacing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경륜» : LegalTerm .cycleRacing :=
  ⟨"경륜", "제2조제1호", "“경륜”이란 자전거 경주에 대한 승자투표권(勝者投票券)을 발매하고 경주 결과를 맞힌 사람에게 환급금을 내주는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경정» : LegalTerm .cycleRacing :=
  ⟨"경정", "제2조제2호", "“경정”이란 모터보트 경주에 대한 승자투표권을 발매하고 경주 결과를 맞힌 사람에게 환급금을 내주는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«승자투표권» : LegalTerm .cycleRacing :=
  ⟨"승자투표권", "제2조제3호", "“승자투표권”이란 경륜 또는 경정에서 경주 결과를 맞혀 환급금을 교부받기를 원하는 사람의 청구에 따라 경륜사업자 또는 경정사업자가 발매[「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 이용한 발매를 포함한다. 이하 같다]하는 승자투표 방법ㆍ선수번호 및 금액 등이 적혀 있는 표(전자적 형태를 포함한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환급금» : LegalTerm .cycleRacing :=
  ⟨"환급금", "제2조제4호", "“환급금”이란 경륜선수 또는 경정선수의 도착 순위가 확정되었을 때 경륜사업자나 경정사업자가 승자투표권 발매 금액 중에서 발매이익금(發賣利益金) 및 각종 세금 등을 뺀 후 경주 결과를 맞힌 사람 또는 승자투표권을 구매한 사람에게 내주는 금액을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«단위투표금액» : LegalTerm .cycleRacing :=
  ⟨"단위투표금액", "제2조제5호", "“단위투표금액”이란 승자투표권 발매의 기본단위로서 최저발매금액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«구매권» : LegalTerm .cycleRacing :=
  ⟨"구매권", "제2조제6호", "“구매권”이란 승자투표권과 교환할 수 있도록 금액, 고유번호 및 소멸시효 등을 기재하여 경륜사업자 또는 경정사업자가 발행한 표를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 구매권의 교환ㆍ환매권 소멸시효. -/
abbrev exchangeRight (yearOfNonexercise extinct : Prop) : Prop :=
  yearOfNonexercise → extinct

/-- 제6조. 경주장 설치허가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 경륜 및 경정의 시행 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 경주장의 설치 등 중 ‘1년 이내’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항제3호. 승자투표 방법 중 ‘5명 이상 7명 이하’. -/
abbrev bound11p1i3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제11조제1항제3호. 승자투표 방법 중 ‘8명 이상’. -/
abbrev bound11p1i3n2 (people : Nat) : Prop :=
  people ≥ 8

/-- 제12조제4항. 환급금 중 ‘10원 미만’(원 단위). -/
abbrev amount12p4 (won : Nat) : Prop :=
  won < 10

/-- 제12조제4항. 환급금 중 ‘5원 미만’(원 단위). -/
abbrev amount12p4n2 (won : Nat) : Prop :=
  won < 5

/-- 제13조제1항. 투표의 무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 경주사업의 위탁 중 ‘매년’의 주기. -/
abbrev annual19p3 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 유사행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 유사행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 유사행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 승자투표권의 구매 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제26조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조. 벌칙 중 ‘5년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제29조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제30조. 벌칙 중 ‘5년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 10

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CycleRacing
