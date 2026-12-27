import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중증장애인생산품 우선구매 특별법 -/

namespace KoreanLaw.DisabilityPurchasing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«중증장애인» : LegalTerm .disabilityPurchasing :=
  ⟨"중증장애인", "제2조제1항", "“중증장애인”이란 주요 일상생활 활동을 현저히 제한하는 신체적 또는 정신적 손상으로 인하여 장기간에 걸쳐 직업생활에 상당한 제약을 받는 자로서 「장애인복지법」제2조제2항에 따른 장애의 종류 및 기준에 해당하는 자 중 보건복지부령으로 정하는 자를 말한다.\n1. 삭제\n2. 삭제\n3. 삭제\n4. 삭제\n5. 삭제"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«중증장애인생산품» : LegalTerm .disabilityPurchasing :=
  ⟨"중증장애인생산품", "제2조제2항", "“중증장애인생산품”이란 다음 각 호의 어느 하나에 해당하는 시설 또는 단체 중 제9조에 따라 보건복지부장관으로부터 지정을 받은 생산시설(이하 “중증장애인생산품 생산시설”이라 한다)에서 생산된 제품 및 동 생산시설에서 제공하는 노무용역 등의 서비스를 말한다.\n1. 「장애인복지법」 제58조제1항제3호의 장애인 직업재활시설\n2. 「장애인복지법」 제63조에 따른 장애인복지단체\n3. 「정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률」 제27조제1항제2호의 재활훈련시설"⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .disabilityPurchasing :=
  ⟨"공공기관", "제2조제3항", "“공공기관”이란 「중소기업제품 구매촉진 및 판로지원에 관한 법률」 제2조제2호에 따른 공공기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 목적사업 미시행 시 국가ㆍ지자체의 대부계약 해제ㆍ해지. -/
abbrev termination (twoYearsSinceLease projectNotImplemented mayRescindOrTerminate : Prop) : Prop :=
  twoYearsSinceLease ∧ projectNotImplemented → mayRescindOrTerminate

/-- 제21조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제19조제2항에 따라 보건복지부장관이 위탁한 업무에 종사하는 수행기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 중증장애인생산품 우선구매촉진에 관한 계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 중증장애인생산품 우선구매촉진에 관한 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의2제3항. 중증장애인생산품 우선구매관리시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 중증장애인생산품 생산시설의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 중증장애인생산품 생산시설의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제2항. 중증장애인생산품 생산시설의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항. 수행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 수행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DisabilityPurchasing
