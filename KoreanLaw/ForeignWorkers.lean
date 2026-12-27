import KoreanLaw.Core

/-! 외국인근로자의 고용 등에 관한 법률 -/

namespace KoreanLaw.ForeignWorkers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 외국인력정책위원회 중 ‘20명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제1항. 외국인근로자 도입계획의 공표 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조의4제1항. 외국인 취업교육기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조의4제1항. 외국인 취업교육기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound11s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의4제1항제3호. 외국인 취업교육기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound11s4p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제1항. 외국인근로자 고용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제4항. 출국만기보험ㆍ신탁 중 ‘1개월 이내’. -/
abbrev bound13p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조의2제1항. 취업활동 기간 제한에 관한 특례 중 ‘2년 미만’. -/
abbrev bound18s2p1 (years : Nat) : Prop :=
  years < 2

/-- 제18조의4제1항. 재입국 취업 제한의 특례 중 각 호의 결합(모두). -/
abbrev allItems18s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조의4제1항제3호. 재입국 취업 제한의 특례 중 ‘1년 이상’. -/
abbrev bound18s4p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 외국인근로자 고용허가 또는 특례고용가능확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 외국인근로자 고용허가 또는 특례고용가능확인의 취소 중 ‘15일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제20조제1항. 외국인근로자 고용의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제22조의2제1항. 주거시설의 제공 등 중 각 호의 결합(모두). -/
abbrev allItems22s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조제1항. 사업 또는 사업장 변경의 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항. 사업 또는 사업장 변경의 허용 중 ‘3개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제3항. 사업 또는 사업장 변경의 허용 중 ‘1개월 이내’. -/
abbrev bound25p3n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제27조제4항. 수수료의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의3제1항. 대행기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의3제1항. 대행기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound27s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제32조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조제1항제5호. 과태료 중 ‘3회 이상’. -/
abbrev bound32p1i5 (times : Nat) : Prop :=
  times ≥ 3

end KoreanLaw.ForeignWorkers
