import KoreanLaw.Core

/-! 호스피스ㆍ완화의료 및 임종과정에 있는 환자의 연명의료결정에 관한 법률 -/

namespace KoreanLaw.LifeSustainingTreatment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제9호. ‘사전연명의료의향서’의 정의 중 ‘19세 이상’. -/
abbrev bound2i9 (age : Nat) : Prop :=
  age ≥ 19

/-- 제6조제1항. 호스피스의 날 지정 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 종합계획의 시행ㆍ수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 종합계획의 시행ㆍ수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제4항. 종합계획의 시행ㆍ수립 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 국가호스피스연명의료위원회 중 ‘15인 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제4항. 연명의료계획서의 작성ㆍ등록 등 중 각 호의 결합(모두). -/
abbrev allItems10p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제11조제5항. 사전연명의료의향서 등록기관 중 ‘1개월 이상’. -/
abbrev bound11p5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제11조제6항. 사전연명의료의향서 등록기관 중 ‘1개월 이상’. -/
abbrev bound11p6 (months : Nat) : Prop :=
  months ≥ 1

/-- 제12조제3항. 사전연명의료의향서의 작성ㆍ등록 등 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조제8항. 사전연명의료의향서의 작성ㆍ등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 등록기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 등록기관의 지정 취소 중 ‘2년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제3항. 의료기관윤리위원회의 설치 및 운영 등 중 ‘5명 이상’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제14조제3항. 의료기관윤리위원회의 설치 및 운영 등 중 ‘2명 이상’. -/
abbrev bound14p3n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제7항. 의료기관윤리위원회의 설치 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 연명의료중단등결정 이행의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 환자의 의사 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘19세 이상’. -/
abbrev bound17p1i3 (age : Nat) : Prop :=
  age ≥ 19

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘19세 이상’. -/
abbrev bound17p1i3n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘2명 이상’. -/
abbrev bound17p1i3n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 환자의 의사를 확인할 수 없는 경우의 연명의료중단등결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제2호. 환자의 의사를 확인할 수 없는 경우의 연명의료중단등결정 중 ‘19세 이상’. -/
abbrev bound18p1i2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제22조. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제3항. 중앙호스피스센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 권역별호스피스센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제5항. 호스피스종합정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 호스피스전문기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 호스피스전문기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제3항. 호스피스전문기관의 지정 취소 등 중 ‘2년 이내’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제39조. 벌칙 중 ‘3년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조. 자격정지의 병과 중 ‘7년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 7

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LifeSustainingTreatment
