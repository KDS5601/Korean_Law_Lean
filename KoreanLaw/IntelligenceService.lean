import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가정보원법 -/

namespace KoreanLaw.IntelligenceService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 설치 선언. -/
def «설치».«국가정보원» : Institution .intelligenceService :=
  ⟨"국가정보원", "제2조", .required, "국가정보원(이하 “국정원”이라 한다)은 대통령 소속으로 두며, 대통령의 지시와 감독을 받는다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 국정원 차장의 최소 인원과 복수 차장을 둘 수 있는 조건. -/
abbrev deputies (count : Nat) (necessary : Prop) : Prop :=
  1 ≤ count ∧ (2 ≤ count → necessary)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 직무 중 ‘3분의 2 이상’. -/
abbrev ratio4p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조제1항. 국가기관 등에 대한 협조 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 직원 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조제2항. 정치 관여 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제2항. 국회에의 보고 등 중 ‘3분의 2 이상’. -/
abbrev ratio15p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제2항. 국회에서의 증언 등 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제1항. 정치 관여죄 중 ‘7년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제21조제1항. 정치 관여죄 중 ‘7년 이하’. -/
abbrev bound21p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제22조제1항. 직권남용죄 중 ‘7년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제22조제1항. 직권남용죄 중 ‘7년 이하’. -/
abbrev bound22p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제23조제1항. 불법감청ㆍ위치추적 등의 죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제23조제1항. 불법감청ㆍ위치추적 등의 죄 중 ‘7년 이하’. -/
abbrev bound23p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제23조제2항. 불법감청ㆍ위치추적 등의 죄 중 ‘5년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제2항. 불법감청ㆍ위치추적 등의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.IntelligenceService
