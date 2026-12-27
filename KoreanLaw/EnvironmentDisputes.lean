import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경분쟁 조정 및 환경피해 구제 등에 관한 법률 -/

namespace KoreanLaw.EnvironmentDisputes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환경피해» : LegalTerm .environmentDisputes :=
  ⟨"환경피해", "제2조제1호", "\"환경피해\"란 사업활동, 그 밖에 사람의 활동에 의하여 발생하였거나 발생이 예상되는 대기오염, 수질오염, 토양오염, 해양오염, 소음ㆍ진동, 악취, 자연생태계 파괴, 일조 방해, 통풍 방해, 조망 저해, 인공조명에 의한 빛공해, 지하수 수위 또는 이동경로의 변화, 하천수위의 변화, 화학물질 유출ㆍ노출, 살생물제품 노출, 그 밖에 대통령령으로 정하는 원인으로 인한 건강상ㆍ재산상ㆍ정신상의 피해를 말한다. 다만, 방사능오염으로 인한 피해는 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건강피해조사» : LegalTerm .environmentDisputes :=
  ⟨"건강피해조사", "제2조제2호", "\"건강피해조사\"란 제26조 또는 제27조에 따른 건강피해 등에 관한 조사, 「석면피해구제법」 제44조제2항에 따른 석면으로 인한 건강피해에 관한 조사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«환경분쟁» : LegalTerm .environmentDisputes :=
  ⟨"환경분쟁", "제2조제3호", "\"환경분쟁\"이란 환경피해에 대한 다툼과 「환경기술 및 환경산업 지원법」 제2조제2호에 따른 환경시설의 설치 또는 관리와 관련된 다툼을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조정» : LegalTerm .environmentDisputes :=
  ⟨"조정", "제2조제4호", "\"조정\"(調整)이란 환경분쟁에 대한 알선ㆍ조정(調停)ㆍ재정 및 중재를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«다수인관련환경분쟁» : LegalTerm .environmentDisputes :=
  ⟨"다수인관련환경분쟁", "제2조제5호", "\"다수인관련환경분쟁\"이란 같은 원인으로 인한 환경피해를 주장하는 자가 다수(多數)인 환경분쟁을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«구제급여» : LegalTerm .environmentDisputes :=
  ⟨"구제급여", "제2조제6호", "\"구제급여\"란 「환경오염피해 배상책임 및 구제에 관한 법률」 제23조, 「석면피해구제법」 제5조 및 「생활화학제품 및 살생물제의 안전관리에 관한 법률」 제48조의2에 따라 환경오염피해, 석면노출로 인한 건강피해, 살생물제품피해를 입은 피해자 또는 그 유족에게 지급하는 급여를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«환경분쟁조정피해구제위원회» : Institution .environmentDisputes :=
  ⟨"환경분쟁조정피해구제위원회", "제4조제1항", .required, "제5조에 따른 사무를 관장하기 위하여 기후에너지환경부와 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 \"시ㆍ도\"라 한다)에 각각 환경분쟁조정피해구제위원회를 설치한다. 이 경우 기후에너지환경부에 두는 환경분쟁조정피해구제위원회는 중앙환경분쟁조정피해구제위원회(이하 \"중앙위원회\"라 한다)로 하고 시ㆍ도에 두는 환경분쟁조정피해구제위원회는 지방환경분쟁조정피해구제위원회(이하 \"지방위원회\"라 한다)로 한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .environmentDisputes :=
  ⟨"분과위원회", "제16조제1항", .optional, "위원회는 건강피해조사와 구제급여 지급결정 업무 등을 전문적이고 효율적으로 수행하기 위하여 건강피해조사분과위원회, 환경피해구제분과위원회 및 환경피해구제재심사분과위원회(구제급여 지급결정 업무를 다루는 분과위원회는 중앙위원회만 해당한다)를 두어야 하고, 그 밖의 업무에 관하여 필요한 경우 대통령령으로 정하는 바에 따라 분과위원회(이하 \"분과위원회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조. 건강피해조사ㆍ분쟁조정ㆍ구제급여 지급결정 절차 비공개 원칙. -/
abbrev nonpublic (investigation mediation benefitDecision specialProvision : Prop) : Prop :=
  (investigation ∨ mediation ∨ benefitDecision) ∧ ¬specialProvision

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 위원회의 구성 등 중 ‘100명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제8조제1항. 위원회의 구성 등 중 ‘3명 이내’. -/
abbrev bound8p1n2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제8조제2항. 위원회의 구성 등 중 ‘30명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제9조제1항. 위원회 위원의 임명ㆍ위촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제1항. 위원회 위원의 임명ㆍ위촉 중 ‘6명 이상’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 6

/-- 제9조제1항제1호. 위원회 위원의 임명ㆍ위촉 중 ‘3년 이상’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제1항제2호. 위원회 위원의 임명ㆍ위촉 중 ‘6년 이상’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 6

/-- 제9조제1항제4호. 위원회 위원의 임명ㆍ위촉 중 ‘7년 이상’. -/
abbrev bound9p1i4 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제1항제5호. 위원회 위원의 임명ㆍ위촉 중 ‘7년 이상’. -/
abbrev bound9p1i5 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제1항제7호. 위원회 위원의 임명ㆍ위촉 중 ‘10년 이상’. -/
abbrev bound9p1i7 (years : Nat) : Prop :=
  years ≥ 10

/-- 제9조제3항. 위원회 위원의 임명ㆍ위촉 중 ‘3명 이상’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제11조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 중앙위원회 전원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes15p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제2항. 분과위원회 중 ‘9명 이상 20명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 20

/-- 제16조제2항. 분과위원회 중 ‘1명 이상’. -/
abbrev bound16p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항. 공시송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 위원의 제척ㆍ기피ㆍ회피 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제5항. 청원에 따른 건강피해 등에 관한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 청원의 불수리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 선정대표자 중 ‘3명 이하’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제37조제1항. 중간결정에 대한 불복 중 ‘14일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제39조제1항. 환경단체의 조정신청 중 각 호의 결합(모두). -/
abbrev allItems39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제43조제1항. 알선위원의 지명 중 ‘3명 이내’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제47조제2항. 조정위원의 지명 등 중 ‘1명 이상’. -/
abbrev bound47p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제51조제4항. 조정결정 중 ‘14일 이내’. -/
abbrev bound51p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제53조제5항. 조정의 종결 중 ‘30일 이내’. -/
abbrev bound53p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제57조제1항제1호. 재정위원의 지명 등 중 ‘10명 이상’. -/
abbrev bound57p1i1 (people : Nat) : Prop :=
  people ≥ 10

/-- 제57조제2항. 재정위원의 지명 등 중 ‘1명 이상’. -/
abbrev bound57p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제63조제1항. 재정의 효력 등 중 ‘60일 이내’. -/
abbrev bound63p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제63조제3항. 재정의 효력 등 중 ‘60일 이내’. -/
abbrev bound63p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제73조. 허가요건 중 각 호의 결합(모두). -/
abbrev allItems73 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제73조제2호. 허가요건 중 ‘100명 이상’. -/
abbrev bound73i2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제73조제3호. 허가요건 중 ‘500만원 이하’(원 단위). -/
abbrev amount73i3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제73조제4호. 허가요건 중 ‘30명 이상’. -/
abbrev bound73i4 (people : Nat) : Prop :=
  people ≥ 30

/-- 제77조제1항. 공고 등 중 ‘15일 이내’. -/
abbrev bound77p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제78조제1항. 참가의 신청 중 ‘60일 이내’. -/
abbrev bound78p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제83조. 배분계획의 기재사항 중 각 호의 결합(모두). -/
abbrev allItems83 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제87조제1항. 배분계획의 변경 등 중 ‘7일 이내’. -/
abbrev bound87p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제90조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound90p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제90조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제90조제2항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제92조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제92조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제92조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount92p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제92조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount92p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.EnvironmentDisputes
