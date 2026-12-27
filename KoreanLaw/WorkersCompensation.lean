import KoreanLaw.Core

/-! 산업재해보상보험법 -/

namespace KoreanLaw.WorkersCompensation

/-- 제6조. 근로자를 사용하는 사업과 대통령령상 적용 제외 사업. -/
abbrev covered (employsWorkers excludedByDecree : Prop) : Prop :=
  employsWorkers ∧ ¬excludedByDecree

/-- 제52조. 업무상 부상ㆍ질병 요양으로 취업하지 못한 기간과 휴업급여 일액의 원칙. 반올림 전 금액. -/
abbrev dailyBenefit (daysUnableToWork : Nat) (averageWage dailyAmount : Rat) : Prop :=
  3 < daysUnableToWork ∧ 0 ≤ averageWage ∧ dailyAmount = averageWage * 70 / 100

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조의2제1항. 산업재해근로자의 날 중 ‘매년’의 주기. -/
abbrev annual9s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제16조제3항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조. 임원의 결격사유와 당연퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio22p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제25조제2항. 업무의 지도ㆍ감독 중 ‘2개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조제3항. 보험급여의 종류와 산정 기준 등 중 ‘매년’의 주기. -/
abbrev annual36p3 (years : Nat) : Prop :=
  years = 1

/-- 제36조제4항. 보험급여의 종류와 산정 기준 등 중 ‘매년’의 주기. -/
abbrev annual36p4 (years : Nat) : Prop :=
  years = 1

/-- 제36조제7항. 보험급여의 종류와 산정 기준 등 중 ‘5명 이상’. -/
abbrev bound36p7 (people : Nat) : Prop :=
  people ≥ 5

/-- 제36조제8항. 보험급여의 종류와 산정 기준 등 중 ‘매년’의 주기. -/
abbrev annual36p8 (years : Nat) : Prop :=
  years = 1

/-- 제37조제1항. 업무상의 재해의 인정 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제3항. 요양급여 중 ‘3일 이내’. -/
abbrev bound40p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제43조제3항. 산재보험 의료기관의 지정 및 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제5항. 산재보험 의료기관의 지정 및 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 산재보험 의료기관에 대한 과징금 등 중 ‘5배 이하’. -/
abbrev bound44p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제48조제1항. 의료기관 변경 요양 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 추가상병 요양급여의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조. 휴업급여 중 ‘3일 이내’. -/
abbrev bound52 (days : Nat) : Prop :=
  days ≤ 3

/-- 제58조. 장해보상연금 등의 수급권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제1항. 유족보상연금 수급자격자의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제63조제1항제1호. 유족보상연금 수급자격자의 범위 중 ‘60세 이상’. -/
abbrev bound63p1i1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제63조제1항제2호. 유족보상연금 수급자격자의 범위 중 ‘25세 미만’. -/
abbrev bound63p1i2 (age : Nat) : Prop :=
  age < 25

/-- 제63조제1항제2호의2. 유족보상연금 수급자격자의 범위 중 ‘25세 미만’. -/
abbrev bound63p1i2s2 (age : Nat) : Prop :=
  age < 25

/-- 제63조제1항제3호. 유족보상연금 수급자격자의 범위 중 ‘19세 미만’. -/
abbrev bound63p1i3 (age : Nat) : Prop :=
  age < 19

/-- 제63조제1항제3호. 유족보상연금 수급자격자의 범위 중 ‘60세 이상’. -/
abbrev bound63p1i3n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제64조제1항. 유족보상연금 수급자격자의 자격 상실과 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7

/-- 제64조제3항. 유족보상연금 수급자격자의 자격 상실과 지급 정지 등 중 ‘3개월 이상’. -/
abbrev bound64p3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제65조제1항. 수급권자인 유족의 순위 중 ‘2명 이상’. -/
abbrev bound65p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제70조제3항. 연금의 지급기간 및 지급시기 중 ‘매년’의 주기. -/
abbrev annual70p3 (years : Nat) : Prop :=
  years = 1

/-- 제73조제3항. 직업훈련비용 중 ‘12개월 이내’. -/
abbrev bound73p3 (months : Nat) : Prop :=
  months ≤ 12

/-- 제75조제2항. 직장복귀지원금 등 중 ‘12개월 이내’. -/
abbrev bound75p2 (months : Nat) : Prop :=
  months ≤ 12

/-- 제75조제3항. 직장복귀지원금 등 중 ‘3개월 이내’. -/
abbrev bound75p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제82조제1항. 보험급여의 지급 중 ‘14일 이내’. -/
abbrev bound82p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제83조제1항. 보험급여 지급의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조제1항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제3항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조의2제1항. 부정수급자 명단 공개 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem84s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조의2제1항. 부정수급자 명단 공개 등 중 ‘매년’의 주기. -/
abbrev annual84s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제84조의2제1항제1호. 부정수급자 명단 공개 등 중 ‘2회 이상’. -/
abbrev bound84s2p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제84조의2제1항제1호. 부정수급자 명단 공개 등 중 ‘1억원 이상’(원 단위). -/
abbrev amount84s2p1i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제84조의2제1항제2호. 부정수급자 명단 공개 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount84s2p1i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제87조의2제2항. 구상금협의조정기구 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation87s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제90조의2제1항. 국민건강보험 요양급여 비용의 정산 중 ‘2년 이내’. -/
abbrev bound90s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제91조의17제4항. 노무제공자에 대한 보험급여의 산정기준 등 중 ‘매년’의 주기. -/
abbrev annual91s17p4 (years : Nat) : Prop :=
  years = 1

/-- 제91조의21. 플랫폼 운영자에 대한 자료제공 등의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation91s21 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제96조제2항. 기금의 용도 중 ‘100분의 8 이상’. -/
abbrev ratio96p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 8 * base

/-- 제103조제1항. 심사 청구의 제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제103조제3항. 심사 청구의 제기 중 ‘90일 이내’. -/
abbrev bound103p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제103조제4항. 심사 청구의 제기 중 ‘5일 이내’. -/
abbrev bound103p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제105조제1항. 심사 청구에 대한 심리ㆍ결정 중 ‘60일 이내’. -/
abbrev bound105p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제106조제3항. 재심사 청구의 제기 중 ‘90일 이내’. -/
abbrev bound106p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제106조제3항. 재심사 청구의 제기 중 ‘90일 이내’. -/
abbrev bound106p3n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제107조제2항. 산업재해보상보험재심사위원회 중 ‘90명 이내’. -/
abbrev bound107p2 (people : Nat) : Prop :=
  people ≤ 90

/-- 제107조제4항. 산업재해보상보험재심사위원회 중 ‘5분의 2 미만’. -/
abbrev ratio107p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part < 2 * base

/-- 제107조제5항. 산업재해보상보험재심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제107조제5항제2호. 산업재해보상보험재심사위원회 중 ‘10년 이상’. -/
abbrev bound107p5i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제107조제5항제4호. 산업재해보상보험재심사위원회 중 ‘15년 이상’. -/
abbrev bound107p5i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제107조제6항. 산업재해보상보험재심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p6 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제107조제8항. 산업재해보상보험재심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제114조제4항. 보고 등 중 ‘1개월 이내’. -/
abbrev bound114p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제115조제2항. 연금 수급권자등의 출국신고 등 중 ‘1회 이상’. -/
abbrev bound115p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제115조제2항. 연금 수급권자등의 출국신고 등 중 ‘매년’의 주기. -/
abbrev annual115p2 (years : Nat) : Prop :=
  years = 1

/-- 제120조제1항. 보험급여의 일시 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제127조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound127p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제127조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount127p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제127조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound127p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제127조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount127p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제127조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제127조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount127p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제127조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제127조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount127p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제128조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare128 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제129조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount129p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제129조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem129p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제129조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount129p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제129조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem129p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제129조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount129p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WorkersCompensation
