import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국마사회법 -/

namespace KoreanLaw.RacingAuthority

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경마» : LegalTerm .racingAuthority :=
  ⟨"경마", "제2조제1호", "\"경마\"란 기수가 타고 있는 말의 경주에 대하여 승마투표권(勝馬投票券)을 발매(發賣)하고, 승마투표 적중자에게 환급금을 지급하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경주마» : LegalTerm .racingAuthority :=
  ⟨"경주마", "제2조제2호", "\"경주마\"란 경주에 출전시킬 목적으로 제18조에 따라 설립된 한국마사회(이하 \"마사회\"라 한다)에 등록한 말을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«마주» : LegalTerm .racingAuthority :=
  ⟨"마주", "제2조제3호", "\"마주\"란 경주마(競走馬)를 소유하거나 소유할 목적으로 마사회에 등록한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조교사» : LegalTerm .racingAuthority :=
  ⟨"조교사", "제2조제4호", "\"조교사\"란 마사회의 면허를 받아 경주마를 관리하고 조련하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기수» : LegalTerm .racingAuthority :=
  ⟨"기수", "제2조제5호", "\"기수\"란 마사회의 면허를 받아 경마시행 시 경주마에 타는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«승마투표권» : LegalTerm .racingAuthority :=
  ⟨"승마투표권", "제2조제6호", "\"승마투표권\"이란 경마시행 시 승마(勝馬)를 적중시켜 환급금을 받으려는 자의 청구에 따라 마사회가 발매[「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 \"정보통신망\"이라 한다)을 이용한 발매를 포함한다. 이하 같다]하는 승마투표방법ㆍ마번(馬番) 및 금액 등이 적힌 표(전자적 형태를 포함한다)를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«환급금» : LegalTerm .racingAuthority :=
  ⟨"환급금", "제2조제7호", "\"환급금\"이란 경주에 출전한 말의 도착순위가 확정되었을 때 마사회가 승마투표권발매 금액 중에서 발매수득금 및 각종 세금을 뺀 후 승마투표 적중자 또는 승마투표권 구매자에게 지급하는 금액을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«단위투표금액» : LegalTerm .racingAuthority :=
  ⟨"단위투표금액", "제2조제8호", "\"단위투표금액\"이란 승마투표권 발매의 기본단위로서 최저발매금액을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«구매권» : LegalTerm .racingAuthority :=
  ⟨"구매권", "제2조제9호", "\"구매권\"이란 승마투표권과 교환할 수 있도록 금액ㆍ고유번호 및 소멸시효 등을 기재하여 마사회가 발행한 표를 말한다."⟩

/-- 제32조의2제1항. 설치 선언. -/
def «설치».«말산업발전위원회» : Institution .racingAuthority :=
  ⟨"말산업발전위원회", "제32조의2제1항", .required, "경마 및 말산업의 발전에 관한 자문(諮問)에 응하기 위하여 마사회에 말산업발전위원회를 둔다."⟩

/-- 제44조의2제1항. 설치 선언. -/
def «설치».«경마감독위원회» : Institution .racingAuthority :=
  ⟨"경마감독위원회", "제44조의2제1항", .required, "경마 시행과 관련된 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 경마감독위원회를 둔다.\n1. 제4조제1항에 따른 경마장의 설치에 관한 사항\n2. 제6조제2항에 따른 장외발매소의 설치ㆍ이전 또는 변경에 관한 사항\n3. 그 밖에 농림축산식품부장관이 심의가 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제1항. 마사회 이외의 자가 한국마사회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제2항. 정보통신망을 이용한 마권의 발매 등 중 ‘매년’의 주기. -/
abbrev annual6s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조의4제2항. 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의4제3항. 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 투표의 무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 투표의 무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 마주의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조제3항. 마주의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제4항. 마주의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제11조제4항제1호. 마주의 등록 등 중 ‘14일 이내’. -/
abbrev bound11p4i1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제4항제2호. 마주의 등록 등 중 ‘6개월 이상’. -/
abbrev bound11p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제12조제3항. 경주마의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제3호. 임원 중 ‘5명 이내’. -/
abbrev bound25i3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제25조제4호. 임원 중 ‘8명 이내’. -/
abbrev bound25i4 (people : Nat) : Prop :=
  people ≤ 8

/-- 제29조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 이사회 중 ‘15명 이내’. -/
abbrev bound32p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제32조제1항. 이사회 중 ‘100분의 50 이상’. -/
abbrev ratio32p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제32조제2항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio32p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제32조의2제2항. 말산업발전위원회 중 ‘15명 이내’. -/
abbrev bound32s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제36조의2제1항. 사업계획의 수립 중 ‘매년’의 주기. -/
abbrev annual36s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제42조제6항. 손익금의 처리 중 ‘3개월 이내’. -/
abbrev bound42p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제44조제1항. 지도ㆍ감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제2항. 경마감독위원회 설치 및 운영 중 ‘7명 이내’. -/
abbrev bound44s2p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제44조의2제3항. 경마감독위원회 설치 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 유사행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제2항. 유사행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제3항. 유사행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 마권의 구매제한 등 중 ‘21세 미만’. -/
abbrev bound49p1 (age : Nat) : Prop :=
  age < 21

/-- 제49조제2항. 마권의 구매제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제50조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제51조. 벌칙 중 ‘5년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조. 벌칙 중 ‘3년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 10

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제61조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.RacingAuthority
