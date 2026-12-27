import KoreanLaw.Core

/-! 순환경제사회 전환 촉진법 -/

namespace KoreanLaw.CircularEconomy

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 순환경제기본계획의 수립ㆍ시행 중 ‘10년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 10

/-- 제10조제2항. 순환경제기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제10조제6항. 순환경제기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 시행계획 및 집행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle11p2 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 순환경제 통계조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 사업자의 순환경제 성과관리 및 지원 중 ‘1개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제1항. 순환자원의 인정 중 각 호의 결합(모두). -/
abbrev allItems21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제21조제3항. 순환자원의 인정 중 ‘2회 이상’. -/
abbrev bound21p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조제1항. 순환자원의 인정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 순환자원의 인정 취소 중 ‘30일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 순환자원의 고시 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제4항. 순환자원의 고시 중 ‘매년’의 주기. -/
abbrev annual23p4 (years : Nat) : Prop :=
  years = 1

/-- 제25조제4항. 순환자원의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제4항. 순환자원의 품질인증 중 ‘1년 이내’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제4항제2호. 순환자원의 품질인증 중 ‘1년 이상’. -/
abbrev bound25p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조제1항. 순환경제 신기술ㆍ서비스심의위원회 중 ‘2분의 1 이상’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제27조제2항. 순환경제 신기술ㆍ서비스심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 순환경제 신기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제3항. 순환경제 신기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound28p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제4항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제10항. 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound30p10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제4항. 규제특례의 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제9항. 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound32p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제1항. 임시허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제3항. 임시허가 중 ‘30일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제4항. 임시허가 중 ‘90일 이내’. -/
abbrev bound33p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조제9항. 임시허가 중 ‘2년 이하’. -/
abbrev bound33p9 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제9항. 임시허가 중 ‘2년 이하’. -/
abbrev bound33p9n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항. 임시허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제6항. 폐기물처분부담금 중 ‘30일 이상’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제36조제10항. 폐기물처분부담금 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제11항. 폐기물처분부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제4항. 순환경제정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 규제의 존속기한 및 재검토기한 중 ‘3년마다’. -/
abbrev cycle49p2 (years : Nat) : Prop :=
  years = 3

/-- 제50조. 벌칙 중 ‘2년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CircularEconomy
