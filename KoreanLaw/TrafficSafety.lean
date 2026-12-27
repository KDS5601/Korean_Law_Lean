import KoreanLaw.Core

/-! 교통안전법 -/

namespace KoreanLaw.TrafficSafety

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제2항. 재정 및 금융조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual10 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 국가교통안전기본계획 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제16조제1항. 국가교통안전시행계획 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 지역교통안전시행계획 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조의2제3항. 교통안전 우수사업자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 교통시설안전진단 결과의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제40조제2항. 변경사항의 신고 등 중 ‘6개월 이상’. -/
abbrev bound40p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제41조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제43조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제1항제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound43p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제2항. 교통시설안전진단 실시결과의 평가 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation45p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제3항. 교통사고의 조사 등 중 ‘30일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제49조제5항. 교통사고의 조사 등 중 ‘30일 이내’. -/
abbrev bound49p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제53조제3항. 교통안전관리자 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제4항. 교통안전관리자 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 교통안전관리자 자격의 취소 등 중 ‘1년 이내’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조의2제1항. 교통안전담당자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 운행기록장치의 장착 및 운행기록의 활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의3제1항. 운행기록장치 등의 장착 여부에 관한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의3제1항. 교통안전 전문교육의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 비밀유지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조. 벌칙 중 ‘2년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare64 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제65조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item2 item3 item3s2 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제65조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item10s2 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13

/-- 제65조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TrafficSafety
