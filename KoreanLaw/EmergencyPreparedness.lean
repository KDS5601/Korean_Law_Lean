import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비상대비에 관한 법률 -/

namespace KoreanLaw.EmergencyPreparedness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인력자원» : LegalTerm .emergencyPreparedness :=
  ⟨"인력자원", "제2조제1호", "“인력자원”이란 다음 각 목의 사람을 말한다.\n가. 대한민국 국민으로서 제11조에 따라 중점관리대상으로 지정된 업체에 종사하는 사람\n나. 「국가기술자격법」이나 그 밖의 법령(외국의 법령을 포함한다)에 따른 기술면허 또는 자격을 취득한 사람이나 과학기술자인 대한민국 국민으로서 19세가 되는 해의 1월 1일부터 60세가 되는 해의 12월 31일까지의 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물적자원» : LegalTerm .emergencyPreparedness :=
  ⟨"물적자원", "제2조제2호", "“물적자원”이란 전시ㆍ사변이나 이에 준하는 비상 시(이하 “비상사태”라 한다)에 활용하기 위한 물자와 업체로서 별표에서 정한 물자와 업체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제2항. 손실일부터 보상청구권 소멸시효. -/
abbrev prescription (unexercised extinguished : Prop) (years : Nat) : Prop :=
  unexercised ∧ 5 ≤ years → extinguished

/-- 제25조제3항. 관계 기관의 협조. 해당 협조요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제2항. 비상대비업무에 관한 기본지침의 수립 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조의2제2항. 비상대비자원 관리의 전자화 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 출석 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제2항. 출석 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound31 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제32조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EmergencyPreparedness
