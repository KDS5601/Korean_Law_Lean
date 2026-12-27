import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 순직 해병 수사 방해 및 사건 은폐 등의 진상규명을 위한 특별검사의 임명 등에 관한 법률 -/

namespace KoreanLaw.MarineInquiry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제3항. 정의 선언. -/
def «정의».«관련 사건» : LegalTerm .marineInquiry :=
  ⟨"관련 사건", "제2조제3항", "이 법에서 “관련 사건”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 범인은닉죄, 증거인멸죄, 위증죄, 허위감정통역죄 또는 장물에 관한 죄와 그 본범의 죄\n2. 제1항 각 호의 사건과 관련하여 영장에 의하여 확보한 증거물을 공통으로 하는 범죄\n3. 이 사건 범죄수익의 원인 또는 그 처분으로 인한 「형법」 제129조부터 제133조까지, 제355조 및 제356조의 죄\n4. 제1항 각 호의 사건과 관련하여 1개의 목적을 위하여 동시 또는 수단결과의 관계에서 행하여진 범죄\n5. 제1항제1호부터 제7호까지 관련된 의혹 사건과 관련된 고소 및 고발 사건"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국회의장의 시행일부터 특별검사 임명 요청. -/
abbrev request (written toPresident : Prop) (days persons : Nat) : Prop :=
  days ≤ 2 ∧ persons = 1 ∧ written ∧ toPresident

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3항. 특별검사의 수사대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제1항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제2항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제2항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p2n2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제3항. 특별검사의 임명 중 ‘5일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제3조제3항. 특별검사의 임명 중 ‘15년 이상’. -/
abbrev bound3p3n2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제3조제4항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제4조. 특별검사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제3호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound4i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제4항. 특별검사의 직무범위와 권한 등 중 ‘60명 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 60

/-- 제6조제5항. 특별검사의 직무범위와 권한 등 중 ‘10분의 1 이상’. -/
abbrev ratio6p5 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제7조제1항. 특별검사보와 특별수사관 등 중 ‘7년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제7조제1항. 특별검사보와 특별수사관 등 중 ‘3일 이내’. -/
abbrev bound7p1n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제7조제3항. 특별검사보와 특별수사관 등 중 ‘50명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 50

/-- 제9조제1항. 수사기간 등 중 ‘20일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제2항. 수사기간 등 중 ‘60일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제9조제6항. 수사기간 등 중 ‘3일 이내’. -/
abbrev bound9p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제10조제1항. 재판기간 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항. 재판기간 등 중 ‘3개월 이내’. -/
abbrev bound10p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조. 사건의 처리보고 중 ‘10일 이내’. -/
abbrev bound11 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제5항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound17 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound17n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제3항제2호. 이의신청 중 ‘24시간 이내’. -/
abbrev bound19p3i2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제19조제4항. 이의신청 중 ‘48시간 이내’. -/
abbrev bound19p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제20조. 벌칙 중 ‘5년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조. 형벌 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.MarineInquiry
