import KoreanLaw.Core

/-! 개발제한구역의 지정 및 관리에 관한 특별조치법 -/

namespace KoreanLaw.Greenbelts

/-- 제30조의4. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제29조제5항에 따라 위탁받은 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제33조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 또는 제32조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 개발제한구역의 지정 등에 관한 도시ㆍ군관리계획의 입안 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p4 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제4조의2제1항. 토지소유자 등의 훼손지 정비사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의2제2항. 토지소유자 등의 훼손지 정비사업 중 ‘100분의 30 이상’. -/
abbrev ratio4s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제4조의2제2항. 토지소유자 등의 훼손지 정비사업 중 ‘100분의 5 이내’. -/
abbrev ratio4s2p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제4조의2제3항. 토지소유자 등의 훼손지 정비사업 중 ‘2인 이상’. -/
abbrev bound4s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제1항. 해제된 개발제한구역의 재지정 등에 관한 특례 중 ‘3개월 이내’. -/
abbrev bound5p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제5조제3항. 해제된 개발제한구역의 재지정 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 도시ㆍ군관리계획의 결정 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조의2제3항. 시ㆍ도지사의 행위허가 제한 등 중 ‘2년 이내’. -/
abbrev bound12s2p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조의3제2항. 개발제한구역 관리전산망의 구성ㆍ운영 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation13s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 인ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조의4제2항. 자료제출 요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 토지매수의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 매수청구의 절차 등 중 ‘2개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제21조제1항. 개발제한구역 보전 부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 개발제한구역 보전 부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제2항. 부담금의 부과ㆍ징수 및 납부 등 중 ‘1년 이내’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제6항. 부담금의 부과ㆍ징수 및 납부 등 중 ‘10일 이내’. -/
abbrev bound25p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제27조제1항. 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 법령 등의 위반자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제5항. 법령 등의 위반자에 대한 행정처분 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation30p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조의2제1항. 이행강제금 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의3제1항. 이행강제금 징수 유예 특례 중 각 호의 결합(모두). -/
abbrev allItems30s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제30조의3제1항제2호. 이행강제금 징수 유예 특례 중 ‘6개월 이내’. -/
abbrev bound30s3p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조의3제2항. 이행강제금 징수 유예 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 중 ‘1년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Greenbelts
