import KoreanLaw.Core

/-! 소프트웨어 진흥법 -/

namespace KoreanLaw.Software

/-- 제21조제1항. 소프트웨어프로세스 품질인증의 기본 유효기간과 대통령령에 따른 연장(개월). -/
abbrev validity (extendedByDecree : Prop) (termMonths : Nat) : Prop :=
  termMonths = 36 ∨ (extendedByDecree ∧ 36 < termMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제9조제3항. 지역별 소프트웨어산업 진흥 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항제2호. 지역별 소프트웨어산업 진흥 중 ‘3개월 이상’. -/
abbrev bound9p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제11조제3항. 소프트웨어진흥시설 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제6항. 소프트웨어진흥시설 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 소프트웨어진흥단지 지정ㆍ조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제5항. 소프트웨어 품질인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제5항제2호. 소프트웨어 품질인증 등 중 ‘3개월 이상’. -/
abbrev bound20p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제21조제5항. 소프트웨어프로세스 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제5항제2호. 소프트웨어프로세스 품질인증 중 ‘3개월 이상’. -/
abbrev bound21p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제22조제3항. 소프트웨어인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항제2호. 소프트웨어인력 양성 중 ‘3개월 이상’. -/
abbrev bound22p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제26조제1항. 연구활동의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제3항. 공정계약의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 민간투자형 소프트웨어사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제1항. 임대형 민자 소프트웨어사업 정부지급금추계서의 작성 중 ‘매년’의 주기. -/
abbrev annual40s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제41조제1항. 소프트웨어사업의 수요 예보 중 ‘2회 이상’. -/
abbrev bound41p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제41조제2항. 소프트웨어사업의 수요 예보 중 ‘2회 이상’. -/
abbrev bound41p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제48조제2항. 중소 소프트웨어사업자의 사업 참여 지원 중 ‘1년 이상’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조제3항. 중소 소프트웨어사업자의 사업 참여 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제2항. 하도급 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제4항. 상용소프트웨어 품질성능 평가시험 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제4항제2호. 상용소프트웨어 품질성능 평가시험 중 ‘3개월 이상’. -/
abbrev bound55p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제56조제2항. 소프트웨어사업 품질관리 등 중 ‘매년’의 주기. -/
abbrev annual56p2 (years : Nat) : Prop :=
  years = 1

/-- 제57조제3항. 소프트웨어사업 관리ㆍ감독 및 개선권고 중 ‘1개월 이내’. -/
abbrev bound57p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제58조제3항. 소프트웨어사업자 실적 등 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조제1항. 소프트웨어사업의 하자담보책임 중 ‘1년 이내’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제2항. 소프트웨어사업의 하자담보책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제4항. 소프트웨어공제조합의 설립 중 ‘3개월 이내’. -/
abbrev bound61p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제68조제1항. 공제조합의 지분취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제74조제2항. 출연금 환수 중 ‘30일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제77조. 벌칙 중 ‘3년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 3

/-- 제77조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare78 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제79조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Software
