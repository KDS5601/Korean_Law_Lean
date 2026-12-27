import KoreanLaw.Core

/-! 신용정보의 이용 및 보호에 관한 법률 -/

namespace KoreanLaw.CreditInformation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 신용정보 관련 산업의 육성 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제1항제1호. 신용정보업 등의 허가를 받을 수 있는 자 중 ‘100분의 50 이상’. -/
abbrev ratio5p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제5조제1항제6호. 신용정보업 등의 허가를 받을 수 있는 자 중 ‘100분의 50 이상’. -/
abbrev ratio5p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제5조제2항. 신용정보업 등의 허가를 받을 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제3항. 신용정보업 등의 허가를 받을 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제4항. 신용정보업 등의 허가를 받을 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항제1호의2. 허가의 요건 중 ‘50억원 이상’(원 단위). -/
abbrev amount6p1i1s2 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제6조제1항제1호의4. 허가의 요건 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p1i1s4 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제6조제2항제1호. 허가의 요건 중 ‘50억원 이상’(원 단위). -/
abbrev amount6p2i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제6조제2항제2호. 허가의 요건 중 ‘50억원 이내’(원 단위). -/
abbrev amount6p2i2 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제7조. 허가 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제1항. 신고 및 보고 사항 중 ‘7일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제2항. 대주주의 변경승인 등 중 ‘3개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제3항. 대주주의 변경승인 등 중 ‘6개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제4항. 최대주주의 자격심사 등 중 ‘6개월 이내’. -/
abbrev bound9s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제5항. 최대주주의 자격심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제5항. 최대주주의 자격심사 등 중 ‘5년 이내’. -/
abbrev bound9s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조의2제5항. 최대주주의 자격심사 등 중 ‘100분의 10 이상’. -/
abbrev ratio9s2p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제9조의2제5항제1호. 최대주주의 자격심사 등 중 ‘1년 이상’. -/
abbrev bound9s2p5i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조의2제8항. 부수업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 허가 등의 취소와 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item4 item5 item6 item6s2 item6s3 item6s4 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제14조제1항. 허가 등의 취소와 업무의 정지 중 ‘6개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항제2호. 허가 등의 취소와 업무의 정지 중 ‘100분의 33 이상’. -/
abbrev ratio14p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 33 * base

/-- 제14조제1항제5호. 허가 등의 취소와 업무의 정지 중 ‘3년 이내’. -/
abbrev bound14p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제1항제10호. 허가 등의 취소와 업무의 정지 중 ‘1년 이상’. -/
abbrev bound14p1i10 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제2항. 허가 등의 취소와 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item4 item5 item5s2 item5s3 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제18조제2항. 신용정보의 정확성 및 최신성의 유지 중 ‘5년 이내’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제3항. 신용정보 관리책임의 명확화 및 업무처리기록의 보존 중 ‘1명 이상’. -/
abbrev bound20p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제20조의2제2항. 개인신용정보의 보유기간 등 중 ‘5년 이내’. -/
abbrev bound20s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조의2제2항. 개인신용정보의 보유기간 등 중 ‘3개월 이내’. -/
abbrev bound20s2p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제2항. 신용정보회사 임원의 자격요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조의5제2항. 개인사업자신용평가회사의 행위규칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의6제2항. 기업신용조회회사의 행위규칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의7제1항. 신용조사회사의 행위규칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의9제1항. 본인신용정보관리회사의 행위규칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 주민등록전산정보자료의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 주민등록전산정보자료의 이용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의2제1항. 신용정보집중관리위원회의 구성ㆍ운영 등 중 ‘15명 이내’. -/
abbrev bound26s2p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조의3제2항. 개인신용평가체계 검증위원회 중 ‘7명 이내’. -/
abbrev bound26s3p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제26조의4제4항. 데이터전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s4p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 채권추심업 종사자 및 위임직채권추심인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제27조제2항. 채권추심업 종사자 및 위임직채권추심인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제5항. 채권추심업 종사자 및 위임직채권추심인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제6항. 채권추심업 종사자 및 위임직채권추심인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p6 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제6항제2호. 채권추심업 종사자 및 위임직채권추심인 등 중 ‘1년 이내’. -/
abbrev bound27p6i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제6항제6호. 채권추심업 종사자 및 위임직채권추심인 등 중 ‘1년 이상’. -/
abbrev bound27p6i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조제7항. 채권추심업 종사자 및 위임직채권추심인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p7 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 개인신용정보의 제공ㆍ활용에 대한 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제6항. 개인신용정보의 제공ㆍ활용에 대한 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item9s4 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item10 ∨ item11

/-- 제32조제6항제6호. 개인신용정보의 제공ㆍ활용에 대한 동의 중 ‘36시간 이내’. -/
abbrev bound32p6i6 (hours : Nat) : Prop :=
  hours ≤ 36

/-- 제33조제1항. 개인신용정보의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의2제1항. 개인신용정보의 전송요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의2제3항. 개인신용정보의 전송요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의2제6항. 개인신용정보의 전송요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 상거래 거절 근거 신용정보의 고지 등 중 ‘60일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제36조의2제3항. 자동화평가 결과에 대한 설명 및 이의제기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제4항. 신용정보의 열람 및 정정청구 등 중 ‘6개월 이내’. -/
abbrev bound38p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제5항. 신용정보의 열람 및 정정청구 등 중 ‘7일 이내’. -/
abbrev bound38p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제39조. 무료 열람권 중 ‘1년 이내’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조. 무료 열람권 중 ‘1회 이상’. -/
abbrev bound39n2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제39조의3제2항. 신용정보주체의 권리행사 방법 및 절차 중 ‘14세 미만’. -/
abbrev bound39s3p2 (age : Nat) : Prop :=
  age < 14

/-- 제42조의2제1항. 과징금의 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item1s2 item1s3 item1s4 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3

/-- 제42조의2제1항. 과징금의 부과 등 중 ‘50억원 이하’(원 단위). -/
abbrev amount42s2p1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제42조의2제1항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio42s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제42조의2제2항. 과징금의 부과 등 중 ‘200억원 이하’(원 단위). -/
abbrev amount42s2p2 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제43조의2제1항. 법정손해배상의 청구 중 ‘300만원 이하’(원 단위). -/
abbrev amount43s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제44조의4. 다른 법률의 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조의5제2항. 신용정보 등의 제공ㆍ수집에 대한 통지 및 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제7항. 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제45조의3제1항. 보호위원회의 자료제출 요구ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제50조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제50조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item4 item4s2 item5 item5s2 item5s3 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제50조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item1s2 item1s3 item1s4 item1s5 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제50조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p4 (item1 item1s2 item2 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제50조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item2s2 item3 item4 item4s2 item4s3 item4s4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제52조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제3항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제4항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p5 (item1 item2 item2s2 item2s3 item2s4 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item11s2 item11s3 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item11s3 ∨ item12

/-- 제52조제5항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p5 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CreditInformation
