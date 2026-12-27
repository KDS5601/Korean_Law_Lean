import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 윤석열 정권 검찰청, 국가정보원, 감사원 등 국가기관의 조작수사ㆍ조작기소 등 의혹의 진상규명을 위한 특별검사 임명 등에 관한 법률 -/

namespace KoreanLaw.InvestigationInquiry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제3항. 정의 선언. -/
def «정의».«관련 사건» : LegalTerm .investigationInquiry :=
  ⟨"관련 사건", "제2조제3항", "이 법에서 “관련 사건”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 「형법」 제126조, 제127조, 제137조, 제151조, 제152조, 제154조, 제155조, 제227조, 제227조의2, 제229조, 제307조제2항, 제324조, 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제70조제2항, 「국회에서의 증언ㆍ감정 등에 관한 법률」 제14조의 범죄 또는 장물에 관한 죄와 그 본범의 죄\n2. 제1항 각 호의 사건과 관련하여 적법한 절차에 따라 수집한 증거물을 공통으로 하는 죄\n3. 이 사건 범죄수익의 원인 또는 그 처분으로 인한 「형법」 제129조부터 제133조까지, 제355조 및 제356조의 죄\n4. 제1항 각 호의 사건과 관련하여 1개의 목적을 위하여 동시 또는 수단결과의 관계에서 행하여진 범죄\n5. 제1항 각 호의 사건 관련자에 대한 수사단서, 범죄혐의 등 수사의 필요성이 확인되었으나 수사를 개시하지 아니하거나 수사를 중단하거나 수사를 지연시킨 사건"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국회의장의 시행일부터 특별검사 임명 요청. -/
abbrev request (written toPresident : Prop) (days persons : Nat) : Prop :=
  days ≤ 2 ∧ persons = 1 ∧ written ∧ toPresident

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3항. 특별검사의 수사대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제1항. 특별검사의 임명 중 ‘2일 이내’. -/
abbrev bound3p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조제2항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제3조제2항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p2n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제3조제3항. 특별검사의 임명 중 ‘3일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 3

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

/-- 제4조제4호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound4i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제4항. 특별검사의 직무범위와 권한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제4항제1호. 특별검사의 직무범위와 권한 등 중 ‘5분의 3 이상’. -/
abbrev ratio6p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제6조제5항. 특별검사의 직무범위와 권한 등 중 ‘210명 이내’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≤ 210

/-- 제7조제1항. 공소유지변호사 중 ‘5년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제1항. 특별검사보와 특별수사관 중 ‘7년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제8조제1항. 특별검사보와 특별수사관 중 ‘9명 이상 14명 이하’. -/
abbrev bound8p1n2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 14

/-- 제8조제1항. 특별검사보와 특별수사관 중 ‘5일 이내’. -/
abbrev bound8p1n3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제8조제3항. 특별검사보와 특별수사관 중 ‘70명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 70

/-- 제10조제1항. 수사기간 등 중 ‘20일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제10조제2항. 수사기간 등 중 ‘90일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제10조제6항. 수사기간 등 중 ‘3일 이내’. -/
abbrev bound10p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제11조제1항. 재판기간 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 재판기간 등 중 ‘3개월 이내’. -/
abbrev bound11p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조. 사건의 처리보고 중 ‘10일 이내’. -/
abbrev bound12 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제5항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound18 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound18n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제3항제2호. 이의신청 중 ‘24시간 이내’. -/
abbrev bound19p3i2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제19조제4항. 이의신청 중 ‘48시간 이내’. -/
abbrev bound19p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제20조제3항. 수사기록등에 관한 특칙 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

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

end KoreanLaw.InvestigationInquiry
