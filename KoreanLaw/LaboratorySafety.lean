import KoreanLaw.Core

/-! 연구실 안전환경 조성에 관한 법률 -/

namespace KoreanLaw.LaboratorySafety

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 연구실 안전환경 조성 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 연구실 안전환경 조성 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제2항. 연구실안전심의위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제5항. 연구실 안전관리의 정보화 중 ‘1회 이상’. -/
abbrev bound8p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제5항. 연구실 안전관리의 정보화 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제6항. 연구실 안전관리의 정보화 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항제1호. 연구실안전환경관리자의 지정 중 ‘1명 이상’. -/
abbrev bound10p1i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제1항제2호. 연구실안전환경관리자의 지정 중 ‘2명 이상’. -/
abbrev bound10p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조제1항제3호. 연구실안전환경관리자의 지정 중 ‘3명 이상’. -/
abbrev bound10p1i3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제10조제2항. 연구실안전환경관리자의 지정 중 ‘10명 미만’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people < 10

/-- 제10조제3항. 연구실안전환경관리자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 연구실안전환경관리자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 연구실안전관리위원회 중 ‘2분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제1항. 안전점검 및 정밀안전진단 지침 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제14조제3항. 안전점검의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 정밀안전진단의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 안전점검 및 정밀안전진단 실시 결과의 보고 및 공표 중 ‘7일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제4항. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제4항. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 ‘6개월 이내’. -/
abbrev bound17p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제4항제4호. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 ‘6개월 이내’. -/
abbrev bound17p4i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 비용의 부담 등 중 ‘매년’의 주기. -/
abbrev annual22p2 (years : Nat) : Prop :=
  years = 1

/-- 제23조. 연구실사고 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 연구실 사용제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제2항. 보험가입 등 중 ‘매년’의 주기. -/
abbrev annual26p2 (years : Nat) : Prop :=
  years = 1

/-- 제28조제3항. 안전관리 우수연구실 인증제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제3항제2호. 안전관리 우수연구실 인증제 중 ‘1년 이상’. -/
abbrev bound28p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제30조제2항. 권역별연구안전지원센터의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 자격의 취소ㆍ정지처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제2항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제2항. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제46조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LaboratorySafety
