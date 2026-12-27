import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가유공자 등 예우 및 지원에 관한 법률 -/

namespace KoreanLaw.MeritoriousPersons

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제74조의5제1항. 설치 선언. -/
def «설치».«보훈심사위원회» : Institution .meritoriousPersons :=
  ⟨"보훈심사위원회", "제74조의5제1항", .required, "이 법에 따른 보상 등에 관련된 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국가보훈부장관 소속으로 보훈심사위원회를 둔다.\n1. 「국가보훈 기본법」 제3조제2호에 따른 국가보훈대상자 중 보훈심사위원회의 심의ㆍ의결을 거치도록 규정된 사람의 등록 요건의 인정 여부에 관한 사항\n2. 제6조의4에 따른 상이정도의 판정에 관한 사항\n3. 제6조의5제1항에 따른 상이의 추가인정 여부에 관한 사항\n4. 제9조에 따른 권리소멸의 확인에 관한 사항\n5. 제13조제2항제2호에 따른 국가유공자를 주로 부양하거나 양육한 사람의 확인에 관한 사항\n6. 제74조의10에 따른 재심의에 관한 사항\n7. 제74조의11에 따른 행위규범과 그 운영에 관한 사항\n8. 제74조의14제2항에 따른 위원의 기피에 관한 사항\n9. 제74조의18에 따른 이의신청에 관한 사항\n10. 제75조제4항에 따른 보훈급여금 등의 결손처분에 관한 사항\n11. 제76조에 따른 보훈급여금 등의 반환의무 면제에 관한 사항\n12. 제78조제1항에 따른 보상정지 기간 및 보상의 정도에 관한 사항\n13. 제79조제1항제5호에 해당하는 사람에 대한 법 적용 대상 제외 여부 및 같은 조 제3항에 따른 법 적용 대상자로의 결정 여부에 관한 사항\n14. 국가유공자 등의 등록 요건에 관한 심사 기준의 정립에 관한 사항\n15. 그 밖에 다른 법령에서 보훈심사위원회의 소관으로 규정한 사항"⟩

/-- 제74조의7제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .meritoriousPersons :=
  ⟨"분과위원회", "제74조의7제1항", .optional, "보훈심사위원회는 제74조의5제1항제1호부터 제5호까지, 제10호부터 제13호까지 및 제15호의 사항에 관한 업무를 효율적으로 수행하기 위하여 분야별로 6개 이내의 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제74조의18제2항. 처분을 받은 날부터 이의신청 기한. -/
abbrev objection (daysFromReceipt : Nat) : Prop :=
  daysFromReceipt ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 적용 대상 국가유공자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제4조제1항제4호. 적용 대상 국가유공자 중 ‘6개월 이내’. -/
abbrev bound4p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제1항제6호. 적용 대상 국가유공자 중 ‘6개월 이내’. -/
abbrev bound4p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제1항제15호. 적용 대상 국가유공자 중 ‘6개월 이내’. -/
abbrev bound4p1i15 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제6항. 적용 대상 국가유공자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항. 유족 또는 가족의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound5p6 (age : Nat) : Prop :=
  age < 60

/-- 제5조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound5p6n2 (age : Nat) : Prop :=
  age < 60

/-- 제6조의2제1항. 국가유공자 등의 변동신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제6조의3제3항. 신체검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제4항. 신체검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의6제1항. 상이등급 판정 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제4항. 보상받을 권리의 발생시기 및 소멸시기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 보상금 중 ‘25세 미만’. -/
abbrev bound12p2 (age : Nat) : Prop :=
  age < 25

/-- 제12조제2항. 보상금 중 ‘25세 미만’. -/
abbrev bound12p2n2 (age : Nat) : Prop :=
  age < 25

/-- 제13조제2항. 보상금 지급순위 중 ‘2명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제3항. 보상금 지급순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 생활조정수당 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조의2제3항. 생활조정수당 지급 신청 중 각 호의 결합(모두). -/
abbrev allItems14s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제14조의5제1항. 생활조정수당 신청의 촉진 중 ‘1회 이상’. -/
abbrev bound14s5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조의5제1항. 생활조정수당 신청의 촉진 중 ‘매년’의 주기. -/
abbrev annual14s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제1항. 부양가족수당 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제1항. 무공영예수당 중 ‘60세 이상’. -/
abbrev bound16s2p1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제16조의2제1항. 무공영예수당 중 ‘60세 이상’. -/
abbrev bound16s2p1n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제16조의3제1항. 6ㆍ25전몰군경자녀수당 중 ‘2명 이상’. -/
abbrev bound16s3p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제22조제3항. 교육지원 대상자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 외국인학교 등에 다니는 교육지원 대상자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 학습보조비의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2호. 취업지원 실시기관 중 ‘20명 이상’. -/
abbrev bound30i2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제30조제2호. 취업지원 실시기관 중 ‘200명 미만’. -/
abbrev bound30i2n2 (people : Nat) : Prop :=
  people < 200

/-- 제32조제1항. 국가기관등의 채용 의무 중 ‘5명 이상’. -/
abbrev bound32p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제33조의2제3항. 기업체 등의 우선고용 의무 등 중 ‘5명 이상’. -/
abbrev bound33s2p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제34조의2제2항. 취업지원 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 취업사실 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의2제1항. 채용 또는 고용인원의 산정 중 ‘1명 미만’. -/
abbrev bound37s2p1 (people : Nat) : Prop :=
  people < 1

/-- 제37조의2제1항. 채용 또는 고용인원의 산정 중 ‘1명 이상’. -/
abbrev bound37s2p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제42조제5항. 진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제6항. 진료 중 ‘2명 이상’. -/
abbrev bound42p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제42조제7항. 진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제7항제3호. 진료 중 ‘65세 이상’. -/
abbrev bound42p7i3 (age : Nat) : Prop :=
  age ≥ 65

/-- 제42조제7항제4호. 진료 중 ‘65세 이상’. -/
abbrev bound42p7i4 (age : Nat) : Prop :=
  age ≥ 65

/-- 제42조제7항제4호. 진료 중 ‘2명 이상’. -/
abbrev bound42p7i4n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제47조제2항. 대부 대상자 중 ‘2명 이상’. -/
abbrev bound47p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제56조제7항. 담보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조. 양로지원 중 ‘65세 이상’. -/
abbrev bound63 (age : Nat) : Prop :=
  age ≥ 65

/-- 제63조. 양로지원 중 ‘60세 이상’. -/
abbrev bound63n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제63조. 양로지원 중 ‘60세 이상’. -/
abbrev bound63n3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제63조. 양로지원 중 ‘55세 이상’. -/
abbrev bound63n4 (age : Nat) : Prop :=
  age ≥ 55

/-- 제68조의5제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation68s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제73조. 6ㆍ18자유상이자에 대한 준용 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제1항. 전투종사군무원 등에 대한 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의6제1항. 보훈심사위원회의 구성과 임명 등 중 ‘210명 이내’. -/
abbrev bound74s6p1 (people : Nat) : Prop :=
  people ≤ 210

/-- 제74조의6제1항. 보훈심사위원회의 구성과 임명 등 중 ‘5명 이내’. -/
abbrev bound74s6p1n2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제74조의6제2항. 보훈심사위원회의 구성과 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제74조의6제2항제1호. 보훈심사위원회의 구성과 임명 등 중 ‘5년 이상’. -/
abbrev bound74s6p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제74조의6제2항제3호. 보훈심사위원회의 구성과 임명 등 중 ‘6년 이상’. -/
abbrev bound74s6p2i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제74조의6제2항제4호. 보훈심사위원회의 구성과 임명 등 중 ‘6년 이상’. -/
abbrev bound74s6p2i4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제74조의6제2항제5호. 보훈심사위원회의 구성과 임명 등 중 ‘3년 이상’. -/
abbrev bound74s6p2i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제74조의6제2항제6호. 보훈심사위원회의 구성과 임명 등 중 ‘10년 이상’. -/
abbrev bound74s6p2i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제74조의8제1항. 자료제출 요구 및 사실조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s8p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제74조의10. 재심의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의11제3항. 위원의 행위규범 중 각 호의 결합(모두). -/
abbrev allItems74s11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제74조의13제1항. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의14제1항. 위원의 제척ㆍ기피 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조의18제1항. 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의18제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound74s18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조의18제4항. 이의신청 중 ‘90일 이내’. -/
abbrev bound74s18p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제75조제1항. 보훈급여금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제79조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항제3호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound79p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제79조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound79p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제79조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제79조제6항. 이 법 적용 대상으로부터의 배제 중 ‘1회 이상’. -/
abbrev bound79p6 (times : Nat) : Prop :=
  times ≥ 1

/-- 제79조제7항. 이 법 적용 대상으로부터의 배제 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation79p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제82조의7제1항. 포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem82s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제85조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound85p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제85조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount85p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제85조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound85p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount85p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제86조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MeritoriousPersons
