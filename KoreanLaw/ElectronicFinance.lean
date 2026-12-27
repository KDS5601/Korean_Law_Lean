import KoreanLaw.Core

/-! 전자금융거래법 -/

namespace KoreanLaw.ElectronicFinance

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 거래내용의 확인 중 ‘2주 이내’. -/
abbrev bound7p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제8조제2항. 오류의 정정 등 중 ‘2주 이내’. -/
abbrev bound8p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제8조제3항. 오류의 정정 등 중 ‘2주 이내’. -/
abbrev bound8p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제9조제1항. 금융회사 또는 전자금융업자의 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 금융회사 또는 전자금융업자의 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 지급의 효력발생시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 선불전자지급수단의 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항제3호. 선불전자지급수단의 환급 중 ‘100분의 20 미만’. -/
abbrev ratio19p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제20조제1항. 전자채권양도의 대항요건 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제21조제4항. 안전성의 확보의무 중 ‘매년’의 주기. -/
abbrev annual21p4 (years : Nat) : Prop :=
  years = 1

/-- 제21조의4. 전자적 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 전자금융거래기록의 생성ㆍ보존 및 파기 중 ‘5년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 약관의 제정 및 변경 중 ‘10일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조의2제1항. 선불충전금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 선불충전금의 보호 중 ‘100분의 50 이상’. -/
abbrev ratio25s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제25조의2제7항. 선불충전금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의4제1항. 정산대상금액의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의4제6항. 정산대상금액의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조. 전자금융거래정보의 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 자본금 중 ‘50억원 이상’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제30조제2항. 자본금 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 자본금 중 ‘20억원 이상’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제30조제3항제1호. 자본금 중 ‘30억원 이하’(원 단위). -/
abbrev amount30p3i1 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제30조제3항제1호. 자본금 중 ‘3억원 이상’(원 단위). -/
abbrev amount30p3i1n2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제30조제3항제2호. 자본금 중 ‘30억원 초과’(원 단위). -/
abbrev amount30p3i2 (won : Nat) : Prop :=
  won > 3000000000

/-- 제30조제3항제2호. 자본금 중 ‘300억원 이하’(원 단위). -/
abbrev amount30p3i2n2 (won : Nat) : Prop :=
  won ≤ 30000000000

/-- 제30조제3항제2호. 자본금 중 ‘5억원 이상’(원 단위). -/
abbrev amount30p3i2n3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제30조제3항제3호. 자본금 중 ‘10억원 이상’(원 단위). -/
abbrev amount30p3i3 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제31조제1항. 허가 및 등록의 요건 중 각 호의 결합(모두). -/
abbrev allItems31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제32조. 허가와 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조의3. 변경허가ㆍ변경등록 중 ‘15일 이내’. -/
abbrev bound33s3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제3항. 가맹점의 준수사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제2항. 가맹점의 모집 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제6항. 감독 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 허가와 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제1항제4호. 허가와 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound43p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조제2항. 허가와 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항. 합병ㆍ해산ㆍ폐업 등의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제1항. 과징금 중 ‘50억원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제46조제2항. 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 전자금융거래 통계조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제49조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound49p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p5 (item5 item6 item6s2 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제49조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p6 (item3 item4 item5 item6 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제6항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제2항. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제51조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제51조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item12

/-- 제51조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicFinance
