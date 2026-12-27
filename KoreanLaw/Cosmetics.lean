import KoreanLaw.Core

/-! 화장품법 -/

namespace KoreanLaw.Cosmetics

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘안전용기ㆍ포장’의 정의 중 ‘5세 미만’. -/
abbrev bound2i4 (age : Nat) : Prop :=
  age < 5

/-- 제2조의3제1항. 화장품의 날 중 ‘매년’의 주기. -/
abbrev annual2s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제3조의5. 맞춤형화장품조제관리사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s5 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제3조의8. 맞춤형화장품조제관리사 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제6항. 영업자의 의무 등 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 영업자의 의무 등 중 ‘매년’의 주기. -/
abbrev annual5p7 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 폐업 등의 신고 중 ‘1개월 미만’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months < 1

/-- 제6조제4항. 폐업 등의 신고 중 ‘7일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제1항. 부당한 표시ㆍ광고 행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제14조제3항. 표시ㆍ광고 내용의 실증 등 중 ‘15일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조. 영업의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제16조제1항. 판매 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 판매 등의 금지 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제4항. 소비자화장품안전관리감시원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제4항. 회수ㆍ폐기명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제1항. 위해화장품의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item1s2 item2 item2s2 item2s3 item3 item4 item5 item5s2 item6 item6s2 item6s3 item8 item9 item10 item11 item12 item13 item13s2 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14

/-- 제24조의2. 기능성화장품의 인정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의4제2항. 직접구매 해외화장품에 대한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item1s3 item1s4 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1s2 item2 item3 item3s2 item4 item4s2 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제40조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Cosmetics
