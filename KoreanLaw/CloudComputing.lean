import KoreanLaw.Core

/-! 클라우드컴퓨팅 발전 및 이용자 보호에 관한 법률 -/

namespace KoreanLaw.CloudComputing

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 및 시행계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획 및 시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제3항. 기본계획 및 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 기본계획 및 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 클라우드컴퓨팅 사업의 수요예보 중 ‘1회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제2항. 클라우드컴퓨팅 사업의 수요예보 중 ‘1회 이상’. -/
abbrev bound13p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound14p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제3항. 국가기관등의 클라우드컴퓨팅서비스 이용 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의3제1항. 보안인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의4제1항. 인증기관 및 평가기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의4제1항. 인증기관 및 평가기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound23s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항. 침해사고 등의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 이용자 정보의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조. 벌칙 중 ‘5년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조. 벌칙 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CloudComputing
