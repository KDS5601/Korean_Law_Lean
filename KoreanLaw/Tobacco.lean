import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 담배사업법 -/

namespace KoreanLaw.Tobacco

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«담배» : LegalTerm .tobacco :=
  ⟨"담배", "제2조제1호", "“담배”란 연초(煙草)나 니코틴을 원료의 전부 또는 일부로 하여 피우거나, 빨거나, 증기로 흡입하거나, 씹거나, 냄새 맡기에 적합한 상태로 제조한 것을 말한다. 다만, 「약사법」 제2조제4호 및 제7호에 따른 의약품 및 의약외품은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«저발화성담배» : LegalTerm .tobacco :=
  ⟨"저발화성담배", "제2조제2호", "“저발화성담배”란 담배에 불을 붙인 후 피우지 아니하고 일정시간 이상 내버려둘 경우 저절로 불이 꺼지는 기능을 가진 담배로서 제11조의5제2항에 따른 인증을 받은 담배를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제3항. 시도지사의 판매가격 신고 수령 후 재정경제부장관 통보. -/
abbrev priceReport (received ministerNotified : Prop) (daysFromReceipt : Nat) : Prop :=
  received → ministerNotified ∧ daysFromReceipt ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조의2. 담배제조업허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조의3제3항. 담배제조업의 양도ㆍ양수 등 중 ‘30일 이내’. -/
abbrev bound11s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의4. 담배제조업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조의4. 담배제조업허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound11s4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의4제3호. 담배제조업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11s4i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의6제4항. 화재방지성능인증기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의6제4항. 화재방지성능인증기관의 지정 중 ‘9개월 이내’. -/
abbrev bound11s6p4 (months : Nat) : Prop :=
  months ≤ 9

/-- 제13조제3항. 담배판매업의 등록 중 ‘7일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조. 담배판매업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항. 담배판매업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항제6호. 담배판매업 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound15p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조제2항. 담배판매업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제3항. 담배판매업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제3항. 담배판매업 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제3항제5호. 담배판매업 등록의 취소 등 중 ‘6개월 이상’. -/
abbrev bound15p3i5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제17조제1항. 소매인 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제1항제2호. 소매인 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제5호. 소매인 지정의 취소 등 중 ‘60일 이상’. -/
abbrev bound17p1i5 (days : Nat) : Prop :=
  days ≥ 60

/-- 제17조제1항제6호. 소매인 지정의 취소 등 중 ‘90일 이상’. -/
abbrev bound17p1i6 (days : Nat) : Prop :=
  days ≥ 90

/-- 제17조제2항. 소매인 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제2항. 소매인 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제2항제6호. 소매인 지정의 취소 등 중 ‘60일 이상’. -/
abbrev bound17p2i6 (days : Nat) : Prop :=
  days ≥ 60

/-- 제18조제3항. 담배의 판매가격 중 ‘7일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의2제2항. 담배 성분 등의 표시 중 ‘1개월 이내’. -/
abbrev bound25s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조의2제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조의2제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조의2제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2제2항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound27s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조의2제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount27s2p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의3. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount27s3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제28조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Tobacco
