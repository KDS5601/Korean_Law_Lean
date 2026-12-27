import KoreanLaw.Core

/-! 여신전문금융업법 -/

namespace KoreanLaw.CreditFinance

/-- 제3조제1항. 신용카드업 허가 또는 제3항제2호 해당자의 등록. -/
abbrev cardBusiness (licensed eligibleForRegistration registered : Prop) : Prop :=
  licensed ∨ (eligibleForRegistration ∧ registered)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 자본금 중 ‘20억원 이상’(원 단위). -/
abbrev amount5p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제6조제1항. 허가ㆍ등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조. 허가 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제5항. 신용카드ㆍ직불카드의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 신용카드회원의 모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의3제2항. 모집인의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조의4제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의4제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제14조의5제2항. 모집질서 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p2 (item1 item4 item5 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5

/-- 제16조의2제1항. 가맹점의 모집 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제2항. 가맹점모집인의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의4제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound16s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의4제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 가맹점에 대한 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의3제4항. 가맹점수수료율의 차별금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제5항. 가맹점의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의2제2항. 신용카드등부가통신업의 등록 등 중 ‘20억원 이상’(원 단위). -/
abbrev amount27s2p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제27조의2제2항. 신용카드등부가통신업의 등록 등 중 ‘10억원 이상’(원 단위). -/
abbrev amount27s2p2n2 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제27조의2제3항. 신용카드등부가통신업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의3제1항. 신용카드등부가통신업 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의3제1항제4호. 신용카드등부가통신업 등록의 취소 중 ‘1년 이상’. -/
abbrev bound27s3p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의5제2항. 영세한 중소신용카드가맹점 대상 부가통신업자 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 거래조건의 주지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 신기술사업투자조합 중 각 호의 결합(모두). -/
abbrev allItems44p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제46조의2제2항. 부수업무의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제1항. 부동산의 취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제2항. 부동산의 취득제한 중 ‘100분의 100 이상’. -/
abbrev ratio49p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 100 * base

/-- 제49조제4항. 부동산의 취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의2제5항. 자금지원 관련 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의10제3항. 광고의 자율심의 중 ‘1개월 이내’. -/
abbrev bound50s10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제4항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의3제1항. 건전경영의 지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제2항. 업무보고서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제54조제2항제4호. 업무보고서 등의 제출 중 ‘100분의 1 이상’. -/
abbrev ratio54p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제54조의3제1항. 약관의 개정 등 중 ‘10일 이내’. -/
abbrev bound54s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제54조의4제3항. 안전성확보의무 중 ‘매년’의 주기. -/
abbrev annual54s4p3 (years : Nat) : Prop :=
  years = 1

/-- 제57조제1항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제2항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제2항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound57p2i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제57조제3항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제3항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound57p3i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조제3항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound57p3i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제58조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제58조제2항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제58조제3항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제3항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제58조제4항제1호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제2호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제3호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제4호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조의2제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound58s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조의2제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound58s2p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제65조. 정관 중 각 호의 결합(모두). -/
abbrev allItems65 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제70조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제70조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제70조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제70조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제70조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제70조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제70조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item2s2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제70조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound70p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제5항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제7항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제7항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount70p7 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제71조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare71 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제72조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item4s2 item5 item5s2 item5s3 item6 item7 item10 item10s3 item10s4 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item10 ∨ item10s3 ∨ item10s4 ∨ item11 ∨ item12 ∨ item13

/-- 제72조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제72조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제72조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제72조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount72p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CreditFinance
