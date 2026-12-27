import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 별정우체국법 -/

namespace KoreanLaw.SpecialPostOffices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«별정우체국» : LegalTerm .specialPostOffices :=
  ⟨"별정우체국", "제2조제1항제1호", "“별정우체국”이란 과학기술정보통신부장관의 지정을 받아 자기의 부담으로 청사(廳舍)와 그 밖의 시설을 갖추고 국가로부터 위임받은 체신(遞信) 업무를 수행하는 우체국을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«피지정인» : LegalTerm .specialPostOffices :=
  ⟨"피지정인", "제2조제1항제2호", "“피지정인”이란 제3조에 따라 지정을 받고 시설을 갖춘 사람을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«직원» : LegalTerm .specialPostOffices :=
  ⟨"직원", "제2조제1항제3호", "“직원”이란 별정우체국장(이하 “국장”이라 한다)과 제8조에 따라 채용되어 근무하는 사람을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«퇴직» : LegalTerm .specialPostOffices :=
  ⟨"퇴직", "제2조제1항제4호", "“퇴직”이란 면직(免職), 사직(辭職), 그 밖에 사망 외의 사유로 인한 모든 해직(解職)을 말한다. 다만, 직원 신분이 소멸된 날 또는 그 다음 날에 다시 직원으로 임명되고, 이 법에 따른 퇴직급여 및 퇴직수당을 받지 아니한 경우는 제외한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«기준소득월액» : LegalTerm .specialPostOffices :=
  ⟨"기준소득월액", "제2조제1항제5호", "“기준소득월액”이란 부담금 및 급여 산정의 기준이 되는 것으로서 일정 기간 재직하고 얻은 소득에서 비과세소득을 제외한 금액의 연 지급합계액을 12개월로 평균한 금액을 말한다. 이 경우 소득과 비과세소득의 범위, 기준소득월액의 결정방법 및 적용기간 등에 관한 사항은 대통령령으로 정한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«평균기준소득월액» : LegalTerm .specialPostOffices :=
  ⟨"평균기준소득월액", "제2조제1항제6호", "“평균기준소득월액”이란 재직기간 중 매년 기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 급여의 사유가 발생한 날(퇴직으로 급여의 사유가 발생하거나 퇴직 후에 급여의 사유가 발생한 경우에는 퇴직한 날의 전날을 말한다. 이하 같다)의 현재가치로 환산한 후 합한 금액을 재직기간으로 나눈 금액을 말한다. 다만, 제25조의2제1항 및 제2항에 따른 퇴직연금ㆍ조기퇴직연금 및 제25조의3제1항에 따른 유족연금(직원이었던 사람이 퇴직연금 또는 조기퇴직연금을 받다가 사망하여 그 유족이 유족연금을 받게 되는 경우는 제외한다) 산정의 기초가 되는 평균기준소득월액은 급여의 사유가 발생한 당시의 평균기준소득월액을 공무원보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 연금 지급이 시작되는 시점의 현재가치로 환산한 금액을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«부담금» : LegalTerm .specialPostOffices :=
  ⟨"부담금", "제2조제1항제7호", "“부담금”이란 급여에 드는 비용으로 피지정인이 부담하는 금액(이하 “피지정인부담금”이라 한다)과 직원이 부담하는 금액(이하 “개인부담금”이라 한다)을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«유족» : LegalTerm .specialPostOffices :=
  ⟨"유족", "제2조제1항제8호", "“유족”이란 직원이거나 직원이었던 사람이 사망할 당시 그가 부양하고 있던 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(재직 당시 혼인 관계에 있던 사람으로 한정하며, 사실상 혼인 관계에 있던 사람을 포함한다)\n나. 자녀(퇴직일 이후에 출생하거나 입양한 자녀는 제외하되, 퇴직 당시의 태아는 재직 중에 출생한 자녀로 본다. 이하 같다)\n다. 부모(퇴직일 이후에 입양된 경우의 부모는 제외한다)\n라. 손자ㆍ손녀(퇴직일 이후에 출생하거나 입양한 손자ㆍ손녀는 제외하되, 퇴직 당시의 태아는 재직 중에 출생한 손자ㆍ손녀로 본다. 이하 같다)\n마. 조부모(퇴직일 이후에 입양된 경우의 조부모는 제외한다)"⟩

/-- 제25조의14제2항. 설치 선언. -/
def «설치».«비업무상장해연금심의위원회» : Institution .specialPostOffices :=
  ⟨"비업무상장해연금심의위원회", "제25조의14제2항", .required, "비업무상 장해연금의 급여사유 및 장해등급 등에 대한 심의를 위하여 연금관리단에 비업무상장해연금심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조의2. 별정우체국의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제16조제2항. 연금관리단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제16조의8. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
연금관리단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제6호. ‘평균기준소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual2p1i6 (years : Nat) : Prop :=
  years = 1

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의2. 피지정인의 자격요건 중 각 호의 결합(모두). -/
abbrev allItems3s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제3조의2제5호. 피지정인의 자격요건 중 ‘2명 이상’. -/
abbrev bound3s2i5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제4조. 국장의 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 국장의 자격요건 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제6호. 국장의 자격요건 중 ‘2명 이상’. -/
abbrev bound5i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조의3제1항. 명예퇴직 등 중 ‘20년 이상’. -/
abbrev bound10s3p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제10조의3제2항. 명예퇴직 등 중 ‘20년 미만’. -/
abbrev bound10s3p2 (years : Nat) : Prop :=
  years < 20

/-- 제10조의3제3항. 명예퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의4제2항. 직원의 영리업무 및 겸직 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의3제1항. 임원 중 ‘5명 이상 7명 이내’. -/
abbrev bound16s3p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제16조의4. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의5제2항. 임원의 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제2항. 사업계획의 승인 등 중 ‘3개월 이내’. -/
abbrev bound21s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조의4제2항. 유족의 순위 등 중 ‘2명 이상’. -/
abbrev bound24s4p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조의5제1항. 행방불명자에 대한 급여 중 ‘1년 이상’. -/
abbrev bound24s5p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조의5제3항. 행방불명자에 대한 급여 중 ‘3년 이내’. -/
abbrev bound24s5p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조의5제5항. 행방불명자에 대한 급여 중 ‘2명 이상’. -/
abbrev bound24s5p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조의5제6항. 행방불명자에 대한 급여 중 ‘1년 이상’. -/
abbrev bound24s5p6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조의6제2항. 급여의 수급자에 대한 특례 중 ‘2명 이상’. -/
abbrev bound24s6p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제25조의2제1항. 퇴직급여 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 퇴직급여 중 ‘10년 이상’. -/
abbrev bound25s2p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제25조의2제2항. 퇴직급여 중 ‘10년 이상’. -/
abbrev bound25s2p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제25조의2제2항제1호. 퇴직급여 중 ‘1년 이내’. -/
abbrev bound25s2p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조의2제2항제2호. 퇴직급여 중 ‘1년 초과 2년 이내’. -/
abbrev bound25s2p2i2 (years : Nat) : Prop :=
  years > 1 ∧ years ≤ 2

/-- 제25조의2제2항제3호. 퇴직급여 중 ‘2년 초과 3년 이내’. -/
abbrev bound25s2p2i3 (years : Nat) : Prop :=
  years > 2 ∧ years ≤ 3

/-- 제25조의2제2항제4호. 퇴직급여 중 ‘3년 초과 4년 이내’. -/
abbrev bound25s2p2i4 (years : Nat) : Prop :=
  years > 3 ∧ years ≤ 4

/-- 제25조의2제2항제5호. 퇴직급여 중 ‘4년 초과 5년 이내’. -/
abbrev bound25s2p2i5 (years : Nat) : Prop :=
  years > 4 ∧ years ≤ 5

/-- 제25조의2제4항. 퇴직급여 중 ‘1년 미만’. -/
abbrev bound25s2p4 (years : Nat) : Prop :=
  years < 1

/-- 제25조의2제5항. 퇴직급여 중 ‘1년 미만’. -/
abbrev bound25s2p5 (years : Nat) : Prop :=
  years < 1

/-- 제25조의2제7항. 퇴직급여 중 ‘10년 미만’. -/
abbrev bound25s2p7 (years : Nat) : Prop :=
  years < 10

/-- 제25조의3제1항. 유족급여 중 ‘3년 이내’. -/
abbrev bound25s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조의3제3항. 유족급여 중 ‘10년 미만’. -/
abbrev bound25s3p3 (years : Nat) : Prop :=
  years < 10

/-- 제25조의3제4항. 유족급여 중 ‘4년 초과 5년 이내’. -/
abbrev bound25s3p4 (years : Nat) : Prop :=
  years > 4 ∧ years ≤ 5

/-- 제25조의5제1항. 사망조위금 중 ‘2명 이상’. -/
abbrev bound25s5p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제25조의7제1항. 퇴직수당 중 ‘1년 이상’. -/
abbrev bound25s7p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조의10제1항. 분할연금 수급권자 등 중 각 호의 결합(모두). -/
abbrev allItems25s10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조의10제1항. 분할연금 수급권자 등 중 ‘5년 이상’. -/
abbrev bound25s10p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제25조의10제3항. 분할연금 수급권자 등 중 ‘3년 이내’. -/
abbrev bound25s10p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제2항. 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의2제1항. 퇴직연금 또는 조기퇴직연금의 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의2제3항제1호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 미만’(원 단위). -/
abbrev amount27s2p3i1 (won : Nat) : Prop :=
  won < 500000

/-- 제27조의2제3항제1호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 미만’(원 단위). -/
abbrev amount27s2p3i1n2 (won : Nat) : Prop :=
  won < 500000

/-- 제27조의2제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 이상’(원 단위). -/
abbrev amount27s2p3i2 (won : Nat) : Prop :=
  won ≥ 500000

/-- 제27조의2제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 미만’(원 단위). -/
abbrev amount27s2p3i2n2 (won : Nat) : Prop :=
  won < 1000000

/-- 제27조의2제3항제2호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘50만원 초과’(원 단위). -/
abbrev amount27s2p3i2n3 (won : Nat) : Prop :=
  won > 500000

/-- 제27조의2제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 이상’(원 단위). -/
abbrev amount27s2p3i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제27조의2제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 미만’(원 단위). -/
abbrev amount27s2p3i3n2 (won : Nat) : Prop :=
  won < 1500000

/-- 제27조의2제3항제3호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘100만원 초과’(원 단위). -/
abbrev amount27s2p3i3n3 (won : Nat) : Prop :=
  won > 1000000

/-- 제27조의2제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 이상’(원 단위). -/
abbrev amount27s2p3i4 (won : Nat) : Prop :=
  won ≥ 1500000

/-- 제27조의2제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 미만’(원 단위). -/
abbrev amount27s2p3i4n2 (won : Nat) : Prop :=
  won < 2000000

/-- 제27조의2제3항제4호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘150만원 초과’(원 단위). -/
abbrev amount27s2p3i4n3 (won : Nat) : Prop :=
  won > 1500000

/-- 제27조의2제3항제5호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 이상’(원 단위). -/
abbrev amount27s2p3i5 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제27조의2제3항제5호. 퇴직연금 또는 조기퇴직연금의 지급정지 중 ‘200만원 초과’(원 단위). -/
abbrev amount27s2p3i5n2 (won : Nat) : Prop :=
  won > 2000000

/-- 제27조의4제1항. 유족연금의 수급권 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2. 채무 등의 공제 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조의2제4항. 재직기간의 합산 방법 등 중 ‘6개월 이상’. -/
abbrev bound34s2p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제36조제2항. 심사의 청구 중 ‘180일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제36조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound36p2n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SpecialPostOffices
