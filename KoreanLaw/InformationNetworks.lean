import KoreanLaw.Core

/-! 정보통신망 이용촉진 및 정보보호 등에 관한 법률 -/

namespace KoreanLaw.InformationNetworks

/-- 제22조의2제2항. 필수가 아닌 접근권한에 동의하지 않았다는 이유로 서비스 제공을 거부할 수 없음. -/
abbrev optionalAccess (essential consented refusedOnThatGround : Prop) : Prop :=
  ¬essential ∧ ¬consented → ¬refusedOnThatGround

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 정보통신망 이용촉진 및 정보보호등에 관한 시책의 마련 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item7 ∧ item7s2 ∧ item8 ∧ item9

/-- 제4조의2제2항. 합성영상등으로 인한 피해 예방을 위한 시책 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제2항. 인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 인증기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제2항제2호. 인증기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound9p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조의2제1항. 주민등록번호의 사용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제23조의4제1항. 본인확인업무의 정지 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의4제1항. 본인확인업무의 정지 및 지정취소 중 ‘6개월 이내’. -/
abbrev bound23s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의4제1항제3호. 본인확인업무의 정지 및 지정취소 중 ‘6개월 이내’. -/
abbrev bound23s4p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의4제1항제3호. 본인확인업무의 정지 및 지정취소 중 ‘6개월 이상’. -/
abbrev bound23s4p1i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제23조의5제1항. 연계정보의 생성ㆍ처리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의5제3항. 연계정보의 생성ㆍ처리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2제4항. 정보의 삭제요청 등 중 ‘30일 이내’. -/
abbrev bound44s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조의4제2항. 자율규제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의7제1항. 불법정보 및 허위조작정보의 유통금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s7p1 (item1 item2 item2s2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item8 ∨ item9

/-- 제44조의7제2항. 불법정보 및 허위조작정보의 유통금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의7제4항제2호. 불법정보 및 허위조작정보의 유통금지 등 중 ‘7일 이내’. -/
abbrev bound44s7p4i2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제44조의8. 대화형정보통신서비스에서의 아동 보호 중 ‘14세 미만’. -/
abbrev bound44s8 (age : Nat) : Prop :=
  age < 14

/-- 제44조의10제3항. 손해배상 중 각 호의 결합(모두). -/
abbrev allItems44s10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제44조의10제5항. 손해배상 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s10p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의11제3항. 가중 손해배상 청구 남용에 대한 특칙 중 ‘60일 이내’. -/
abbrev bound44s11p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제44조의12제4항. 불법정보와 허위조작정보의 신고와 조치, 자율적인 운영정책 등 중 ‘6개월 이내’. -/
abbrev bound44s12p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조의14제1항. 보고서의 공표 등 중 ‘1회 이상’. -/
abbrev bound44s14p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제44조의14제2항. 보고서의 공표 등 중 ‘매년’의 주기. -/
abbrev annual44s14p2 (years : Nat) : Prop :=
  years = 1

/-- 제44조의18제1항. 분쟁조정부 중 ‘9명 이상 20명 이하’. -/
abbrev bound44s18p1 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 20

/-- 제44조의18제2항. 분쟁조정부 중 ‘5분의 1 이상’. -/
abbrev ratio44s18p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제44조의18제2항제2호. 분쟁조정부 중 ‘10년 이상’. -/
abbrev bound44s18p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제44조의18제2항제3호. 분쟁조정부 중 ‘10년 이상’. -/
abbrev bound44s18p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제44조의19제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의20제3항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound44s20p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제44조의22제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound44s22p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제44조의24제1항. 불법정보 또는 허위조작정보 유통에 대한 과징금 중 ‘2회 이상’. -/
abbrev bound44s24p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제44조의24제1항. 불법정보 또는 허위조작정보 유통에 대한 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount44s24p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제44조의26제4항. 과징금의 징수 및 강제징수 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation44s26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조제1항. 정보통신망의 안정성 확보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 정보통신망의 안정성 확보 등 중 각 호의 결합(모두). -/
abbrev allItems45p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제45조의2제2항. 정보보호 사전점검 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의5제1항. 정보보호수준 평가 중 ‘매년’의 주기. -/
abbrev annual45s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제46조제1항. 집적된 정보통신시설의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의2제1항. 집적정보통신시설 사업자의 긴급대응 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 정보보호 관리체계의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항제3호. 정보보호 관리체계의 인증 중 ‘100억원 이상’(원 단위). -/
abbrev amount47p2i3 (won : Nat) : Prop :=
  won ≥ 10000000000

/-- 제47조제8항. 정보보호 관리체계의 인증 중 ‘1회 이상’. -/
abbrev bound47p8 (times : Nat) : Prop :=
  times ≥ 1

/-- 제47조제10항. 정보보호 관리체계의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조의2제1항. 정보보호 관리체계 인증기관 및 정보보호 관리체계 심사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조의2제1항. 정보보호 관리체계 인증기관 및 정보보호 관리체계 심사기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound47s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의4제4항. 이용자의 정보보호 중 ‘1개월 이내’. -/
abbrev bound47s4p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제47조의4제4항. 이용자의 정보보호 중 ‘2회 이상’. -/
abbrev bound47s4p4n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제47조의5제4항. 정보보호 관리등급 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s5p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의7제1항. 정보보호 관리체계 인증의 차등적용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의2제2항. 침해사고의 대응 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조의3제1항. 침해사고의 신고 등 중 ‘24시간 이내’. -/
abbrev bound48s3p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제48조의6제3항. 정보통신망연결기기등에 관한 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의6제5항. 정보통신망연결기기등에 관한 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s6p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의8제1항. 침해사고의 반복적 발생에 대한 과징금의 부과 중 ‘5년 이내’. -/
abbrev bound48s8p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조의8제1항. 침해사고의 반복적 발생에 대한 과징금의 부과 중 ‘2회 이상’. -/
abbrev bound48s8p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제50조제5항. 영리목적의 광고성 정보 전송 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조의4제1항. 정보 전송 역무 제공 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의9제3항. 광고성 정보 전송 위반에 대한 과징금의 부과 중 ‘20억원 이하’(원 단위). -/
abbrev amount50s9p3 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제50조의10제1항. 과징금의 납부기한 연장 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제2항. 통신과금서비스제공자의 등록 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제54조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조제2항. 통신과금서비스이용자의 권리 등 중 ‘2주 이내’. -/
abbrev bound58p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제58조제3항. 통신과금서비스이용자의 권리 등 중 ‘2주 이내’. -/
abbrev bound58p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제58조제4항. 통신과금서비스이용자의 권리 등 중 ‘5년 이내’. -/
abbrev bound58p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조의2제1항. 구매자정보 제공 요청 등 중 ‘3일 이내’. -/
abbrev bound58s2p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제61조. 통신과금서비스의 이용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제64조의2제3항. 자료 등의 보호 및 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조의4. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s4 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6

/-- 제66조. 비밀유지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item2 item3 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5

/-- 제70조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제70조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound70p2n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제70조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제70조의2. 벌칙 중 ‘7년 이하’. -/
abbrev bound70s2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제70조의2. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount70s2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제71조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item9 item10 item11 item12 item13 item13s2 item14 : Prop) : Prop :=
  item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14

/-- 제71조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount71p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제72조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1s2 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound72p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제72조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제73조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item2 item4 item5 item7 item7s2 item8 : Prop) : Prop :=
  item2 ∨ item4 ∨ item5 ∨ item7 ∨ item7s2 ∨ item8

/-- 제73조. 벌칙 중 ‘2년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 2

/-- 제73조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제74조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item7

/-- 제74조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제74조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제75조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare75 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제76조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제76조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item1s2 item2 item2s5 item2s6 item6s2 item6s3 item6s4 item6s5 item6s8 item7 item8 item9 item9s2 item9s3 item9s4 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s5 ∨ item2s6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item6s5 ∨ item6s8 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item10 ∨ item11 ∨ item12

/-- 제76조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount76p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제76조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p3 (item4s2 item4s3 item4s4 item4s5 item4s6 : Prop) : Prop :=
  item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6

/-- 제76조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제76조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount76p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InformationNetworks
