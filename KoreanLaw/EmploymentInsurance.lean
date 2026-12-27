import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고용보험법 -/

namespace KoreanLaw.EmploymentInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«피보험자» : LegalTerm .employmentInsurance :=
  ⟨"피보험자", "제2조제1호", "\"피보험자\"란 다음 각 목에 해당하는 사람을 말한다.\n가. 「고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률」(이하 \"고용산재보험료징수법\"이라 한다) 제5조제1항ㆍ제2항, 제6조제1항, 제8조제1항ㆍ제2항, 제48조의2제1항 및 제48조의3제1항에 따라 보험에 가입되거나 가입된 것으로 보는 근로자, 예술인 또는 노무제공자\n나. 고용산재보험료징수법 제49조의2제1항ㆍ제2항에 따라 고용보험에 가입하거나 가입된 것으로 보는 자영업자(이하 \"자영업자인 피보험자\"라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이직» : LegalTerm .employmentInsurance :=
  ⟨"이직", "제2조제2호", "\"이직(離職)\"이란 피보험자와 사업주 사이의 고용관계가 끝나게 되는 것(제77조의2제1항에 따른 예술인 및 제77조의6제1항에 따른 노무제공자의 경우에는 문화예술용역 관련 계약 또는 노무제공계약이 끝나는 것을 말한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«실업» : LegalTerm .employmentInsurance :=
  ⟨"실업", "제2조제3호", "\"실업\"이란 근로의 의사와 능력이 있음에도 불구하고 취업하지 못한 상태에 있는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«실업의 인정» : LegalTerm .employmentInsurance :=
  ⟨"실업의 인정", "제2조제4호", "\"실업의 인정\"이란 직업안정기관의 장이 제43조에 따른 수급자격자가 실업한 상태에서 적극적으로 직업을 구하기 위하여 노력하고 있다고 인정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보수» : LegalTerm .employmentInsurance :=
  ⟨"보수", "제2조제5호", "\"보수\"란 「소득세법」 제20조에 따른 근로소득에서 대통령령으로 정하는 금품을 뺀 금액을 말한다. 다만, 휴직이나 그 밖에 이와 비슷한 상태에 있는 기간 중에 사업주 외의 자로부터 지급받는 금품 중 고용노동부장관이 정하여 고시하는 금품은 보수로 본다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«일용근로자» : LegalTerm .employmentInsurance :=
  ⟨"일용근로자", "제2조제6호", "\"일용근로자\"란 1개월 미만 동안 고용되는 사람을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«고용보험위원회» : Institution .employmentInsurance :=
  ⟨"고용보험위원회", "제7조제1항", .required, "이 법 및 고용산재보험료징수법(보험에 관한 사항만 해당한다)의 시행에 관한 주요 사항을 심의하기 위하여 고용노동부에 고용보험위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .employmentInsurance :=
  ⟨"전문위원회", "제7조제5항", .optional, "위원회는 심의 사항을 사전에 검토ㆍ조정하기 위하여 위원회에 전문위원회를 둘 수 있다."⟩

/-- 제99조제1항. 설치 선언. -/
def «설치».«고용보험심사위원회» : Institution .employmentInsurance :=
  ⟨"고용보험심사위원회", "제99조제1항", .required, "제87조에 따른 재심사를 하게 하기 위하여 고용노동부에 고용보험심사위원회(이하 \"심사위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제6호. ‘일용근로자’의 정의 중 ‘1개월 미만’. -/
abbrev bound2i6 (months : Nat) : Prop :=
  months < 1

/-- 제5조제1항. 국고의 부담 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 국고의 부담 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 고용보험위원회 중 ‘20명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제1항. 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제2항. 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항제2호. 적용 제외 중 ‘3개월 이상’. -/
abbrev bound10p2i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조제1항. 피보험자격의 상실일 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 고용조정의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 사업주에 대한 직업능력개발 훈련의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제2항. 부정행위에 따른 지원의 제한 등 중 ‘5배 이하’. -/
abbrev bound35p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제40조제1항. 구직급여의 수급 요건 중 각 호의 결합(모두). -/
abbrev allItems40p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제40조제1항제1호. 구직급여의 수급 요건 중 ‘180일 이상’. -/
abbrev bound40p1i1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제40조제1항제6호. 구직급여의 수급 요건 중 ‘90일 이상’. -/
abbrev bound40p1i6 (days : Nat) : Prop :=
  days ≥ 90

/-- 제40조제2항. 구직급여의 수급 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제2항제1호. 구직급여의 수급 요건 중 ‘30일 이상’. -/
abbrev bound40p2i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제43조제3항. 수급자격의 인정 중 각 호의 결합(모두). -/
abbrev allItems43p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제43조제3항. 수급자격의 인정 중 ‘1개월 미만’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months < 1

/-- 제44조제3항. 실업의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제3항제1호. 실업의 인정 중 ‘7일 미만’. -/
abbrev bound44p3i1 (days : Nat) : Prop :=
  days < 7

/-- 제48조제3항. 수급기간 및 수급일수 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제3항제2호. 수급기간 및 수급일수 중 ‘3개월 이상’. -/
abbrev bound48p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제50조제4항제1호. 소정급여일수 및 피보험기간 중 ‘3년 이내’. -/
abbrev bound50p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제4항제2호. 소정급여일수 및 피보험기간 중 ‘3년 이내’. -/
abbrev bound50p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제5항. 소정급여일수 및 피보험기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제3항. 지급되지 아니한 구직급여 중 ‘2명 이상’. -/
abbrev bound57p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제58조. 이직 사유에 따른 수급자격의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항제3호. 훈련 거부 등에 따른 급여의 지급 제한 중 ‘100분의 20 이상’. -/
abbrev ratio60p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제61조제2항. 부정행위에 따른 급여의 지급 제한 중 ‘2회 이상’. -/
abbrev bound61p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제61조제5항. 부정행위에 따른 급여의 지급 제한 중 ‘3회 이상’. -/
abbrev bound61p5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제62조제2항. 반환명령 등 중 ‘2배 이하’. -/
abbrev bound62p2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제62조제2항. 반환명령 등 중 ‘5배 이하’. -/
abbrev bound62p2n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제68조제2항. 취업촉진 수당의 지급 제한 중 ‘2회 이상’. -/
abbrev bound68p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제69조의3. 구직급여의 수급 요건 중 각 호의 결합(모두). -/
abbrev allItems69s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제69조의3제1호. 구직급여의 수급 요건 중 ‘1년 이상’. -/
abbrev bound69s3i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제69조의4제1항제1호. 기초일액 중 ‘3년 이상’. -/
abbrev bound69s4p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제69조의4제1항제2호. 기초일액 중 ‘3년 미만’. -/
abbrev bound69s4p1i2 (years : Nat) : Prop :=
  years < 3

/-- 제69조의7. 폐업사유에 따른 수급자격의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제70조제1항. 육아휴직 급여 중 ‘180일 이상’. -/
abbrev bound70p1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제70조제2항. 육아휴직 급여 중 ‘12개월 이내’. -/
abbrev bound70p2 (months : Nat) : Prop :=
  months ≤ 12

/-- 제70조제2항. 육아휴직 급여 중 ‘30일 이내’. -/
abbrev bound70p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제73조의2제1항. 육아기 근로시간 단축 급여 중 ‘180일 이상’. -/
abbrev bound73s2p1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제73조의2제2항. 육아기 근로시간 단축 급여 중 ‘12개월 이내’. -/
abbrev bound73s2p2 (months : Nat) : Prop :=
  months ≤ 12

/-- 제73조의2제2항. 육아기 근로시간 단축 급여 중 ‘30일 이내’. -/
abbrev bound73s2p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조. 출산전후휴가 급여 등 중 각 호의 결합(모두). -/
abbrev allItems75 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제75조제1호. 출산전후휴가 급여 등 중 ‘180일 이상’. -/
abbrev bound75i1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제75조제2호. 출산전후휴가 급여 등 중 ‘12개월 이내’. -/
abbrev bound75i2 (months : Nat) : Prop :=
  months ≤ 12

/-- 제75조제2호. 출산전후휴가 급여 등 중 ‘30일 이내’. -/
abbrev bound75i2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제77조의2제2항. 예술인인 피보험자에 대한 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조의2제2항제2호. 예술인인 피보험자에 대한 적용 중 ‘1개월 미만’. -/
abbrev bound77s2p2i2 (months : Nat) : Prop :=
  months < 1

/-- 제77조의2제2항제3호. 예술인인 피보험자에 대한 적용 중 ‘15세 미만’. -/
abbrev bound77s2p2i3 (age : Nat) : Prop :=
  age < 15

/-- 제77조의2제3항. 예술인인 피보험자에 대한 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조의3제1항. 예술인인 피보험자에 대한 구직급여 중 각 호의 결합(모두). -/
abbrev allItems77s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제77조의3제1항제1호. 예술인인 피보험자에 대한 구직급여 중 ‘9개월 이상’. -/
abbrev bound77s3p1i1 (months : Nat) : Prop :=
  months ≥ 9

/-- 제77조의3제1항제4호. 예술인인 피보험자에 대한 구직급여 중 ‘3개월 이상’. -/
abbrev bound77s3p1i4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제77조의6제2항. 노무제공자인 피보험자에 대한 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조의6제2항제2호. 노무제공자인 피보험자에 대한 적용 중 ‘1개월 미만’. -/
abbrev bound77s6p2i2 (months : Nat) : Prop :=
  months < 1

/-- 제77조의6제2항제3호. 노무제공자인 피보험자에 대한 적용 중 ‘15세 미만’. -/
abbrev bound77s6p2i3 (age : Nat) : Prop :=
  age < 15

/-- 제77조의7제2항. 노무제공플랫폼사업자에 대한 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조의7제3항. 노무제공플랫폼사업자에 대한 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77s7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조의8제1항. 노무제공자인 피보험자에 대한 구직급여 중 각 호의 결합(모두). -/
abbrev allItems77s8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제77조의8제1항제1호. 노무제공자인 피보험자에 대한 구직급여 중 ‘12개월 이상’. -/
abbrev bound77s8p1i1 (months : Nat) : Prop :=
  months ≥ 12

/-- 제77조의8제1항제4호. 노무제공자인 피보험자에 대한 구직급여 중 ‘3개월 이상’. -/
abbrev bound77s8p1i4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제81조제1항. 기금운용 계획 등 중 ‘매년’의 주기. -/
abbrev annual81p1 (years : Nat) : Prop :=
  years = 1

/-- 제81조제2항. 기금운용 계획 등 중 ‘매년’의 주기. -/
abbrev annual81p2 (years : Nat) : Prop :=
  years = 1

/-- 제84조제2항제1호. 기금의 적립 중 ‘1배 이상’. -/
abbrev bound84p2i1 (multiple : Nat) : Prop :=
  multiple ≥ 1

/-- 제84조제2항제2호. 기금의 적립 중 ‘2배 미만’. -/
abbrev bound84p2i2 (multiple : Nat) : Prop :=
  multiple < 2

/-- 제87조제2항. 심사와 재심사 중 ‘90일 이내’. -/
abbrev bound87p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제87조제2항. 심사와 재심사 중 ‘90일 이내’. -/
abbrev bound87p2n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제88조. 대리인의 선임 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조제2항. 고용보험심사관 중 ‘30일 이내’. -/
abbrev bound89p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제90조제2항. 심사의 청구 등 중 ‘5일 이내’. -/
abbrev bound90p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제99조제2항. 고용보험심사위원회 중 ‘1명 이상’. -/
abbrev bound99p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제99조제2항. 고용보험심사위원회 중 ‘15명 이내’. -/
abbrev bound99p2n2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제99조제4항. 고용보험심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제5항. 고용보험심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조제7항. 고용보험심사위원회 중 ‘50일 이내’. -/
abbrev bound99p7 (days : Nat) : Prop :=
  days ≤ 50

/-- 제107조제1항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제110조제1항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation110p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제116조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound116p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제116조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount116p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제116조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제116조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound116p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제116조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount116p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제117조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare117 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제118조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제118조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount118p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제118조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제118조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount118p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제118조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount118p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EmploymentInsurance
