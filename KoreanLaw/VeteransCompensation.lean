import KoreanLaw.Core

/-! 보훈보상대상자 지원에 관한 법률 -/

namespace KoreanLaw.VeteransCompensation

/-- 제37조제3항. 취업지원 대상자 추천 시 후보자 수가 채용예정인원을 초과하는 경우의 복수 추천 의무. -/
abbrev multipleRequired (eligible vacancies : Nat) : Prop :=
  vacancies < eligible

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 적용 대상 보훈보상대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제1항제2호. 적용 대상 보훈보상대상자 중 ‘6개월 이내’. -/
abbrev bound2p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제2조제1항제4호. 적용 대상 보훈보상대상자 중 ‘6개월 이내’. -/
abbrev bound2p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제2조제3항. 적용 대상 보훈보상대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제5항. 유족 또는 가족의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound3p6 (age : Nat) : Prop :=
  age < 60

/-- 제3조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound3p6n2 (age : Nat) : Prop :=
  age < 60

/-- 제5조제1항. 보훈보상대상자 등의 변동신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제8조제4항. 보상받을 권리의 발생시기 및 소멸시기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 보상금 중 ‘25세 미만’. -/
abbrev bound11p2 (age : Nat) : Prop :=
  age < 25

/-- 제11조제2항. 보상금 중 ‘25세 미만’. -/
abbrev bound11p2n2 (age : Nat) : Prop :=
  age < 25

/-- 제12조제2항. 보상금 지급순위 중 ‘2명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제3항. 보상금 지급순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 생활조정수당 중 ‘2명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제3항. 생활조정수당 지급 신청 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제1항. 부양가족수당 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 외국인학교 등에 다니는 교육지원 대상자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 학습보조비의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2호. 취업지원 실시기관 중 ‘20명 이상’. -/
abbrev bound34i2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제34조제2호. 취업지원 실시기관 중 ‘200명 미만’. -/
abbrev bound34i2n2 (people : Nat) : Prop :=
  people < 200

/-- 제37조제1항. 국가기관등의 채용 의무 중 ‘5명 이상’. -/
abbrev bound37p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제39조제3항. 기업체 등의 우선고용 의무 등 중 ‘5명 이상’. -/
abbrev bound39p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제42조제2항. 취업지원 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 취업사실 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 채용 또는 고용 인원의 산정 중 ‘1명 미만’. -/
abbrev bound47p1 (people : Nat) : Prop :=
  people < 1

/-- 제47조제1항. 채용 또는 고용 인원의 산정 중 ‘1명 이상’. -/
abbrev bound47p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제51조제6항. 진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제6항. 진료 중 ‘65세 이상’. -/
abbrev bound51p6 (age : Nat) : Prop :=
  age ≥ 65

/-- 제53조의5제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation53s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조의2. 양로지원 중 ‘65세 이상’. -/
abbrev bound54s2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제54조의2. 양로지원 중 ‘60세 이상’. -/
abbrev bound54s2n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제54조의4제1항. 수송시설의 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조의5. 고궁 등의 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제6항. 담보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제1항. 보훈급여금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation70p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제72조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항제3호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound72p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제72조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound72p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제72조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제75조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound75p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제75조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount75p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제76조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount76p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VeteransCompensation
