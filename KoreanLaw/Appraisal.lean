import KoreanLaw.Core

/-! 감정평가 및 감정평가사에 관한 법률 -/

namespace KoreanLaw.Appraisal

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 시험의 일부면제 중 ‘5년 이상’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항. 부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 등록 및 갱신등록 중 ‘3년 이상’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조제1항. 등록 및 갱신등록의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 사무소 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제6항. 설립 등 중 ‘20일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제29조제11항. 설립 등 중 ‘3개월 이내’. -/
abbrev bound29p11 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 자본금 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제31조제2항. 자본금 등 중 ‘6개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항. 인가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제32조제1항. 인가취소 등 중 ‘2년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제1항제7호. 인가취소 등 중 ‘3개월 이내’. -/
abbrev bound32p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조제2항. 회칙 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제39조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제39조제1항제12호. 징계 중 ‘1년 이상’. -/
abbrev bound39p1i12 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제1항제12호. 징계 중 ‘2회 이상’. -/
abbrev bound39p1i12n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조의2제2항. 징계의 공고 중 ‘3개월 이상’. -/
abbrev bound39s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제42조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound42p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound42p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제1항. 과징금 납부기한의 연장과 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 과징금 납부기한의 연장과 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조. 벌칙 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item5 item7 : Prop) : Prop :=
  item5 ∨ item7

/-- 제52조제2항. 과태료 중 ‘400만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제52조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항. 과태료 중 ‘150만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 1500000

end KoreanLaw.Appraisal
