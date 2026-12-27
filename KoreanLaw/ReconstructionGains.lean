import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재건축초과이익 환수에 관한 법률 -/

namespace KoreanLaw.ReconstructionGains

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재건축초과이익» : LegalTerm .reconstructionGains :=
  ⟨"재건축초과이익", "제2조제1호", "“재건축초과이익”이라 함은 「도시 및 주거환경정비법」 제2조제2호다목에 따른 재건축사업 및 「빈집 및 소규모주택 정비에 관한 특례법」 제2조제1항제3호다목에 따른 소규모재건축사업(이하 “재건축사업”이라 한다)으로 인하여 정상주택가격상승분을 초과하여 다음 각 목의 어느 하나에 귀속되는 주택가액의 증가분으로서 제7조에 따라 산정된 금액을 말한다.\n가. 「도시 및 주거환경정비법」 제35조 또는 「빈집 및 소규모주택 정비에 관한 특례법」 제23조에 따라 설립된 조합(이하 “조합”이라 한다)\n나. 「도시 및 주거환경정비법」 제26조제1항(같은 항 제1호는 제외한다) 또는 「빈집 및 소규모주택 정비에 관한 특례법」 제18조제1항(같은 항 제1호는 제외한다)에 따라 지정된 공공시행자(이하 “공공시행자”라 한다)\n다. 「도시 및 주거환경정비법」 제27조제1항제3호 또는 「빈집 및 소규모주택 정비에 관한 특례법」 제19조제1항에 따라 지정된 신탁업자(이하 “신탁업자”라 한다)\n라. 「빈집 및 소규모주택 정비에 관한 특례법」 제22조제1항에 따라 구성된 주민합의체(이하 “주민합의체”라 한다)\n마. 조합원(사업시행자가 공공시행자 또는 주민합의체인 경우 「도시 및 주거환경정비법」 제2조제9호나목 또는 「빈집 및 소규모주택 정비에 관한 특례법」 제2조제1항제6호나목에 따른 토지등소유자를 말하며, 사업시행자가 신탁업자인 경우 위탁자를 말한다. 이하 같다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정상주택가격상승분» : LegalTerm .reconstructionGains :=
  ⟨"정상주택가격상승분", "제2조제2호", "“정상주택가격상승분”이라 함은 제10조에 따라 산정된 금액을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재건축부담금» : LegalTerm .reconstructionGains :=
  ⟨"재건축부담금", "제2조제3호", "“재건축부담금”이라 함은 재건축초과이익 중 이 법에 따라 국토교통부장관이 부과ㆍ징수하는 금액을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«개시시점 부과대상 주택» : LegalTerm .reconstructionGains :=
  ⟨"개시시점 부과대상 주택", "제2조제4호", "“개시시점 부과대상 주택”이라 함은 제8조에 따른 부과개시시점의 재건축사업의 대상이 되는 주택을 말한다. 다만, 국가 또는 공공기관 등이 보유하는 주택으로서 대통령령으로 정하는 주택을 제외할 수 있다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«종료시점 부과대상 주택» : LegalTerm .reconstructionGains :=
  ⟨"종료시점 부과대상 주택", "제2조제5호", "“종료시점 부과대상 주택”이라 함은 제8조에 따른 부과종료시점의 재건축사업으로 건축된 주택을 말한다. 다만, 국가, 지방자치단체 또는 공공기관 등이 보유하거나 재건축사업으로 인하여 인수하는 주택으로서 대통령령으로 정하는 주택을 제외할 수 있다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«납부의무자» : LegalTerm .reconstructionGains :=
  ⟨"납부의무자", "제2조제6호", "“납부의무자”란 제1호에 따른 조합, 공공시행자, 신탁업자, 주민합의체 또는 조합원을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제3항. 고지 전 심사 청구에 대한 국토교통부장관의 심사와 서면 통지. -/
abbrev preNoticeReview (claimed reviewed writtenResult requiredDetails : Prop) (daysFromClaim : Nat)
    : Prop :=
  claimed → reviewed ∧ writtenResult ∧ requiredDetails ∧ daysFromClaim ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1호. 부과율 중 ‘8천만원 이하’(원 단위). -/
abbrev amount12i1 (won : Nat) : Prop :=
  won ≤ 80000000

/-- 제12조제2호. 부과율 중 ‘8천만원 초과’(원 단위). -/
abbrev amount12i2 (won : Nat) : Prop :=
  won > 80000000

/-- 제14조제1항. 재건축부담금의 예정액 통지 등 중 ‘1개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조제1항제1호. 재건축부담금의 예정액 통지 등 중 ‘3개월 이내’. -/
abbrev bound14p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제1항제2호. 재건축부담금의 예정액 통지 등 중 ‘1개월 이내’. -/
abbrev bound14p1i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조제3항. 재건축부담금의 예정액 통지 등 중 ‘매년’의 주기. -/
abbrev annual14p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제1항. 재건축부담금의 감경 중 ‘6년 이상’. -/
abbrev bound14s2p1 (years : Nat) : Prop :=
  years ≥ 6

/-- 제14조의2제1항제1호. 재건축부담금의 감경 중 ‘6년 이상 7년 미만’. -/
abbrev bound14s2p1i1 (years : Nat) : Prop :=
  years ≥ 6 ∧ years < 7

/-- 제14조의2제1항제2호. 재건축부담금의 감경 중 ‘7년 이상 8년 미만’. -/
abbrev bound14s2p1i2 (years : Nat) : Prop :=
  years ≥ 7 ∧ years < 8

/-- 제14조의2제1항제3호. 재건축부담금의 감경 중 ‘8년 이상 9년 미만’. -/
abbrev bound14s2p1i3 (years : Nat) : Prop :=
  years ≥ 8 ∧ years < 9

/-- 제14조의2제1항제4호. 재건축부담금의 감경 중 ‘9년 이상 10년 미만’. -/
abbrev bound14s2p1i4 (years : Nat) : Prop :=
  years ≥ 9 ∧ years < 10

/-- 제14조의2제1항제5호. 재건축부담금의 감경 중 ‘10년 이상 15년 미만’. -/
abbrev bound14s2p1i5 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 15

/-- 제14조의2제1항제6호. 재건축부담금의 감경 중 ‘15년 이상 20년 미만’. -/
abbrev bound14s2p1i6 (years : Nat) : Prop :=
  years ≥ 15 ∧ years < 20

/-- 제14조의2제1항제7호. 재건축부담금의 감경 중 ‘20년 이상’. -/
abbrev bound14s2p1i7 (years : Nat) : Prop :=
  years ≥ 20

/-- 제14조의2제2항. 재건축부담금의 감경 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 재건축부담금의 결정 및 부과 중 ‘5개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop :=
  months ≤ 5

/-- 제15조제1항. 재건축부담금의 결정 및 부과 중 ‘8개월 이내’. -/
abbrev bound15p1n2 (months : Nat) : Prop :=
  months ≤ 8

/-- 제15조제1항. 재건축부담금의 결정 및 부과 중 ‘1개월 이내’. -/
abbrev bound15p1n3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 고지 전 심사 청구 등 중 ‘50일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 50

/-- 제16조제3항. 고지 전 심사 청구 등 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 재건축부담금의 납부 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의2제1항. 재건축부담금의 납부유예 중 각 호의 결합(모두). -/
abbrev allItems17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제17조의2제1항제2호. 재건축부담금의 납부유예 중 ‘60세 이상’. -/
abbrev bound17s2p1i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제17조의2제3항. 재건축부담금의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조. 자료제출의무 중 ‘1개월 이내’. -/
abbrev bound20 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제1항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제21조제2항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제23조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound23p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항제1호. 과태료 중 ‘1개월 이상 2개월 미만’. -/
abbrev bound24p1i1 (months : Nat) : Prop :=
  months ≥ 1 ∧ months < 2

/-- 제24조제1항제2호. 과태료 중 ‘2개월 이상 6개월 미만’. -/
abbrev bound24p1i2 (months : Nat) : Prop :=
  months ≥ 2 ∧ months < 6

/-- 제24조제1항제3호. 과태료 중 ‘6개월 이상 12개월 미만’. -/
abbrev bound24p1i3 (months : Nat) : Prop :=
  months ≥ 6 ∧ months < 12

/-- 제24조제1항제4호. 과태료 중 ‘12개월 이상’. -/
abbrev bound24p1i4 (months : Nat) : Prop :=
  months ≥ 12

end KoreanLaw.ReconstructionGains
