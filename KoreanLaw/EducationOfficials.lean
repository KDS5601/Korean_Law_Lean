import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육공무원법 -/

namespace KoreanLaw.EducationOfficials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«교육공무원» : LegalTerm .educationOfficials :=
  ⟨"교육공무원", "제2조제1항", "이 법에서 “교육공무원”이란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 교육기관에 근무하는 교원 및 조교\n2. 교육행정기관에 근무하는 장학관 및 장학사\n3. 교육기관, 교육행정기관 또는 교육연구기관에 근무하는 교육연구관 및 교육연구사"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«교육전문직원» : LegalTerm .educationOfficials :=
  ⟨"교육전문직원", "제2조제2항", "이 법에서 “교육전문직원”이란 제1항제2호 및 제3호에 따른 교육공무원을 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«교육기관» : LegalTerm .educationOfficials :=
  ⟨"교육기관", "제2조제3항", "이 법에서 “교육기관”이란 다음 각 호의 어느 하나에 해당하는 국립 또는 공립의 학교 또는 기관을 말한다.\n1. 「유아교육법」 제2조제2호의 유치원, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조의 학교\n2. 제39조제1항에 따른 연수기관\n3. 교육 관계 법령이나 교육 관계 조례에 따라 설치된 학생수련기관 등 교육연수기관"⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«교육행정기관» : LegalTerm .educationOfficials :=
  ⟨"교육행정기관", "제2조제4항", "이 법에서 “교육행정기관”이란 국가교육위원회, 교육부 및 그 소속 기관과 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)의 교육 관서를 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«교육연구기관» : LegalTerm .educationOfficials :=
  ⟨"교육연구기관", "제2조제5항", "이 법에서 “교육연구기관”이란 교육에 관하여 전문적으로 조사ㆍ연구를 하기 위하여 설립된 국립 또는 공립의 기관을 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«임용» : LegalTerm .educationOfficials :=
  ⟨"임용", "제2조제6항", "이 법에서 “임용”이란 신규채용, 승진, 승급, 전직(轉職), 전보(轉補), 겸임, 파견, 강임(降任), 휴직, 직위해제, 정직(停職), 복직, 면직, 해임 및 파면을 말한다."⟩

/-- 제2조제7항. 정의 선언. -/
def «정의».«직위» : LegalTerm .educationOfficials :=
  ⟨"직위", "제2조제7항", "이 법에서 “직위”란 1명의 교육공무원에게 부여할 수 있는 직무와 책임을 말한다."⟩

/-- 제2조제8항. 정의 선언. -/
def «정의».«전직» : LegalTerm .educationOfficials :=
  ⟨"전직", "제2조제8항", "이 법에서 “전직”이란 교육공무원의 종류와 자격을 달리하여 임용하는 것을 말한다."⟩

/-- 제2조제9항. 정의 선언. -/
def «정의».«전보» : LegalTerm .educationOfficials :=
  ⟨"전보", "제2조제9항", "이 법에서 “전보”란 교육공무원을 같은 직위 및 자격에서 근무기관이나 부서를 달리하여 임용하는 것을 말한다."⟩

/-- 제2조제10항. 정의 선언. -/
def «정의».«강임» : LegalTerm .educationOfficials :=
  ⟨"강임", "제2조제10항", "이 법에서 “강임”이란 같은 종류의 직무에서 하위 직위에 임용하는 것을 말한다."⟩

/-- 제2조제11항. 정의 선언. -/
def «정의».«복직» : LegalTerm .educationOfficials :=
  ⟨"복직", "제2조제11항", "이 법에서 “복직”이란 휴직, 직위해제 또는 정직 중에 있는 교육공무원을 직위에 복귀시키는 것을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«교육공무원 인사위원회» : Institution .educationOfficials :=
  ⟨"교육공무원 인사위원회", "제3조제1항", .required, "교육공무원(공립대학에 근무하는 교육공무원 및 교육감 소속 교육전문직원은 제외한다. 이하 이 조 및 제4조에서 같다)의 인사에 관한 중요 사항에 관하여 교육부장관이 자문할 수 있도록 교육부에 교육공무원 인사위원회(이하 “인사위원회”라 한다)를 둔다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«인사위원회» : Institution .educationOfficials :=
  ⟨"인사위원회", "제5조제1항", .qualified, "다음 각 호의 사항을 심의하기 위하여 「고등교육법」 제2조 각 호의 학교(이하 “대학”이라 한다. 다만, 제11조의6제3항부터 제5항까지, 제24조, 제24조의2, 제24조의3 및 제25조부터 제27조까지는 제외한다)에 인사위원회(이하 “대학인사위원회”라 한다)를 둔다.\n1. 부총장, 대학원장 및 단과대학장에 대한 보직 동의\n2. 교수, 부교수 및 조교수에 대한 임용 동의\n3. 그 밖에 대학 교원 인사에 관한 중요 사항"⟩

/-- 제24조제2항. 설치 선언. -/
def «설치».«임용추천위원회» : Institution .educationOfficials :=
  ⟨"임용추천위원회", "제24조제2항", .required, "제1항 본문에 따른 대학의 장의 임용추천을 위하여 대학에 대학의 장 임용추천위원회(이하 “추천위원회”라 한다)를 둔다."⟩

/-- 제49조제3항. 설치 선언. -/
def «설치».«교육공무원 중앙고충심사위원회» : Institution .educationOfficials :=
  ⟨"교육공무원 중앙고충심사위원회", "제49조제3항", .required, "교육공무원의 고충을 심사하기 위하여 교육부에 교육공무원 중앙고충심사위원회를 두고, 임용권자 또는 임용제청권자 단위로 교육공무원 보통고충심사위원회를 두되 교육공무원 중앙고충심사위원회의 기능은 「교원의 지위 향상 및 교육활동 보호를 위한 특별법」에 따른 교원소청심사위원회에서 관장한다."⟩

/-- 제49조제3항. 설치 선언. -/
def «설치».«교육공무원 보통고충심사위원회» : Institution .educationOfficials :=
  ⟨"교육공무원 보통고충심사위원회", "제49조제3항", .required, "교육공무원의 고충을 심사하기 위하여 교육부에 교육공무원 중앙고충심사위원회를 두고, 임용권자 또는 임용제청권자 단위로 교육공무원 보통고충심사위원회를 두되 교육공무원 중앙고충심사위원회의 기능은 「교원의 지위 향상 및 교육활동 보호를 위한 특별법」에 따른 교원소청심사위원회에서 관장한다."⟩

/-- 제50조제1항. 설치 선언. -/
def «설치».«교육공무원 징계위원회» : Institution .educationOfficials :=
  ⟨"교육공무원 징계위원회", "제50조제1항", .required, "교육공무원의 징계처분 및 제10조의3제1항 각 호 외의 부분 단서에 따른 교원의 채용에 관한 사항을 의결하게 하기 위하여 대통령령으로 정하는 교육기관, 교육행정기관, 지방자치단체 및 교육연구기관에 교육공무원 징계위원회(이하 “징계위원회”라 한다)를 둔다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«지방교육공무원 인사위원회» : Institution .educationOfficials :=
  ⟨"지방교육공무원 인사위원회", "제54조제1항", .required, "공립대학에 근무하는 교육공무원(이하 “공립대학 교육공무원”이라 한다)의 인사에 관한 중요 사항에 대하여 지방자치단체의 장이 자문할 수 있도록 지방자치단체에 지방교육공무원 인사위원회를 둔다."⟩

/-- 제56조제3항. 설치 선언. -/
def «설치».«공립대학교육공무원 고충심사위원회» : Institution .educationOfficials :=
  ⟨"공립대학교육공무원 고충심사위원회", "제56조제3항", .required, "공립대학 교육공무원의 고충을 심사하기 위하여 지방자치단체에 공립대학교육공무원 고충심사위원회(이하 “공립대학고충위원회”라 한다)를 두고, 공립대학에는 공립대학교육공무원 보통고충심사위원회(이하 “공립대학보통고충위원회”라 한다)를 두되, 공립대학고충위원회의 기능은 지방교육공무원 인사위원회에서 관장한다."⟩

/-- 제56조제3항. 설치 선언. -/
def «설치».«공립대학교육공무원 보통고충심사위원회» : Institution .educationOfficials :=
  ⟨"공립대학교육공무원 보통고충심사위원회", "제56조제3항", .required, "공립대학 교육공무원의 고충을 심사하기 위하여 지방자치단체에 공립대학교육공무원 고충심사위원회(이하 “공립대학고충위원회”라 한다)를 두고, 공립대학에는 공립대학교육공무원 보통고충심사위원회(이하 “공립대학보통고충위원회”라 한다)를 두되, 공립대학고충위원회의 기능은 지방교육공무원 인사위원회에서 관장한다."⟩

/-- 제59조제1항. 설치 선언. -/
def «설치».«지방교육전문직원 인사위원회» : Institution .educationOfficials :=
  ⟨"지방교육전문직원 인사위원회", "제59조제1항", .required, "교육감 소속 교육전문직원의 인사에 관한 중요 사항에 대하여 교육감이 자문할 수 있도록 교육감 소속으로 지방교육전문직원 인사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제2조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제3항. 인사위원회의 설치 중 ‘7년 이상’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조의3제1항. 채용의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제10조의3제2항. 채용의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio10s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조의4. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제3호. 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount10s4i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제10조의5. 벌금형의 분리 선고 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 교사의 신규채용 등 중 ‘100분의 10 이내’. -/
abbrev ratio11p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제11조제2항. 교사의 신규채용 등 중 ‘10년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의4제3항. 계약제 임용 등 중 ‘15일 이내’. -/
abbrev bound11s4p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조의4제5항. 계약제 임용 등 중 ‘15일 이상’. -/
abbrev bound11s4p5 (days : Nat) : Prop :=
  days ≥ 15

/-- 제11조의4제7항. 계약제 임용 등 중 ‘30일 이내’. -/
abbrev bound11s4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의6제5항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle11s6p5 (years : Nat) : Prop :=
  years = 3

/-- 제11조의6제5항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual11s6p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조의6제6항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual11s6p6 (years : Nat) : Prop :=
  years = 1

/-- 제11조의6제7항. 양성평등을 위한 임용계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s6p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 경력경쟁채용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항제1호. 경력경쟁채용 등 중 ‘2년 이내’. -/
abbrev bound12p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항제2호. 경력경쟁채용 등 중 ‘3년 이상’. -/
abbrev bound12p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제15조제1항. 우수 교육공무원 등의 특별 승진 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제3항. 보직 등 관리의 원칙 중 ‘5년 이상 10년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제21조제1항. 전직 등의 제한 중 ‘1년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제3항. 대학의 장의 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 대학의 장의 임용 중 ‘3개월 이내’. -/
abbrev bound24p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조의2제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제4항. 교장 등의 임용 중 ‘4년 미만’. -/
abbrev bound29s2p4 (years : Nat) : Prop :=
  years < 4

/-- 제29조의3제2항. 공모에 따른 교장 임용 등 중 ‘3년 이상’. -/
abbrev bound29s3p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조의3제2항. 공모에 따른 교장 임용 등 중 ‘15년 이상’. -/
abbrev bound29s3p2n2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제29조의4제2항. 수석교사의 임용 등 중 ‘4년마다’. -/
abbrev cycle29s4p2 (years : Nat) : Prop :=
  years = 4

/-- 제32조제1항. 기간제교원 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의2제4항. 장학금 지급 및 의무복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 명예퇴직 중 ‘20년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제40조제5항. 특별연수 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제2항. 당연퇴직 중 ‘300만원 이상’(원 단위). -/
abbrev amount43s2p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제44조제1항. 휴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제44조제1항제5호. 휴직 중 ‘1년 이상’. -/
abbrev bound44p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조제1항제7호. 휴직 중 ‘8세 이하’. -/
abbrev bound44p1i7 (age : Nat) : Prop :=
  age ≤ 8

/-- 제44조제1항제7호의2. 휴직 중 ‘19세 미만’. -/
abbrev bound44p1i7s2 (age : Nat) : Prop :=
  age < 19

/-- 제44조제1항제12호. 휴직 중 ‘10년 이상’. -/
abbrev bound44p1i12 (years : Nat) : Prop :=
  years ≥ 10

/-- 제44조의2제1항. 직위해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항제1호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제1항제1호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제3호. 휴직기간 등 중 ‘3개월 이내’. -/
abbrev bound45p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제1항제4호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제6호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제6호의2. 휴직기간 등 중 ‘6개월 이내’. -/
abbrev bound45p1i6s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제1항제7호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제8호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제1항제9호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제11호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제3항. 휴직기간 등 중 ‘2년 이상’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조. 징계사유의 시효에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item5 item6 : Prop) : Prop :=
  item5 ∨ item6

/-- 제52조. 징계사유의 시효에 관한 특례 중 ‘10년 이내’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조제2항. 지방교육공무원 인사위원회 중 ‘2명 이상’. -/
abbrev bound54p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제3항. 지방교육공무원 인사위원회 중 ‘7년 이상’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제59조제3항. 지방교육전문직원 인사위원회 중 ‘7년 이상’. -/
abbrev bound59p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제62조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound62p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound62p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제4항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount62p4 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제62조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p4n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EducationOfficials
