import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 구직자 취업촉진 및 생활안정지원에 관한 법률 -/

namespace KoreanLaw.JobSeekers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«취업지원» : LegalTerm .jobSeekers :=
  ⟨"취업지원", "제2조제1호", "“취업지원”이란 수급자의 취업활동에 도움이 될 수 있는 제12조부터 제15조까지의 규정에 따른 지원(이하 “취업지원서비스”라 한다) 및 제18조에 따른 구직촉진수당(이하 “구직촉진수당”이라 한다)을 지급하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수급자격자» : LegalTerm .jobSeekers :=
  ⟨"수급자격자", "제2조제2호", "“수급자격자”란 제6조 또는 제7조에 따른 취업지원서비스 또는 구직촉진수당의 수급 요건을 갖추어 제10조에 따라 수급자격이 인정된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .jobSeekers :=
  ⟨"수급자", "제2조제3호", "“수급자”란 수급자격자로서 취업지원서비스 또는 구직촉진수당을 받는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 구직자 취업지원 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 구직자 취업지원 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제1항. 취업지원서비스의 수급 요건 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조제1항제2호. 취업지원서비스의 수급 요건 중 ‘15세 이상 64세 이하’. -/
abbrev bound6p1i2 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 64

/-- 제6조제1항제3호. 취업지원서비스의 수급 요건 중 ‘15세 이상 34세 이하’. -/
abbrev bound6p1i3 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제6조제1항제3호. 취업지원서비스의 수급 요건 중 ‘100분의 100 이하’. -/
abbrev ratio6p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 100 * base

/-- 제6조제1항제3호. 취업지원서비스의 수급 요건 중 ‘100분의 120 이하’. -/
abbrev ratio6p1i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 120 * base

/-- 제7조제1항. 구직촉진수당의 수급 요건 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제1항제2호. 구직촉진수당의 수급 요건 중 ‘100분의 60 이내’. -/
abbrev ratio7p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 60 * base

/-- 제7조제1항제3호. 구직촉진수당의 수급 요건 중 ‘6억원 이내’(원 단위). -/
abbrev amount7p1i3 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제7조제1항제4호. 구직촉진수당의 수급 요건 중 ‘2년 이내’. -/
abbrev bound7p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제2항. 구직촉진수당의 수급 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제3항. 구직촉진수당의 수급 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제2항. 신청에 따른 확인ㆍ조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 수급자격자의 결정ㆍ통지 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제11조제1항. 취업지원의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 취업지원의 유예 중 ‘2년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제4항. 취업지원의 유예 중 ‘30일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 취업활동계획 중 ‘1개월 이내’. -/
abbrev bound12p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제3항. 취업지원 프로그램의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 취업지원서비스기간 및 사후관리 중 ‘6개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제5항. 지급기간 및 지급절차 중 ‘7일 이내’. -/
abbrev bound20p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제27조제2항. 부정행위에 따른 구직촉진수당등의 지급 제한 중 ‘5년 이내’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제3항. 취업지원 종료 등 중 ‘3년 이내’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항. 심사 및 재심사 중 ‘30일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제1항. 관계 기관의 협조 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제6항. 권한 등의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제38조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.JobSeekers
