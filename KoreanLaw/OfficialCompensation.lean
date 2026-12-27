import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원 재해보상법 -/

namespace KoreanLaw.OfficialCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«공무원» : LegalTerm .officialCompensation :=
  ⟨"공무원", "제3조제1항제1호", "“공무원”이란 공무에 종사하는 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「국가공무원법」, 「지방공무원법」, 그 밖의 법률에 따른 공무원. 다만, 군인과 선거에 의하여 취임하는 공무원은 제외한다.\n나. 그 밖에 국가기관이나 지방자치단체에 근무하는 직원 중 대통령령으로 정하는 사람"⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«공무수행사망자» : LegalTerm .officialCompensation :=
  ⟨"공무수행사망자", "제3조제1항제2호", "“공무수행사망자”란 제1호 외의 사람으로서 사망 당시(부상 또는 질병으로 사망한 경우에는 그 부상 또는 질병 발생 당시를 말한다) 다음 각 목의 요건 모두에 해당하는 것으로 제6조에 따른 공무원재해보상심의회 심의를 거쳐 인사혁신처장이 인정하는 사람을 말한다. 다만, 군인과 선거에 의하여 취임하는 공무원은 제외한다.\n가. 국가 또는 지방자치단체의 사무를 수행할 것\n나. 국가 또는 지방자치단체가 업무상 관리ㆍ감독 권한을 직접 또는 간접적으로 가지고 있을 것\n다. 국가 또는 지방자치단체가 법령 또는 계약 등에 따라 보수 또는 수당 등을 직접 지급하거나 대통령령으로 정하는 바에 따라 간접적으로 지급하고 있을 것\n라. 「산업재해보상보험법」 또는 그 밖의 법령(이하 “「산업재해보상보험법」등”이라 한다)에 따른 재해보상 적용자일 것"⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«순직공무원» : LegalTerm .officialCompensation :=
  ⟨"순직공무원", "제3조제1항제3호", "“순직공무원”이란 다음 각 목의 어느 하나에 해당하는 공무원을 말한다.\n가. 재직 중 공무로 사망한 공무원\n나. 재직 중 공무상 부상 또는 질병으로 사망한 공무원\n다. 퇴직 후 나목에 따른 부상 또는 질병으로 사망한 공무원"⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«위험직무순직공무원» : LegalTerm .officialCompensation :=
  ⟨"위험직무순직공무원", "제3조제1항제4호", "“위험직무순직공무원”이란 생명과 신체에 대한 고도의 위험을 무릅쓰고 직무를 수행하다가 제5조 각 호의 어느 하나에 따른 재해(災害)를 입고 그 재해가 직접적인 원인이 되어 사망한 공무원을 말한다."⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«유족» : LegalTerm .officialCompensation :=
  ⟨"유족", "제3조제1항제5호", "“유족”이란 공무원이거나 공무원이었던 사람이 사망할 당시 그가 부양하고 있던 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(재직 당시 혼인관계에 있던 사람으로 한정하며, 사실상 혼인관계에 있던 사람을 포함한다. 이하 같다)\n나. 자녀(퇴직일 이후에 출생하거나 입양한 자녀는 제외하되, 퇴직 당시의 태아는 재직 중 출생한 자녀로 본다. 이하 같다)\n다. 부모(퇴직일 이후에 입양된 경우의 부모는 제외한다. 이하 같다)\n라. 손자녀(孫子女, 퇴직일 이후에 출생하거나 입양한 손자녀는 제외하되, 퇴직 당시의 태아는 재직 중 출생한 손자녀로 본다. 이하 같다)\n마. 조부모(퇴직일 이후에 입양된 경우의 조부모는 제외한다. 이하 같다)"⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«치유» : LegalTerm .officialCompensation :=
  ⟨"치유", "제3조제1항제6호", "“치유”란 다음 각 목의 어느 하나에 해당하는 경우를 말한다.\n가. 부상 또는 질병이 완치된 상태에 이르게 된 경우\n나. 치료의 효과를 더 이상 기대할 수 없고 그 증상이 고정된 상태에 이르게 된 경우"⟩

/-- 제3조제1항제7호. 정의 선언. -/
def «정의».«장해» : LegalTerm .officialCompensation :=
  ⟨"장해", "제3조제1항제7호", "“장해”란 부상 또는 질병이 치유되었으나 정신적 또는 신체적 장애로 인하여 근로능력이 상실되거나 감소된 상태를 말한다."⟩

/-- 제3조제1항제8호. 정의 선언. -/
def «정의».«퇴직» : LegalTerm .officialCompensation :=
  ⟨"퇴직", "제3조제1항제8호", "“퇴직”이란 면직(免職), 사직(辭職), 그 밖에 사망 외의 사유로 인한 모든 해직(解職)을 말한다. 다만, 공무원의 신분이 소멸된 날 또는 그 다음 날에 다시 공무원의 신분을 취득하고 「공무원연금법」에 따른 퇴직급여 및 퇴직수당을 받지 아니한 경우는 제외한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«공무원재해보상심의회» : Institution .officialCompensation :=
  ⟨"공무원재해보상심의회", "제6조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 인사혁신처에 공무원재해보상심의회(이하 “심의회”라 한다)를 둔다.\n1. 공무원 재해보상제도에 관한 사항\n2. 공무수행사망자의 인정에 관한 사항\n3. 다음 각 목의 급여 결정에 관한 사항\n가. 제22조에 따른 요양급여\n나. 제28조에 따른 장해연금 또는 장해일시금\n다. 제36조에 따른 순직유족연금 및 제37조에 따른 순직유족보상금\n라. 제38조에 따른 위험직무순직유족연금 및 제39조에 따른 위험직무순직유족보상금\n4. 제21조제1항 단서에 따른 제3자에 대한 손해배상청구에 관한 사항\n5. 제23조에 따른 재요양에 관한 사항\n6. 다른 법령에서 심의회의 심의를 거치도록 한 사항\n7. 그 밖에 공무원 재해보상제도의 운영과 관련하여 대통령령으로 정하는 사항"⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«공무원재해보상연금위원회» : Institution .officialCompensation :=
  ⟨"공무원재해보상연금위원회", "제52조제1항", .required, "다음 각 호의 사항을 심사하기 위하여 국무총리 소속으로 공무원재해보상연금위원회(이하 “위원회”라 한다)를 둔다.\n1. 제51조에 따른 심사 청구에 관한 사항\n2. 다른 법률에서 위원회의 심사 사항으로 정한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 심의회의 구성 등. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 100

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 공무상 재해의 인정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 위험직무순직공무원의 요건에 해당하는 재해 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제7조제1항. 심의회의 구성 등 중 ‘100명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제7조제5항. 심의회의 구성 등 중 ‘11명 이상 15명 이하’. -/
abbrev bound7p5 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제11조제2항. 유족의 우선순위 등 중 ‘2명 이상’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제2항. 급여의 수급자에 대한 특례 중 ‘2명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제1항. 연금액의 조정 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 급여의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 급여의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 다른 법령에 따른 급여와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 요양급여 중 ‘1년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 재활운동비 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항제2호. 재활운동비 중 ‘3개월 이내’. -/
abbrev bound26p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조. 장해연금 또는 장해일시금 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 행방불명자에 대한 장해급여 등 중 ‘1년 이상’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제33조제3항. 행방불명자에 대한 장해급여 등 중 ‘3년 이내’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제5항. 행방불명자에 대한 장해급여 등 중 ‘2명 이상’. -/
abbrev bound33p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제40조제1항. 장해유족연금 등의 수급권 상실 및 이전 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조. 행방불명자에게 지급할 장해유족연금 등 중 ‘1년 이상’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조제1항. 사망조위금 중 ‘2명 이상’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제44조제3항. 고의 또는 중과실 등에 의한 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제53조제1항. 위원회의 구성 등 중 ‘50명 이내’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≤ 50

/-- 제53조제3항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제5항. 위원회의 구성 등 중 ‘11명 이상 15명 이하’. -/
abbrev bound53p5 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제57조의2제5항. 역학조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation57s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제3항. 보훈 등 예우 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound62s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OfficialCompensation
