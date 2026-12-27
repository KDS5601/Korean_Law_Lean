import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통 소싸움경기에 관한 법률 -/

namespace KoreanLaw.Bullfighting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소싸움» : LegalTerm .bullfighting :=
  ⟨"소싸움", "제2조제1호", "\"소싸움\"이란 소싸움경기장에서 싸움소 간의 힘겨루기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소싸움경기» : LegalTerm .bullfighting :=
  ⟨"소싸움경기", "제2조제2호", "\"소싸움경기\"란 소싸움에 대하여 소싸움경기 투표권을 발매(發賣)하고, 소싸움경기 투표 적중자에게 환급금을 지급하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«싸움소» : LegalTerm .bullfighting :=
  ⟨"싸움소", "제2조제3호", "\"싸움소\"란 소싸움경기에 출전하게 할 목적으로 소싸움경기 시행자에게 등록된 소를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«싸움소 주인» : LegalTerm .bullfighting :=
  ⟨"싸움소 주인", "제2조제4호", "\"싸움소 주인\"이란 싸움소를 소유하거나 소유할 목적으로 소싸움경기 시행자에게 등록한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«조교사» : LegalTerm .bullfighting :=
  ⟨"조교사", "제2조제5호", "\"조교사\"란 소싸움경기 시행자의 면허를 받아 싸움소를 관리하고 조련하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«심판» : LegalTerm .bullfighting :=
  ⟨"심판", "제2조제6호", "\"심판\"이란 소싸움경기 시행자의 면허를 받아 소싸움을 관리ㆍ운영하고 그 경기결과를 판정하는 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소싸움경기 투표권» : LegalTerm .bullfighting :=
  ⟨"소싸움경기 투표권", "제2조제7호", "\"소싸움경기 투표권\"이란 소싸움경기에서 소싸움 결과를 적중시켜 환급금을 받으려는 사람의 청구에 의하여 소싸움경기 시행자가 발매하는 투표방법ㆍ싸움소번호 및 금액 등이 적혀 있는 표권을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«환급금» : LegalTerm .bullfighting :=
  ⟨"환급금", "제2조제8호", "\"환급금\"이란 소싸움경기에서 그 경기의 결과가 확정되었을 때 소싸움경기 시행자가 소싸움경기 투표권 발매금액 중에서 발매수득금 및 각종 세금을 공제한 후 소싸움경기 투표권을 구매하고 그 결과를 적중시킨 사람에게 지급하는 금액을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«단위투표금액» : LegalTerm .bullfighting :=
  ⟨"단위투표금액", "제2조제9호", "\"단위투표금액\"이란 소싸움경기 투표권 발매의 기본단위로서 최저 발매금액을 말한다."⟩

/-- 제3조제2항. 설치 선언. -/
def «설치».«심의위원회» : Institution .bullfighting :=
  ⟨"심의위원회", "제3조제2항", .optional, "제1항에 따른 계획의 주요 사항을 심의하기 위하여 소싸움경기 시행자는 그 소속으로 소싸움경기활성화 심의위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 우권 발매금액 대비 손실보전준비금 한도. -/
abbrev reserve (setAside underMinisterialRule : Prop) (sales amount : Nat) : Prop :=
  setAside ∧ underMinisterialRule ∧ 100 * amount ≤ sales

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 소싸움경기의 시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 소싸움경기장의 설치 중 ‘1년 이내’. -/
abbrev bound9p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제3항. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제3항제5호. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 ‘2회 이상’. -/
abbrev bound10p3i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조제4항. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항제1호. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 ‘14일 이내’. -/
abbrev bound10p4i1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제10조제4항제2호. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 ‘6개월 이상’. -/
abbrev bound10p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제10조제5항. 싸움소 및 싸움소 주인의 등록과 심판 및 조교사의 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제4항. 환급금 중 ‘10원 미만’(원 단위). -/
abbrev amount11p4 (won : Nat) : Prop :=
  won < 10

/-- 제12조제1항. 투표의 무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 소싸움경기 시행의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 사업계획의 승인 등 중 ‘2개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제23조제2항. 우권의 구매 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조. 벌칙 중 ‘5년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제25조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제25조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제25조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조. 벌칙 중 ‘2년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조. 벌칙 중 ‘1년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 10

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Bullfighting
