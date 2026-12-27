import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사립학교교직원 연금법 -/

namespace KoreanLaw.PrivateSchoolPension

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«교직원» : LegalTerm .privateSchoolPension :=
  ⟨"교직원", "제2조제1항제1호", "“교직원”이란 「사립학교법」 제54조에 따라 그 임명에 관한 사항이 관할청에 보고된 교원과, 「사립학교법」 제70조의2에 따라 임명된 사무직원을 말한다. 다만, 임시로 임명된 사람, 조건부로 임명된 사람 및 보수를 받지 아니하는 사람은 제외한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .privateSchoolPension :=
  ⟨"유족", "제2조제1항제2호", "“유족”이란 교직원이거나 교직원이었던 사람이 사망할 당시 그가 부양하고 있던 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(재직 당시에 혼인관계에 있던 사람으로 한정하며, 사실상 혼인관계에 있던 사람을 포함한다)\n나. 자녀(퇴직일 이후에 출생하거나 입양한 자녀는 제외하되 퇴직 당시의 태아는 재직 중 출생한 자녀로 본다. 이하 같다)\n다. 부모(퇴직일 이후에 입양된 경우의 부모는 제외한다)\n라. 손자녀(孫子女)(퇴직일 이후에 출생하거나 입양한 손자녀는 제외하되 퇴직 당시의 태아는 재직 중 출생한 손자녀로 본다. 이하 같다)\n마. 조부모(퇴직일 이후에 입양된 경우의 조부모는 제외한다)"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«퇴직» : LegalTerm .privateSchoolPension :=
  ⟨"퇴직", "제2조제1항제3호", "“퇴직”이란 면직(免職), 사직(辭職), 그 밖의 사망 외의 모든 해직(解職)을 말한다. 다만, 교직원의 신분이 소멸된 날 또는 그 다음 날에 다시 교직원으로 임명되고 이 법에 따른 퇴직급여 및 퇴직수당을 받지 아니한 경우는 예외로 한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«기준소득월액» : LegalTerm .privateSchoolPension :=
  ⟨"기준소득월액", "제2조제1항제4호", "“기준소득월액”이란 부담금 및 급여 산정의 기준이 되는 것으로서 일정기간 재직하고 얻은 소득에서 비과세소득을 제외한 금액의 연지급합계액을 12개월로 평균한 금액을 말한다. 이 경우 소득 및 비과세소득의 범위, 기준소득월액의 결정방법 및 적용기간 등에 관한 사항은 대통령령으로 정한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«평균기준소득월액» : LegalTerm .privateSchoolPension :=
  ⟨"평균기준소득월액", "제2조제1항제5호", "“평균기준소득월액”이란 재직기간(제31조제3항 및 제4항에 따라 재직기간에서 제외되는 기간이 있는 경우에는 해당 기간을 재직기간에 포함한다. 이하 이 조에서 같다) 중 매년 기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 급여의 사유가 발생한 날(퇴직으로 급여의 사유가 발생하거나 퇴직 후에 급여의 사유가 발생한 경우에는 퇴직한 날의 전날을 말한다. 이하 같다)의 현재가치로 환산한 후 합한 금액을 재직기간으로 나눈 금액을 말한다. 다만, 제42조제1항에 따라 준용되는 「공무원연금법」 제43조제1항 및 제2항에 따른 퇴직연금ㆍ조기퇴직연금 및 같은 법 제54조제1항에 따른 퇴직유족연금(교직원이었던 사람이 퇴직연금이나 조기퇴직연금을 받다가 사망하여 그 유족이 퇴직유족연금을 받게 되는 경우는 제외한다) 산정의 기초가 되는 평균기준소득월액은 급여의 사유가 발생한 당시의 평균기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 연금 지급이 시작되는 시점의 현재가치로 환산한 금액을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«학교경영기관» : LegalTerm .privateSchoolPension :=
  ⟨"학교경영기관", "제2조제1항제6호", "“학교경영기관”이란 제3조에 규정된 사립학교를 설치ㆍ경영하는 학교법인 또는 사립학교 경영자를 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«부담금» : LegalTerm .privateSchoolPension :=
  ⟨"부담금", "제2조제1항제7호", "“부담금”이란 국가부담금ㆍ개인부담금ㆍ법인부담금 및 재해보상부담금을 합한 금액을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«개인부담금» : LegalTerm .privateSchoolPension :=
  ⟨"개인부담금", "제2조제1항제8호", "“개인부담금”이란 급여에 드는 비용으로 교직원이 부담하는 금액을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«국가부담금» : LegalTerm .privateSchoolPension :=
  ⟨"국가부담금", "제2조제1항제9호", "“국가부담금”이란 급여에 드는 비용으로 국가가 부담하는 금액을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«법인부담금» : LegalTerm .privateSchoolPension :=
  ⟨"법인부담금", "제2조제1항제10호", "“법인부담금”이란 급여에 드는 비용으로 학교경영기관이 부담하는 금액을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«재해보상부담금» : LegalTerm .privateSchoolPension :=
  ⟨"재해보상부담금", "제2조제1항제11호", "“재해보상부담금”이란 제42조제1항에 따라 준용되는 「공무원 재해보상법」 제8조에 따른 급여 중 제48조의2제3항에 따라 재해보상급여 준비금에서 지급되는 급여에 드는 비용에 충당하기 위하여 학교기관이 이 법에 따라 따로 부담하는 금액을 말한다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«사립학교교직원연금공단» : Institution .privateSchoolPension :=
  ⟨"사립학교교직원연금공단", "제4조", .required, "다음 각 호의 업무를 관장하기 위하여 사립학교교직원연금공단(이하 “공단”이라 한다)을 설립한다.\n1. 부담금 징수\n2. 각종 급여의 결정과 지급\n3. 자산의 운용\n4. 교직원 복지사업의 수행\n5. 그 밖에 연금에 관한 업무"⟩

/-- 제53조의4제1항. 설치 선언. -/
def «설치».«사립학교교직원 연금운영위원회» : Institution .privateSchoolPension :=
  ⟨"사립학교교직원 연금운영위원회", "제53조의4제1항", .required, "사립학교교직원 연금에 관한 다음 사항을 심의하기 위하여 공단에 사립학교교직원 연금운영위원회(이하 “운영위원회”라 한다)를 둔다.\n1. 사립학교교직원 연금제도에 관한 사항\n2. 사립학교교직원 연금 재정계산에 관한 사항\n3. 기금운용 계획 및 결산에 관한 사항\n4. 기금에 의한 사립학교교직원 후생복지사업에 관한 사항\n5. 그 밖에 공단 이사장이 사립학교교직원 연금운영에 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제15조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제5호. ‘평균기준소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual2p1i5 (years : Nat) : Prop :=
  years = 1

/-- 제2조제2항. 정의 중 ‘19세 미만’. -/
abbrev bound2p2 (age : Nat) : Prop :=
  age < 19

/-- 제2조제2항. 정의 중 ‘19세 이상’. -/
abbrev bound2p2n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제2조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제2항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제10조제1항. 임원 중 ‘2명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제10조제1항. 임원 중 ‘6명 이내’. -/
abbrev bound10p1n2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제14조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제25조. 결산 중 ‘2개월 이내’. -/
abbrev bound25 (months : Nat) : Prop :=
  months ≤ 2

/-- 제29조. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제4항. 재직기간의 합산 중 ‘6개월 이상’. -/
abbrev bound32p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제37조. 동순위자의 경합 중 ‘2명 이상’. -/
abbrev bound37 (people : Nat) : Prop :=
  people ≥ 2

/-- 제39조. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조의2제2항. 미납금의 공제지급 중 ‘2분의 1 이상’. -/
abbrev ratio39s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제43조. 비용 부담의 원칙 중 ‘5년마다’. -/
abbrev cycle43 (years : Nat) : Prop :=
  years = 5

/-- 제45조제1항. 개인부담금의 납부 중 ‘3일 이내’. -/
abbrev bound45p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제45조제2항. 개인부담금의 납부 중 ‘2일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제47조제5항. 법인부담금 중 ‘매년’의 주기. -/
abbrev annual47p5 (years : Nat) : Prop :=
  years = 1

/-- 제52조제4항. 강제 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound53p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제53조의4제2항. 사립학교교직원 연금운영위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound53s4p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제62조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제62조제2항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.PrivateSchoolPension
