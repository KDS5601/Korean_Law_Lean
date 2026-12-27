import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외자원개발 사업법 -/

namespace KoreanLaw.OverseasResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대한민국 국민» : LegalTerm .overseasResources :=
  ⟨"대한민국 국민", "제2조제1호", "“대한민국 국민”이란 대한민국의 국적을 가진 사람과 대한민국 법률에 따라 설립된 법인을 말한다. 다만, 자본금의 과반액 또는 의결권의 과반수가 제2호에 따른 외국인에 속하는 법인 중 외국인이 사실상 지배하는 법인으로서 대통령령으로 정하는 법인은 외국인으로 본다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .overseasResources :=
  ⟨"외국인", "제2조제2호", "“외국인”이란 외국의 국적을 가진 사람과 외국의 법률에 따라 설립된 법인 및 외국정부를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해외자원» : LegalTerm .overseasResources :=
  ⟨"해외자원", "제2조제3호", "“해외자원”이란 대통령령으로 정하는 국외(國外)의 광물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해외자원개발» : LegalTerm .overseasResources :=
  ⟨"해외자원개발", "제2조제4호", "“해외자원개발”이란 해외자원을 제3조의 방법에 따라 개발(개발을 위한 조사 및 개발에 딸린 사업을 포함한다. 이하 같다)하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해외자원개발사업자» : LegalTerm .overseasResources :=
  ⟨"해외자원개발사업자", "제2조제5호", "“해외자원개발사업자”란 제5조에 따라 해외자원개발 사업계획을 신고한 자를 말한다."⟩

/-- 제11조제4항. 설치 선언. -/
def «설치».«융자심의회» : Institution .overseasResources :=
  ⟨"융자심의회", "제11조제4항", .required, "해외자원개발사업에 대한 자금융자에 관한 사항 및 융자금 원리금의 감면에 관한 사항을 심의하기 위하여 산업통상부장관 소속으로 융자심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제4항. 해외자원개발투자회사나 해외자원개발투자전문회사 이외의 자가 해외자원개발투자회사나 해외자원개발투자전문회사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제26조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제24조의2 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 해외자원개발의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제2항. 해외자원개발 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 공동신고 중 ‘2인 이상’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조제1항. 보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의4제1항. 존립기간 중 ‘20년 이내’. -/
abbrev bound13s4p1 (years : Nat) : Prop :=
  years ≤ 20

/-- 제13조의4제1항. 존립기간 중 ‘20년 이내’. -/
abbrev bound13s4p1n2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제13조의7제1항. 집합투자업자에 대한 특례 등 중 ‘30억원 이상’(원 단위). -/
abbrev amount13s7p1 (won : Nat) : Prop :=
  won ≥ 3000000000

/-- 제14조의2제1항제5호. 재산운용의 방법 중 ‘100분의 10 이내’. -/
abbrev ratio14s2p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제14조의2제1항제6호. 재산운용의 방법 중 ‘100분의 50 이상’. -/
abbrev ratio14s2p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제14조의3제1항. 자금차입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의3제3항. 자금차입 등 중 ‘100분의 30 이내’. -/
abbrev ratio14s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제15조제2항. 재산운용의 방법 중 ‘6개월 이상’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제15조제3항제3호. 재산운용의 방법 중 ‘100분의 5 이내’. -/
abbrev ratio15p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제15조제3항제4호. 재산운용의 방법 중 ‘100분의 5 이내’. -/
abbrev ratio15p3i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제15조의2제1항. 자금차입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 사업의 경합 중 ‘2인 이상’. -/
abbrev bound16 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조의2제1항. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual23s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘5년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound24s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제24조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound24s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.OverseasResources
