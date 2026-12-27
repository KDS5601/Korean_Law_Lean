import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 엽연초생산협동조합법 -/

namespace KoreanLaw.TobaccoCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«조합» : LegalTerm .tobaccoCooperatives :=
  ⟨"조합", "제2조", "이 법에서 “조합”이란 엽연초생산협동조합을 말하고, “중앙회”란 엽연초생산협동조합중앙회를 말한다."⟩

/-- 제19조의5제1항. 설치 선언. -/
def «설치».«조합선거관리위원회» : Institution .tobaccoCooperatives :=
  ⟨"조합선거관리위원회", "제19조의5제1항", .required, "조합은 임원 선거를 공정하게 관리하기 위하여 조합선거관리위원회를 구성ㆍ운영한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제1항. 조합장ㆍ이사ㆍ전무이사와 감사의 임기 구별. -/
abbrev tenure (directorYears auditorYears : Nat) : Prop :=
  directorYears = 4 ∧ auditorYears = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조. 설립 중 ‘20명 이상’. -/
abbrev bound11 (people : Nat) : Prop :=
  people ≥ 20

/-- 제12조제1항. 정관의 기재사항 중 각 호의 결합(모두). -/
abbrev allItems12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제16조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제16조제4항. 총회 중 ‘5분의 1 이상’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제16조제4항. 총회 중 ‘5분의 1 이상’. -/
abbrev ratio16p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제16조제4항. 총회 중 ‘5분의 1 이상’. -/
abbrev ratio16p4n3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제16조제5항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio16p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제5항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio16p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조의2제2항. 총회 의결의 특례 중 ‘2명 이상’. -/
abbrev bound16s2p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조의2제2항. 총회 의결의 특례 중 ‘2명 이상’. -/
abbrev bound16s2p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조제2항. 임원 및 선임ㆍ해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의2제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제7항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제2항. 기부행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제20조제1항제4호의2. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount20p1i4s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제20조제1항제6호. 임원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount20p1i6 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제20조의2. 형의 분리 선고 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의2제2호. 형의 분리 선고 중 ‘300만원 이상’(원 단위). -/
abbrev amount20s2i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제29조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 설립 중 ‘3분의 1 이상’. -/
abbrev ratio30p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제35조제1항제3호. 임원의 정수ㆍ선임 등 중 ‘8명 이내’. -/
abbrev bound35p1i3 (people : Nat) : Prop :=
  people ≤ 8

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item2 item3 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5

/-- 제41조. 벌칙 중 ‘3년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제1항제1호. 벌칙 중 ‘5년 이하’. -/
abbrev bound42p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제1항제1호. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount42p1i1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제42조제1항제2호. 벌칙 중 ‘3년 이하’. -/
abbrev bound42p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제1항제2호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1i2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제1항. 선거범죄로 인한 당선 무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항제1호. 선거범죄로 인한 당선 무효 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount43p1i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제43조제1항제2호. 선거범죄로 인한 당선 무효 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount43p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제43조제2항. 선거범죄로 인한 당선 무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.TobaccoCooperatives
