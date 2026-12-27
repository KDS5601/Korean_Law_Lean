import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 세월호 선체조사위원회의 설치 및 운영에 관한 특별법 -/

namespace KoreanLaw.SewolHull

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«4ㆍ16세월호참사» : LegalTerm .sewolHull :=
  ⟨"4ㆍ16세월호참사", "제2조제1호", "\"4ㆍ16세월호참사\"란 2014년 4월 16일 전남광주통합특별시 진도군 조도면 부근 해상에서 여객선 세월호가 침몰하여 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .sewolHull :=
  ⟨"희생자", "제2조제2호", "\"희생자\"란 4ㆍ16세월호참사 당시 세월호에 승선하여 사망하거나 수습되지 아니한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .sewolHull :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 4ㆍ16세월호참사 당시 세월호에 승선한 사람 중 희생자 외의 사람(세월호의 선원으로서 여객의 구조에 필요한 조치를 하지 아니하고 탈출한 사람은 제외한다)\n나. 희생자의 배우자ㆍ직계존비속ㆍ형제자매\n다. 가목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미수습자» : LegalTerm .sewolHull :=
  ⟨"미수습자", "제2조제4호", "\"미수습자\"란 4ㆍ16세월호참사 당시 세월호에 승선하여 수습되지 아니한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«희생자가족대표» : LegalTerm .sewolHull :=
  ⟨"희생자가족대표", "제2조제5호", "\"희생자가족대표\"란 사단법인 \"4ㆍ16세월호참사 진상규명 및 안전사회 건설을 위한 피해자 가족협의회\"를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«선체조사» : LegalTerm .sewolHull :=
  ⟨"선체조사", "제2조제6호", "\"선체조사\"란 4ㆍ16세월호참사의 사고 원인을 규명하기 위하여 실시하는 선체에 대한 각종 조사와 이와 관련한 과학적 추론을 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«세월호 선체조사위원회» : Institution .sewolHull :=
  ⟨"세월호 선체조사위원회", "제3조", .required, "세월호 선체를 조사하는 등의 업무를 수행하기 위하여 세월호 선체조사위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .sewolHull :=
  ⟨"소위원회", "제16조제1항", .required, "위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 다음 각 호의 소위원회를 둔다.\n1. 선체ㆍ유류품ㆍ유실물 조사 및 미수습자 수습 소위원회\n2. 선체 처리 소위원회"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .sewolHull :=
  ⟨"징계위원회", "제20조제1항", .required, "위원회 직원에 대한 징계처분을 의결하기 위하여 위원회에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 세월호 선체조사위원회의 최초 조사개시일부터 활동기간과 의결에 의한 1회 연장. -/
abbrev activity (difficult resolved : Prop) (monthsFromFirstInquiry extensions extraMonths : Nat) :
    Prop :=
  monthsFromFirstInquiry ≤ 6 + extraMonths ∧ extensions ≤ 1 ∧ (extraMonths > 0 → difficult ∧
    resolved ∧ extensions = 1 ∧ extraMonths ≤ 4)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제2항. 위원회의 구성 등 중 ‘3분의 2 이상’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조제2항제1호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제2항제2호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제2항제3호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제2항제4호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제6항. 위원회의 구성 등 중 ‘30일 이내’. -/
abbrev bound6p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 위원회의 활동기간 중 ‘6개월 이내’. -/
abbrev bound7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제1항. 위원회의 활동기간 중 ‘4개월 이내’. -/
abbrev bound7p1n2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제7조제2항. 위원회의 활동기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항제2호. 위원회의 활동기간 중 ‘4개월 이내’. -/
abbrev bound7p2i2 (months : Nat) : Prop :=
  months ≤ 4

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

/-- 제13조. 회의 의사 및 의결정족수 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes13 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제15조제1항. 위원회의 정원 등 중 ‘50명 이내’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 50

/-- 제24조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 조사의 개시 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 조사의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항. 동행명령 중 ‘2회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제30조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 수사 및 재판 기간 등 중 ‘6개월 이내’. -/
abbrev bound30p1n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound30p1n3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제1항. 감사원에 대한 감사요구 중 ‘3개월 이내’. -/
abbrev bound31p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제42조제1항. 종합보고서의 작성과 제출 등 중 ‘3개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제42조제5항. 종합보고서의 작성과 제출 등 중 ‘매년’의 주기. -/
abbrev annual42p5 (years : Nat) : Prop :=
  years = 1

/-- 제43조제3항. 세월호 선체 처리 계획 중 각 호의 결합(모두). -/
abbrev allItems43p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제43조제4항. 세월호 선체 처리 계획 중 ‘매년’의 주기. -/
abbrev annual43p4 (years : Nat) : Prop :=
  years = 1

/-- 제45조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SewolHull
