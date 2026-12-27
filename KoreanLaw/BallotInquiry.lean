import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제9회 전국동시지방선거 투표용지 부족 사태 등 국민참정권 침해 의혹 진상규명을 위한 특별검사의 임명 등에 관한 법률 -/

namespace KoreanLaw.BallotInquiry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제3항. 정의 선언. -/
def «정의».«관련 사건» : LegalTerm .ballotInquiry :=
  ⟨"관련 사건", "제2조제3항", "이 법에서 “관련 사건”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 범인은닉죄, 범인도피죄, 증거인멸죄, 위증죄, 허위감정통역죄 또는 장물에 관한 죄와 그 본범의 죄\n2. 제1항 각 호의 사건과 관련하여 영장에 의하여 확보한 증거물을 공통으로 하는 죄\n3. 이 사건 범죄수익의 원인 또는 그 처분으로 인한 「형법」 제129조부터 제133조까지, 제355조 및 제356조의 죄\n4. 제1항 각 호의 사건과 관련하여 1개의 목적을 위하여 동시 또는 수단결과의 관계에서 행하여진 범죄"⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«특별검사후보국민추천위원회» : Institution .ballotInquiry :=
  ⟨"특별검사후보국민추천위원회", "제4조제1항", .required, "특별검사후보자의 추천을 위하여 이 법 시행일부터 2일 이내에 국회에 특별검사후보국민추천위원회(이하 이 조에서 “추천위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 추천위원회 구성. -/
abbrev panel (members chairs : Nat) : Prop :=
  chairs = 1 ∧ members = 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3항. 특별검사의 수사대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제1항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제2항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제3항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제4항. 특별검사의 임명 중 ‘5일 이내’. -/
abbrev bound3p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제3조제4항. 특별검사의 임명 중 ‘15년 이상’. -/
abbrev bound3p4n2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제3조제5항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제3조제6항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제4조제1항. 특별검사후보국민추천위원회 중 ‘2일 이내’. -/
abbrev bound4p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제4조제5항. 특별검사후보국민추천위원회 중 ‘3분의 1 이상’. -/
abbrev ratio4p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제4조제5항. 특별검사후보국민추천위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes4p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제5조. 특별검사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제3호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제4호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제4항. 특별검사의 직무범위와 권한 등 중 ‘70명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 70

/-- 제9조제1항. 특별검사보와 특별수사관 중 ‘7년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제1항. 특별검사보와 특별수사관 중 ‘5일 이내’. -/
abbrev bound9p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제9조제3항. 특별검사보와 특별수사관 중 ‘70명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 70

/-- 제11조제1항. 수사기간 등 중 ‘20일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조제2항. 수사기간 등 중 ‘90일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제11조제6항. 수사기간 등 중 ‘3일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제12조제1항. 재판기간 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제1항. 재판기간 등 중 ‘3개월 이내’. -/
abbrev bound12p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조. 사건의 처리보고 중 ‘10일 이내’. -/
abbrev bound13 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제5항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound19 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound19n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제3항제2호. 이의신청 중 ‘24시간 이내’. -/
abbrev bound21p3i2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제21조제4항. 이의신청 중 ‘48시간 이내’. -/
abbrev bound21p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제23조. 벌칙 중 ‘5년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조. 형벌 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.BallotInquiry
