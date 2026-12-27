import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국장학재단 설립 등에 관한 법률 -/

namespace KoreanLaw.ScholarshipFoundation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학자금 지원» : LegalTerm .scholarshipFoundation :=
  ⟨"학자금 지원", "제2조제1호", "“학자금 지원”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 이 법에 따라 학자금대출, 신용보증, 학자금 무상지급 등으로 대학생의 학업 수행에 필요한 학자금을 지급하고 이의 상환을 위하여 필요한 사항을 관리하는 것\n나. 「초ㆍ중등교육법」 제2조에 따른 학교에 재학 중인 학생에게 학업장려금 등을 무상으로 지급하는 사업을 중앙행정기관 또는 지방자치단체가 한국장학재단에 위탁한 경우, 해당 사업에 따라 학업장려금 등을 지급하고 이에 필요한 사항을 관리하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«취업 후 상환 학자금대출» : LegalTerm .scholarshipFoundation :=
  ⟨"취업 후 상환 학자금대출", "제2조제2호", "“취업 후 상환 학자금대출”이란 대학생에게 학자금을 대출하고 그 원리금은 취업 등으로 소득이 발생한 후에 소득 수준에 따라 상환하도록 하는 대출을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«일반 상환 학자금대출» : LegalTerm .scholarshipFoundation :=
  ⟨"일반 상환 학자금대출", "제2조제3호", "“일반 상환 학자금대출”이란 대학생에게 학자금을 대출하고 거치(据置) 기간 동안은 이자를 내게 하고 상환 기간이 도래한 후에 원리금을 분할하여 상환하도록 하는 대출을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«전환대출» : LegalTerm .scholarshipFoundation :=
  ⟨"전환대출", "제2조제3호의2", "“전환대출”이란 한국장학재단이 제3호에 따른 일반 상환 학자금대출 또는 제4호에 따른 신용보증(이하 “기대출”이라 한다)을 받은 사람에게 이미 대출받은 학자금을 상환하도록 하는 학자금대출을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신용보증» : LegalTerm .scholarshipFoundation :=
  ⟨"신용보증", "제2조제4호", "“신용보증”이란 대학생이 금융회사등으로부터 학자금을 대출받음으로써 발생하는 채무를 제25조에 따른 학자금대출 신용보증계정의 부담으로 보증하는 행위를 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«구상채권» : LegalTerm .scholarshipFoundation :=
  ⟨"구상채권", "제2조제4호의2", "“구상채권”이란 한국장학재단이 제4호에 따른 신용보증으로 발생한 보증채무를 금융회사등에 이행하여 주채무를 소멸하게 한 때 주채무자에게 상환을 청구할 수 있는 권리를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대학생» : LegalTerm .scholarshipFoundation :=
  ⟨"대학생", "제2조제5호", "“대학생”이란 고등교육기관에 재학(입학 또는 복학 예정인 경우를 포함한다)하고 있는 학생(대학원생을 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«고등교육기관» : LegalTerm .scholarshipFoundation :=
  ⟨"고등교육기관", "제2조제6호", "“고등교육기관”이란 다음 각 목의 학교 또는 시설 등을 말한다.\n가. 「고등교육법」 제2조에 따른 학교\n나. 「평생교육법」 제31조제4항에 따른 전공대학과 같은 법 제33조에 따른 원격대학형태의 평생교육시설\n다. 「국민 평생 직업능력 개발법」 제2조제5호에 따른 기능대학\n라. 「학점인정 등에 관한 법률」 제3조제1항에 따라 교육부장관이 평가인정한 학습과정을 설치ㆍ운영하는 교육훈련기관 중 교육부장관이 정하여 고시하는 교육훈련기관\n마. 외국의 대학(대학원을 포함한다)"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .scholarshipFoundation :=
  ⟨"금융회사등", "제2조제7호", "“금융회사등”이란 「은행법」 제2조제1항제2호에 따른 은행 등 대통령령으로 정하는 기관을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«한국장학재단» : Institution .scholarshipFoundation :=
  ⟨"한국장학재단", "제6조제1항", .required, "학자금 지원을 효과적으로 수행하기 위하여 한국장학재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제49조의3제1항. 설치 선언. -/
def «설치».«학자금 지원 제도 심의위원회» : Institution .scholarshipFoundation :=
  ⟨"학자금 지원 제도 심의위원회", "제49조의3제1항", .required, "학자금 지원 제도에 관한 중요 사항을 심의하기 위하여 교육부장관 소속으로 학자금 지원 제도 심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제5항. 한국장학재단 비상임 임원의 보수 지급 금지. 실비변상은 보수에서 제외한다. -/
abbrev unpaid (nonExecutive salaryPaid : Prop) : Prop :=
  nonExecutive → ¬salaryPaid

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제5항. 임원 중 ‘3명 이내’. -/
abbrev bound9p5 (people : Nat) : Prop :=
  people ≤ 3

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제17조제1항. 출연금 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조의10제3항. 상환 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의11제2항. 대출계정의 조정 중 ‘3년마다’. -/
abbrev cycle24s11p2 (years : Nat) : Prop :=
  years = 3

/-- 제29조제3항. 보증관계의 성립 중 ‘60일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조. 채권자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제2항. 구상채권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조의3제3항. 학자금 지원 제도 심의위원회 중 ‘15명 이내’. -/
abbrev bound49s3p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제49조의3제5항. 학자금 지원 제도 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s3p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조의2제3항. 자료 제출의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation50s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조의5제2항. 중복 지원의 방지 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation50s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조의5제8항. 중복 지원의 방지 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation50s5p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조제2항. 시상 등 중 ‘매년’의 주기. -/
abbrev annual54p2 (years : Nat) : Prop :=
  years = 1

/-- 제55조의2제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound55s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제55조의2제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount55s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제55조의2제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound55s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조의2제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount55s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ScholarshipFoundation
