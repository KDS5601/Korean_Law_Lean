import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 4ㆍ16세월호참사 진상규명 및 안전사회 건설 등을 위한 특별법 -/

namespace KoreanLaw.SewolTruth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«4ㆍ16세월호참사» : LegalTerm .sewolTruth :=
  ⟨"4ㆍ16세월호참사", "제2조제1호", "“4ㆍ16세월호참사”란 2014년 4월 16일 전남광주통합특별시 진도군 조도면 부근 해상에서 여객선 세월호가 침몰하여 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .sewolTruth :=
  ⟨"희생자", "제2조제2호", "“희생자”란 4ㆍ16세월호참사 당시 세월호에 승선하여 사망하거나 생사가 분명하지 아니한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .sewolTruth :=
  ⟨"피해자", "제2조제3호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 4ㆍ16세월호참사 당시 세월호에 승선한 사람 중 희생자 외의 사람(세월호의 선원으로서 여객의 구조에 필요한 조치를 하지 아니하고 탈출한 사람은 제외한다)\n나. 희생자의 배우자ㆍ직계존비속ㆍ형제자매\n다. 가목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매"⟩

/-- 제3조. 설치 선언. -/
def «설치».«4ㆍ16세월호참사 특별조사위원회» : Institution .sewolTruth :=
  ⟨"4ㆍ16세월호참사 특별조사위원회", "제3조", .required, "4ㆍ16세월호참사의 진상을 규명하고 안전사회 건설과 관련된 제도를 개선하며 피해자 지원대책을 점검하는 업무 등을 수행하기 위하여 4ㆍ16세월호참사 특별조사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .sewolTruth :=
  ⟨"소위원회", "제16조제1항", .required, "위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 다음 각 호의 소위원회를 둔다.\n1. 진상규명 소위원회\n2. 안전사회 소위원회\n3. 지원 소위원회"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .sewolTruth :=
  ⟨"징계위원회", "제20조제1항", .required, "위원회 직원에 대한 징계처분을 의결하기 위하여 위원회에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 위원회 구성 완료일부터 활동 기한과 의결에 따른 1회 연장 요건. -/
abbrev activity (difficult resolved : Prop) (monthsFromFormation extensions extraMonths : Nat) :
    Prop :=
  monthsFromFormation ≤ 12 + extraMonths ∧ extensions ≤ 1 ∧ (extraMonths > 0 → extensions =
    1 ∧ difficult ∧ resolved ∧ extraMonths ≤ 6)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제2항제1호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제2호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제3호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제4호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제5호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제6항. 위원회의 구성 등 중 ‘30일 이내’. -/
abbrev bound6p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 위원회의 활동기간 중 ‘1년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제1항. 위원회의 활동기간 중 ‘6개월 이내’. -/
abbrev bound7p1n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제2항. 위원회의 활동기간 중 ‘3개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 위원의 직무상 독립과 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제1항. 위원의 겸직금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 위원회의 정원 등 중 ‘120명 이내’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 120

/-- 제24조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 조사의 개시 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 조사의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 동행명령 중 ‘2회 이상’. -/
abbrev bound27p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘6개월 이내’. -/
abbrev bound29p1n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound29p1n3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 감사원에 대한 감사요구 중 ‘3개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조제1항. 종합보고서의 작성과 제출 등 중 ‘3개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조제5항. 종합보고서의 작성과 제출 등 중 ‘매년’의 주기. -/
abbrev annual47p5 (years : Nat) : Prop :=
  years = 1

/-- 제50조제2항. 희생자가족대표회의 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound51p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제51조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SewolTruth
