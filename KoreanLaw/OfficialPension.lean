import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원연금법 -/

namespace KoreanLaw.OfficialPension

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«공무원» : LegalTerm .officialPension :=
  ⟨"공무원", "제3조제1항제1호", "“공무원”이란 공무에 종사하는 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「국가공무원법」, 「지방공무원법」, 그 밖의 법률에 따른 공무원. 다만, 군인과 선거에 의하여 취임하는 공무원은 제외한다.\n나. 그 밖에 국가기관이나 지방자치단체에 근무하는 직원 중 대통령령으로 정하는 사람"⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .officialPension :=
  ⟨"유족", "제3조제1항제2호", "“유족”이란 공무원이거나 공무원이었던 사람이 사망할 당시 그가 부양하고 있던 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(재직 당시 혼인관계에 있던 사람으로 한정하며, 사실상 혼인관계에 있던 사람을 포함한다. 이하 같다)\n나. 자녀(퇴직일 이후에 출생하거나 입양한 자녀는 제외하되, 퇴직 당시의 태아는 재직 중 출생한 자녀로 본다. 이하 같다)\n다. 부모(퇴직일 이후에 입양된 경우의 부모는 제외한다. 이하 같다)\n라. 손자녀(孫子女, 퇴직일 이후에 출생하거나 입양한 손자녀는 제외하되, 퇴직 당시의 태아는 재직 중 출생한 손자녀로 본다. 이하 같다)\n마. 조부모(퇴직일 이후에 입양된 경우의 조부모는 제외한다. 이하 같다)"⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«퇴직» : LegalTerm .officialPension :=
  ⟨"퇴직", "제3조제1항제3호", "“퇴직”이란 면직(免職), 사직(辭職), 그 밖에 사망 외의 사유로 인한 모든 해직(解職)을 말한다. 다만, 공무원의 신분이 소멸된 날 또는 그 다음 날에 다시 신분을 취득하고 이 법에 따른 퇴직급여 및 퇴직수당을 받지 아니한 경우는 예외로 한다."⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«기준소득월액» : LegalTerm .officialPension :=
  ⟨"기준소득월액", "제3조제1항제4호", "“기준소득월액”이란 기여금 및 급여 산정의 기준이 되는 것으로서 일정 기간 재직하고 얻은 소득에서 비과세소득을 제외한 금액의 연지급합계액을 12개월로 평균한 금액을 말한다. 이 경우 소득 및 비과세소득의 범위, 기준소득월액의 결정방법 및 적용기간 등에 관한 사항은 대통령령으로 정한다."⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«평균기준소득월액» : LegalTerm .officialPension :=
  ⟨"평균기준소득월액", "제3조제1항제5호", "“평균기준소득월액”이란 재직기간 중 매년 기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 급여의 사유가 발생한 날(퇴직으로 급여의 사유가 발생하거나 퇴직 후에 급여의 사유가 발생한 경우에는 퇴직한 날의 전날을 말한다. 이하 같다)의 현재가치로 환산한 후 합한 금액을 재직기간으로 나눈 금액을 말한다. 다만, 제43조제1항ㆍ제2항에 따른 퇴직연금ㆍ조기퇴직연금 및 제54조제1항에 따른 퇴직유족연금(공무원이었던 사람이 퇴직연금 또는 조기퇴직연금을 받다가 사망하여 그 유족이 퇴직유족연금을 받게 되는 경우는 제외한다) 산정의 기초가 되는 평균기준소득월액은 급여의 사유가 발생한 당시의 평균기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 연금 지급이 시작되는 시점의 현재가치로 환산한 금액으로 한다."⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«기관장» : LegalTerm .officialPension :=
  ⟨"기관장", "제3조제1항제6호", "“기관장”이란 보수에 관한 예산을 집행하는 기관의 장으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제3조제1항제7호. 정의 선언. -/
def «정의».«기여금징수의무자» : LegalTerm .officialPension :=
  ⟨"기여금징수의무자", "제3조제1항제7호", "“기여금징수의무자”란 예산지출 업무에 종사하는 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제3조제1항제8호. 정의 선언. -/
def «정의».«기여금» : LegalTerm .officialPension :=
  ⟨"기여금", "제3조제1항제8호", "“기여금”이란 급여에 드는 비용으로 공무원이 부담하는 금액을 말한다."⟩

/-- 제3조제1항제9호. 정의 선언. -/
def «정의».«부담금» : LegalTerm .officialPension :=
  ⟨"부담금", "제3조제1항제9호", "“부담금”이란 급여에 드는 비용으로 국가나 지방자치단체가 부담하는 금액을 말한다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«공무원연금공단» : Institution .officialPension :=
  ⟨"공무원연금공단", "제4조", .required, "인사혁신처장의 권한 및 업무를 위탁받아 이 법의 목적을 달성하기 위한 사업을 효율적으로 추진하기 위하여 공무원연금공단(이하 “공단”이라 한다)을 설립한다."⟩

/-- 제79조제1항. 설치 선언. -/
def «설치».«공무원연금운영위원회» : Institution .officialPension :=
  ⟨"공무원연금운영위원회", "제79조제1항", .required, "공무원연금에 관한 다음 사항을 심의하기 위하여 인사혁신처에 공무원연금운영위원회(이하 “운영위원회”라 한다)를 둔다.\n1. 공무원 연금 제도에 관한 사항\n2. 공무원 연금 재정 계산에 관한 사항\n3. 기금운용계획 및 결산에 관한 사항\n4. 기금에 의한 공무원 후생복지사업에 관한 사항\n5. 기금의 출연과 출자에 관한 사항\n6. 그 밖에 인사혁신처장이 공무원연금 운영에 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제16조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제5호. ‘평균기준소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual3p1i5 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제11조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 임원의 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조제2항. 공단에 대한 감독 중 ‘2개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제26조제4항. 재직기간의 합산방법 중 ‘6개월 이상’. -/
abbrev bound26p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제32조. 같은 순위자의 경합 중 ‘2명 이상’. -/
abbrev bound32 (people : Nat) : Prop :=
  people ≥ 2

/-- 제33조제2항. 급여의 수급자에 대한 특례 중 ‘2명 이상’. -/
abbrev bound33p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제35조제1항. 연금액의 조정 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제37조제1항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제3항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 미납금의 공제지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제5항. 다른 법령 등에 따른 급여와의 조정 중 ‘10년 이상’. -/
abbrev bound41p5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제41조제6항. 다른 법령 등에 따른 급여와의 조정 중 ‘10년 미만’. -/
abbrev bound41p6 (years : Nat) : Prop :=
  years < 10

/-- 제43조제1항. 퇴직연금 또는 퇴직연금일시금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 퇴직연금 또는 퇴직연금일시금 등 중 ‘10년 이상’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제43조제1항제2호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘60세 미만’. -/
abbrev bound43p1i2 (age : Nat) : Prop :=
  age < 60

/-- 제43조제2항. 퇴직연금 또는 퇴직연금일시금 등 중 ‘10년 이상’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제43조제2항제1호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘1년 이내’. -/
abbrev bound43p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제2항제2호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘1년 초과 2년 이내’. -/
abbrev bound43p2i2 (years : Nat) : Prop :=
  years > 1 ∧ years ≤ 2

/-- 제43조제2항제3호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘2년 초과 3년 이내’. -/
abbrev bound43p2i3 (years : Nat) : Prop :=
  years > 2 ∧ years ≤ 3

/-- 제43조제2항제4호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘3년 초과 4년 이내’. -/
abbrev bound43p2i4 (years : Nat) : Prop :=
  years > 3 ∧ years ≤ 4

/-- 제43조제2항제5호. 퇴직연금 또는 퇴직연금일시금 등 중 ‘4년 초과 5년 이내’. -/
abbrev bound43p2i5 (years : Nat) : Prop :=
  years > 4 ∧ years ≤ 5

/-- 제43조제4항. 퇴직연금 또는 퇴직연금일시금 등 중 ‘1년 미만’. -/
abbrev bound43p4 (years : Nat) : Prop :=
  years < 1

/-- 제43조제5항. 퇴직연금 또는 퇴직연금일시금 등 중 ‘1년 미만’. -/
abbrev bound43p5 (years : Nat) : Prop :=
  years < 1

/-- 제43조제6항. 퇴직연금 또는 퇴직연금일시금 등 중 ‘1년 미만’. -/
abbrev bound43p6 (years : Nat) : Prop :=
  years < 1

/-- 제45조제1항. 분할연금 수급권자 등 중 각 호의 결합(모두). -/
abbrev allItems45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제45조제1항. 분할연금 수급권자 등 중 ‘5년 이상’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조제3항. 분할연금 수급권자 등 중 ‘3년 이내’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제3항. 분할연금 청구의 특례 등 중 ‘3년 이내’. -/
abbrev bound48p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항. 퇴직연금일시금 등의 분할 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 퇴직연금일시금 등의 분할 중 ‘5년 이상’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제49조제2항. 퇴직연금일시금 등의 분할 중 ‘3년 이내’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제1항. 퇴직연금 또는 조기퇴직연금의 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제3항제1호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 미만’(원 단위). -/
abbrev amount50p3i1 (won : Nat) : Prop :=
  won < 500000

/-- 제50조제3항제1호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 미만’(원 단위). -/
abbrev amount50p3i1n2 (won : Nat) : Prop :=
  won < 500000

/-- 제50조제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 이상’(원 단위). -/
abbrev amount50p3i2 (won : Nat) : Prop :=
  won ≥ 500000

/-- 제50조제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 미만’(원 단위). -/
abbrev amount50p3i2n2 (won : Nat) : Prop :=
  won < 1000000

/-- 제50조제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 초과’(원 단위). -/
abbrev amount50p3i2n3 (won : Nat) : Prop :=
  won > 500000

/-- 제50조제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 이상’(원 단위). -/
abbrev amount50p3i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제50조제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 미만’(원 단위). -/
abbrev amount50p3i3n2 (won : Nat) : Prop :=
  won < 1500000

/-- 제50조제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 초과’(원 단위). -/
abbrev amount50p3i3n3 (won : Nat) : Prop :=
  won > 1000000

/-- 제50조제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 이상’(원 단위). -/
abbrev amount50p3i4 (won : Nat) : Prop :=
  won ≥ 1500000

/-- 제50조제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 미만’(원 단위). -/
abbrev amount50p3i4n2 (won : Nat) : Prop :=
  won < 2000000

/-- 제50조제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 초과’(원 단위). -/
abbrev amount50p3i4n3 (won : Nat) : Prop :=
  won > 1500000

/-- 제50조제3항제5호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 이상’(원 단위). -/
abbrev amount50p3i5 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제50조제3항제5호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 초과’(원 단위). -/
abbrev amount50p3i5n2 (won : Nat) : Prop :=
  won > 2000000

/-- 제51조제1항. 퇴직일시금 중 ‘10년 미만’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years < 10

/-- 제52조제1항. 행방불명자에 대한 퇴직급여 중 ‘1년 이상’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제52조제3항. 행방불명자에 대한 퇴직급여 중 ‘3년 이내’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제5항. 행방불명자에 대한 퇴직급여 중 ‘2명 이상’. -/
abbrev bound52p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제2항. 퇴직유족연금 및 퇴직유족연금부가금 등 중 ‘10년 이상’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제54조제3항. 퇴직유족연금 및 퇴직유족연금부가금 등 중 ‘3년 이내’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제4항. 퇴직유족연금 및 퇴직유족연금부가금 등 중 ‘10년 이상’. -/
abbrev bound54p4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제55조제1항. 퇴직유족연금 및 퇴직유족연금부가금 등의 금액 중 ‘4년 초과 5년 이내’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years > 4 ∧ years ≤ 5

/-- 제56조. 행방불명자에게 지급할 퇴직유족연금 중 ‘1년 이상’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≥ 1

/-- 제57조제1항. 퇴직유족연금의 수급권 상실 및 이전 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조제1항. 퇴직유족일시금 중 ‘10년 미만’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years < 10

/-- 제62조제1항. 퇴직수당 중 ‘1년 이상’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제63조제3항. 고의 또는 중과실 등에 의한 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제1항. 형벌 등에 따른 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 비용부담의 원칙 중 ‘5년마다’. -/
abbrev cycle66p1 (years : Nat) : Prop :=
  years = 5

/-- 제68조. 기여금의 징수 중 ‘3일 이내’. -/
abbrev bound68 (days : Nat) : Prop :=
  days ≤ 3

/-- 제77조제2항. 기금의 관리ㆍ운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제79조제2항. 공무원연금운영위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound79p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제87조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound87p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제95조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount95p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제95조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount95p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OfficialPension
