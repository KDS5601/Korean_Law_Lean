import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 조세범 처벌절차법 -/

namespace KoreanLaw.TaxOffenseProcedure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조세범칙행위» : LegalTerm .taxOffenseProcedure :=
  ⟨"조세범칙행위", "제2조제1호", "“조세범칙행위”란 「조세범 처벌법」 제3조부터 제16조까지의 죄에 해당하는 위반행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«조세범칙사건» : LegalTerm .taxOffenseProcedure :=
  ⟨"조세범칙사건", "제2조제2호", "“조세범칙사건”이란 조세범칙행위의 혐의가 있는 사건을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조세범칙조사» : LegalTerm .taxOffenseProcedure :=
  ⟨"조세범칙조사", "제2조제3호", "“조세범칙조사”란 세무공무원이 조세범칙행위 등을 확정하기 위하여 조세범칙사건에 대하여 행하는 조사활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«세무공무원» : LegalTerm .taxOffenseProcedure :=
  ⟨"세무공무원", "제2조제4호", "“세무공무원”이란 세무에 종사하는 공무원으로서 다음 각 목의 구분에 따라 지명된 공무원을 말한다.\n가. 지방국세청 소속 공무원의 경우: 소속 지방국세청장의 제청으로 해당 지방국세청의 소재지를 관할하는 지방공소청장이 지명하는 공무원\n나. 세무서 소속 공무원의 경우: 소속 지방국세청장의 제청으로 해당 세무서의 소재지를 관할하는 지방공소청장이 지명하는 공무원"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«조세범칙조사심의위원회» : Institution .taxOffenseProcedure :=
  ⟨"조세범칙조사심의위원회", "제5조제1항", .required, "조세범칙사건에 관한 다음 각 호의 사항을 심의하기 위하여 지방국세청에 조세범칙조사심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 「조세범 처벌법」 제3조에 해당하는 조세범칙사건에 대한 조세범칙조사의 실시\n1의2. 제13조에 따른 조세범칙처분 없이 조세범칙조사를 종결하려는 경우 그 종결에 관한 사항\n2. 제14조제1항에 따른 조세범칙처분의 결정\n3. 조세범칙조사의 기간 연장 및 조사범위 확대\n4. 「조세범 처벌법」 제18조에 따른 양벌규정의 적용\n5. 그 밖에 조세범칙조사와 관련하여 위원장이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 조세범칙조사심의위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 조세범칙조사심의위원회 중 ‘20명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제1항. 조세범칙조사 대상의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제2호. 압수ㆍ수색영장 중 ‘3년 이상’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제2항. 압수ㆍ수색영장 중 ‘48시간 이내’. -/
abbrev bound9p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제17조제1항. 고발 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 고발 중 ‘15일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 15

end KoreanLaw.TaxOffenseProcedure
