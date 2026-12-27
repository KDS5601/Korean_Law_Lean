import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 집단에너지사업법 -/

namespace KoreanLaw.DistrictEnergy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«집단에너지» : LegalTerm .districtEnergy :=
  ⟨"집단에너지", "제2조제1호", "“집단에너지”란 2개 이상의 사용자를 대상으로 공급되는 열 또는 열과 전기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업» : LegalTerm .districtEnergy :=
  ⟨"사업", "제2조제2호", "“사업”이란 집단에너지를 공급하는 사업으로서 대통령령으로 정하는 기준에 맞는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .districtEnergy :=
  ⟨"사업자", "제2조제3호", "“사업자”란 제9조에 따라 사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .districtEnergy :=
  ⟨"사용자", "제2조제4호", "“사용자”란 사업자로부터 집단에너지를 공급받아 사용하는 자(집단에너지를 공급받으려는 자를 포함한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«집단에너지시설» : LegalTerm .districtEnergy :=
  ⟨"집단에너지시설", "제2조제5호", "“집단에너지시설”이란 집단에너지의 생산ㆍ수송ㆍ분배 또는 사용을 위한 시설로서 공급시설과 사용시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공급시설» : LegalTerm .districtEnergy :=
  ⟨"공급시설", "제2조제6호", "“공급시설”이란 집단에너지의 생산ㆍ수송 또는 분배를 위한 시설로서 사업자의 관리에 속하는 시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사용시설» : LegalTerm .districtEnergy :=
  ⟨"사용시설", "제2조제7호", "“사용시설”이란 집단에너지의 사용을 위한 시설로서 사용자의 관리에 속하는 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«열생산자» : LegalTerm .districtEnergy :=
  ⟨"열생산자", "제2조제8호", "“열생산자”란 열을 생산하거나 발생시키는 자를 말한다."⟩

/-- 제29조. 설치 선언. -/
def «설치».«한국지역난방공사» : Institution .districtEnergy :=
  ⟨"한국지역난방공사", "제29조", .required, "주거 및 상업지역 등에 집단에너지를 효율적으로 공급하기 위하여 한국지역난방공사(이하 “공사”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조. 공사 이외의 자가 한국지역난방공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제51조. 허가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제61조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기후에너지환경부장관이 제53조에 따라 위탁한 업무에 종사하는 한국에너지공단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 집단에너지공급기본계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 집단에너지공급기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제1항. 집단에너지공급대상지역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 집단에너지공급대상지역의 지정 중 ‘30일 이상’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제6조제4항. 열 생산시설의 신설 등의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 사업의 승계 등 중 ‘30일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항. 사업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 사업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 사업허가의 취소 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조. 업무방법 등의 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조의2제1항. 회계의 처리 등 중 ‘매년’의 주기. -/
abbrev annual20s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조의3제1항. 공급시설 건설비용의 적립 중 ‘매년’의 주기. -/
abbrev annual20s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 확인점검 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 확인점검 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 정관의 기재사항 등 중 각 호의 결합(모두). -/
abbrev allItems31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제32조의2제1항. 동일인의 주식소유 제한 중 ‘100분의 7 이내’. -/
abbrev ratio32s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 7 * base

/-- 제32조의2제3항. 동일인의 주식소유 제한 중 ‘6개월 이내’. -/
abbrev bound32s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound35p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제35조제2항. 임원 중 ‘100분의 50 미만’. -/
abbrev ratio35p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제42조제1항제2호. 손익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio42p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제46조제3항. 토지등의 수용ㆍ사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항제1호. 토지등의 수용ㆍ사용 중 ‘15일 이내’. -/
abbrev bound46p3i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조제2항. 다른 법률에 따른 인ㆍ허가등의 의제 중 ‘30일 이내’. -/
abbrev bound49p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제54조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제4항. 벌칙 중 ‘5년 이상’. -/
abbrev bound54p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조. 벌칙 중 ‘3년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조. 벌칙 중 ‘2년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제57조. 벌칙 중 ‘1년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DistrictEnergy
