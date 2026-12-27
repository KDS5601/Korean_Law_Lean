import KoreanLaw.Core

/-! 노인장기요양보험법 -/

namespace KoreanLaw.LongTermCare

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘노인등’의 정의 중 ‘65세 이상’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제2조제1호. ‘노인등’의 정의 중 ‘65세 미만’. -/
abbrev bound2i1n2 (age : Nat) : Prop :=
  age < 65

/-- 제2조제2호. ‘장기요양급여’의 정의 중 ‘6개월 이상’. -/
abbrev bound2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제6조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제12조. 장기요양인정의 신청자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 장기요양인정 신청의 조사 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제2항. 등급판정 등 중 ‘6개월 이상’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제15조제4항. 등급판정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 장기요양등급판정기간 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 장기요양등급판정기간 중 ‘30일 이내’. -/
abbrev bound16p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 장기요양인정의 유효기간 중 ‘1년이상’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제2항. 장기요양인정 신청 등에 대한 대리 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 가족요양비 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조의2제3항. 폐쇄회로 텔레비전의 설치 등 중 ‘60일 이상’. -/
abbrev bound33s2p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제33조의3제1항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의3제2항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제4항. 영상정보의 열람금지 등 중 ‘1회 이상’. -/
abbrev bound33s3p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조의3제4항. 영상정보의 열람금지 등 중 ‘매년’의 주기. -/
abbrev annual33s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제35조의3제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의3제4항. 인권교육 중 ‘6개월 이내’. -/
abbrev bound35s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의4제1항. 장기요양요원의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2. 시정명령 중 ‘6개월 이내’. -/
abbrev bound36s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제1항. 장기요양기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item1s2 item2 item2s2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제1항제2호의2. 장기요양기관 지정의 취소 등 중 ‘3개월 이내’. -/
abbrev bound37p1i2s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제37조제1항제3호의5. 장기요양기관 지정의 취소 등 중 ‘1년 이상’. -/
abbrev bound37p1i3s5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제8항. 장기요양기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의2제1항. 과징금의 부과 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount37s2p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제37조의2제2항. 과징금의 부과 등 중 ‘5배 이하’. -/
abbrev bound37s2p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제37조의3제1항. 위반사실 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의3제1항제1호. 위반사실 등의 공표 중 ‘1천만원 이상’(원 단위). -/
abbrev amount37s3p1i1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제37조의3제1항제2호. 위반사실 등의 공표 중 ‘100분의 10 이상’. -/
abbrev ratio37s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제37조의4제1항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조의4제2항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조의4제2항제3호. 행정제재처분 효과의 승계 중 ‘3년 이내’. -/
abbrev bound37s4p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제1항. 장기요양급여비용 등의 산정 중 ‘매년’의 주기. -/
abbrev annual39p1 (years : Nat) : Prop :=
  years = 1

/-- 제40조제4항. 본인부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제46조제1항. 장기요양위원회의 구성 중 ‘16인 이상 22인 이하’. -/
abbrev bound46p1 (people : Nat) : Prop :=
  people ≥ 16 ∧ people ≤ 22

/-- 제52조제4항. 등급판정위원회의 설치 중 ‘1인 이상’. -/
abbrev bound52p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제53조의2제2항. 장기요양급여심사위원회의 설치 중 ‘10명 이하’. -/
abbrev bound53s2p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제55조제2항. 심사청구 중 ‘90일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제55조제4항. 심사청구 중 ‘50명 이내’. -/
abbrev bound55p4 (people : Nat) : Prop :=
  people ≤ 50

/-- 제56조제1항. 재심사청구 중 ‘90일 이내’. -/
abbrev bound56p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제56조제2항. 재심사청구 중 ‘20인 이내’. -/
abbrev bound56p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제58조제1항. 국가의 부담 중 ‘매년’의 주기. -/
abbrev annual58p1 (years : Nat) : Prop :=
  years = 1

/-- 제60조제1항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제2항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제67조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound67p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item4s2 item6 item7 item8 item9 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제69조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.LongTermCare
