import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생물자원관의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.BiologicalInstitutes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생물자원» : LegalTerm .biologicalInstitutes :=
  ⟨"생물자원", "제2조제1호", "“생물자원”이란 「생물다양성 보전 및 이용에 관한 법률」 제2조제3호에 따른 생물자원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생물자원관» : LegalTerm .biologicalInstitutes :=
  ⟨"생물자원관", "제2조제2호", "“생물자원관”이란 생물자원의 효율적 보전을 위하여 생물자원을 발굴ㆍ수집ㆍ보존ㆍ연구 및 전시하기 위한 시설로서 대통령령으로 정하는 전문인력과 시설을 갖추어 국가나 지방자치단체가 설립한 것 또는 국가나 지방자치단체가 법인으로 설립한 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 생물자원관기본계획 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제29조. 생물자원관법인 이외의 자가 생물자원관법인의 명칭 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제31조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
생물자원관법인의 임원 및 직원(제27조에 따라 생물자원관법인에 파견된 사람 중 공무원이 아닌 사람을 포함한다). -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 생물자원관기본계획 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 생물자원관기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제5항. 생물자원관법인의 설립 중 각 호의 결합(모두). -/
abbrev allItems7p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제8조제1항. 임원 및 직원 중 ‘15명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제2항. 임원 및 직원 중 ‘3명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제9조제4항. 임원의 직무 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제2항. 사업계획서 등의 제출 및 업무보고 중 ‘2개월 이내’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조. 벌칙 중 ‘2년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.BiologicalInstitutes
