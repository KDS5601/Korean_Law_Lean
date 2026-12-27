import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어선법 -/

namespace KoreanLaw.FishingVessels

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어선» : LegalTerm .fishingVessels :=
  ⟨"어선", "제2조제1호", "“어선”이란 다음 각 목의 어느 하나에 해당하는 선박을 말한다.\n가. 어업(「양식산업발전법」에 따른 양식업을 포함한다. 이하 같다), 어획물운반업 또는 수산물가공업(이하 “수산업”이라 한다)에 종사하는 선박\n나. 수산업에 관한 시험ㆍ조사ㆍ지도ㆍ단속 또는 교습에 종사하는 선박\n다. 제8조제1항에 따른 건조허가를 받아 건조 중이거나 건조한 선박\n라. 제13조제1항에 따라 어선의 등록을 한 선박"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«개조» : LegalTerm .fishingVessels :=
  ⟨"개조", "제2조제2호", "“개조”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 어선의 길이ㆍ너비ㆍ깊이(이하 “주요치수”라 한다)를 변경하는 것\n나. 어선의 추진기관을 새로 설치하거나 추진기관의 종류 또는 출력을 변경하는 것\n다. 어선의 용도를 변경하거나 어업의 종류를 변경할 목적으로 어선의 구조나 설비를 변경하는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«만재흘수선» : LegalTerm .fishingVessels :=
  ⟨"만재흘수선", "제2조제3호", "“만재흘수선(滿載吃水線)”이란 「선박안전법」 제2조제7호에 따른 만재흘수선을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복원성» : LegalTerm .fishingVessels :=
  ⟨"복원성", "제2조제4호", "“복원성”이란 「선박안전법」 제2조제8호에 따른 복원성을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조의8제2항. 어선중개업자의 계약서 사본 보존. -/
abbrev retention (copyOfTransactionContract : Prop) (years : Nat) : Prop :=
  copyOfTransactionContract ∧ years = 3

/-- 제52조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제41조제1항 및 제3항에 따라 해양수산부장관의 업무를 대행하거나 어선총톤수측정증명서를 발급하는 공단 또는 선급법인의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 복원성 승인 및 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의2제1항제2호. 복원성 승인 및 유지 중 ‘13명 이상’. -/
abbrev bound3s2p1i2 (people : Nat) : Prop :=
  people ≥ 13

/-- 제8조제2항. 건조ㆍ개조의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제1항. 어선건조ㆍ개조업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의2제1항. 어선건조ㆍ개조업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 선박국적증서등의 재발급 중 ‘14일 이내’. -/
abbrev bound18 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제1항. 등록의 말소와 선박국적증서등의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 등록의 말소와 선박국적증서등의 반납 중 ‘30일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 등록의 말소와 선박국적증서등의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 등록의 말소와 선박국적증서등의 반납 중 ‘30일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제3항. 등록의 말소와 선박국적증서등의 반납 중 ‘14일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제3항. 등록의 말소와 선박국적증서등의 반납 중 ‘14일 이내’. -/
abbrev bound19p3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제3항. 형식승인 및 검정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2제1항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound24s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의2제1항제4호. 형식승인의 취소 등 중 ‘2년 이상’. -/
abbrev bound24s2p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제24조의3제2항. 형식승인시험기관의 지정 및 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의3제2항. 형식승인시험기관의 지정 및 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound24s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제4항. 지정사업장의 지정 중 ‘6개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 지정사업장의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제1항. 지정사업장의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제5호. 지정사업장의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound26p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제3항. 검사증서의 유효기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 검사증서의 유효기간 중 ‘5개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≤ 5

/-- 제30조제1항. 재검사의 신청 중 ‘60일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제31조제5항. 어선거래시스템 등의 구축ㆍ운영 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation31p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조의2. 어선중개업의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems31s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제31조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조의4제1항. 어선중개업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조의4제1항. 어선중개업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound31s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조의4제1항제3호. 어선중개업 등록의 취소 등 중 ‘1개월 이내’. -/
abbrev bound31s4p1i3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제31조의4제1항제4호. 어선중개업 등록의 취소 등 중 ‘3년 미만’. -/
abbrev bound31s4p1i4 (years : Nat) : Prop :=
  years < 3

/-- 제31조의5. 휴업ㆍ폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의6제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31s6p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item1s2 item2 item2s2 item2s3 item2s4 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4

/-- 제39조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item11s2 item11s3 item12 item13 item13s2 item13s3 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item11s3 ∨ item12 ∨ item13 ∨ item13s2 ∨ item13s3 ∨ item14 ∨ item15

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제43조. 벌칙 중 ‘3년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item1s2 item2 item2s2 item3 item4 item4s2 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제44조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제53조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FishingVessels
