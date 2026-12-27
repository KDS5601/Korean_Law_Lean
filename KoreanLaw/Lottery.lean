import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 복권 및 복권기금법 -/

namespace KoreanLaw.Lottery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«복권» : LegalTerm .lottery :=
  ⟨"복권", "제2조제1호", "“복권”이란 다수인으로부터 금전을 모아 추첨 등의 방법으로 결정된 당첨자에게 당첨금을 지급하기 위하여 발행하는 표권(票券)으로서 다음 각 목의 것을 말한다.\n가. 추첨식 인쇄복권: 복권면에 추첨용 번호를 미리 인쇄한 후에 추첨으로 당첨번호를 결정하는 복권\n나. 즉석식 인쇄복권: 당첨방식을 미리 정한 후 복권면에 당첨방식에 관한 내용을 인쇄하여 복권의 최종 구매자가 구입하는 즉시 당첨 여부를 확인할 수 있는 복권\n다. 추첨식 전자복권: 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 발행 및 판매가 이루어지는 전자적 형태의 복권으로서 복권면에 추첨용 번호를 미리 정하여 두거나 최종 구매자가 번호를 선택할 수 있도록 한 후에 추첨으로 당첨번호를 결정하는 복권\n라. 즉석식 전자복권: 정보통신망을 통하여 발행 및 판매가 이루어지는 전자적 형태의 복권으로서 당첨방식을 미리 정한 후 복권면에 당첨방식에 관한 내용을 표시하고 복권의 최종 구매자가 구입하는 즉시 당첨 여부를 확인할 수 있는 복권\n마. 온라인복권: 복권의 최종 구매자가 직접 번호를 선택하거나 전산에 의하여 자동으로 번호를 받은 후에 추첨으로 당첨번호를 결정하는 복권으로서 복권발행시스템을 갖춘 중앙전산센터와 정보통신망으로 연결된 복권의 발매단말기를 통하여 출력된 복권 또는 복권발행시스템을 갖춘 중앙전산센터와 연결된 정보통신망을 통하여 발행 및 판매가 이루어지는 전자적 형태의 복권\n바. 가목과 다목의 복권을 혼합한 형태의 복권(이하 “추첨식 인쇄ㆍ전자결합복권”이라 한다). 이 경우 추첨 등의 방법에 관하여는 대통령령으로 정한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«당첨금» : LegalTerm .lottery :=
  ⟨"당첨금", "제2조제2호", "“당첨금”이란 추첨 등을 통하여 복권의 당첨자에게 한꺼번에 또는 분할 등의 방법으로 지급하는 금액[상품으로 지급하는 경우 그 가액(價額)을 포함한다]을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«복권유통비용» : LegalTerm .lottery :=
  ⟨"복권유통비용", "제2조제3호", "“복권유통비용”이란 수수료, 광고비, 발행경비 및 세금 등 복권의 발행ㆍ관리 및 판매를 위하여 지출되는 모든 비용(당첨금은 제외한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복권수익금» : LegalTerm .lottery :=
  ⟨"복권수익금", "제2조제4호", "“복권수익금”이란 복권의 판매금액에서 당첨금 및 복권유통비용을 제외한 금액을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«복권위원회» : Institution .lottery :=
  ⟨"복권위원회", "제13조제1항", .required, "복권의 발행ㆍ관리ㆍ판매, 복권수익금의 배분ㆍ사용 등에 관한 업무를 수행하게 하기 위하여 기획예산처장관 소속으로 복권위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 공무원 등의 파견. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제33조의4. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
복권위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제35조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제34조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 복권의 발행 등 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조제6항. 복권의 발행 등 중 ‘30일 이내’. -/
abbrev bound4p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의2제1항. 복권정보의 부당한 제공 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 당첨금 등 중 ‘100분의 50 이상’. -/
abbrev ratio8p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제8조제1항. 당첨금 등 중 ‘100분의 50 이상’. -/
abbrev ratio8p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제12조제3항. 복권발행업무의 위탁ㆍ재위탁 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제14조제1항. 복권위원회의 구성 중 ‘25명 이내’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제15조제3항. 위원장 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes15p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제2항. 위원의 임기 중 ‘30일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 공무원 등의 파견 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제2항. 복권기금의 운용ㆍ관리 및 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 복권기금의 배분 및 용도 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 복권기금의 배분 및 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 복권수익금 사용계획서의 제출 등 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조제1항. 복권기금의 사용신청 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조. 복권기금운용계획안의 작성ㆍ제출 중 ‘매년’의 주기. -/
abbrev annual27 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 장애인 등과의 우선계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 복권 및 복권기금 관련 정보의 공개 및 보고 중 ‘6개월마다’. -/
abbrev cycle32p1 (months : Nat) : Prop :=
  months = 6

/-- 제32조제2항. 복권 및 복권기금 관련 정보의 공개 및 보고 중 ‘6개월마다’. -/
abbrev cycle32p2 (months : Nat) : Prop :=
  months = 6

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Lottery
