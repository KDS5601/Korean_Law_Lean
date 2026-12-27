import KoreanLaw.Core

/-! 먹는물관리법 -/

namespace KoreanLaw.DrinkingWater

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조의2제2항. 냉ㆍ온수기 또는 정수기의 설치ㆍ관리 중 ‘7일 이내’. -/
abbrev bound8s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조의3제1항. 샘물보전구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의5. 샘물보전구역에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제3항. 샘물 또는 염지하수의 개발허가 등 중 ‘7일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제10조제3항. 샘물등의 개발의 임시 허가 중 ‘1개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제4항. 샘물등의 개발의 임시 허가 중 ‘7일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제2항. 샘물등의 개발허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제2항제1호. 샘물등의 개발허가의 취소 중 ‘2년 이내’. -/
abbrev bound12s2p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조의2제2항제2호. 샘물등의 개발허가의 취소 중 ‘2년 이내’. -/
abbrev bound12s2p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제1항. 조사대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제1항. 조사대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제1호. 조사대행자의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound17p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제1항제5호. 조사대행자의 등록취소 등 중 ‘2회 이상’. -/
abbrev bound17p1i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제1항제7호. 조사대행자의 등록취소 등 중 ‘5년 이내’. -/
abbrev bound17p1i7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항제7호. 조사대행자의 등록취소 등 중 ‘5년 이상’. -/
abbrev bound17p1i7n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조. 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 영업의 허가 등 중 ‘7일 이내’. -/
abbrev bound21p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제8항. 영업의 허가 등 중 ‘7일 이내’. -/
abbrev bound21p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제26조제2항. 수입신고 등 중 ‘25일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 25

/-- 제26조제5항. 수입신고 등 중 ‘2회 이상’. -/
abbrev bound26p5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제2항. 검사기관의 지정 중 ‘20일 이내’. -/
abbrev bound43p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제43조제5항. 검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제8항. 검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p8 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제43조제8항. 검사기관의 지정 중 ‘6개월 이내’. -/
abbrev bound43p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제8항제1호의2. 검사기관의 지정 중 ‘3개월 이내’. -/
abbrev bound43p8i1s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제8항제4호. 검사기관의 지정 중 ‘1년 이내’. -/
abbrev bound43p8i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제8항제4호. 검사기관의 지정 중 ‘1년 이상’. -/
abbrev bound43p8i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조의2제1항. 검사기관 기술인력의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제48조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound48p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조제3항. 허가의 취소 등 중 ‘6개월 이상’. -/
abbrev bound48p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조의2제2항. 영업정지처분 등 조치 명령 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item4

/-- 제51조제1항. 과징금 처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제52조. 국고보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조. 벌칙 중 ‘5년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조. 벌칙 중 ‘1년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare60 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제61조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제61조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount61p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DrinkingWater
