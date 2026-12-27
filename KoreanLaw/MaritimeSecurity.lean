import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제항해선박 및 항만시설의 보안에 관한 법률 -/

namespace KoreanLaw.MaritimeSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제항해선박» : LegalTerm .maritimeSecurity :=
  ⟨"국제항해선박", "제2조제1호", "“국제항해선박”이란 「선박안전법」 제2조제1호에 따른 선박으로서 국제항해에 이용되는 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항만시설» : LegalTerm .maritimeSecurity :=
  ⟨"항만시설", "제2조제2호", "“항만시설”이란 국제항해선박과 선박항만연계활동이 가능하도록 갖추어진 시설로서 「항만법」 제2조제5호에 따른 항만시설 및 해양수산부령으로 정하는 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선박항만연계활동» : LegalTerm .maritimeSecurity :=
  ⟨"선박항만연계활동", "제2조제3호", "“선박항만연계활동”이란 국제항해선박과 항만시설 사이에 승선ㆍ하선 또는 선적ㆍ하역과 같이 사람 또는 물건의 이동을 수반하는 상호작용으로서 그 활동의 결과 국제항해선박이 직접적으로 영향을 받게 되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선박상호활동» : LegalTerm .maritimeSecurity :=
  ⟨"선박상호활동", "제2조제4호", "“선박상호활동”이란 국제항해선박과 국제항해선박 또는 국제항해선박과 그 밖의 선박 사이에 승선ㆍ하선 또는 선적ㆍ하역과 같이 사람 또는 물건의 이동을 수반하는 상호작용을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보안사건» : LegalTerm .maritimeSecurity :=
  ⟨"보안사건", "제2조제5호", "“보안사건”이란 국제항해선박이나 항만시설을 손괴하는 행위 또는 국제항해선박이나 항만시설에 위법하게 폭발물 또는 무기류 등을 반입ㆍ은닉하는 행위 등 국제항해선박ㆍ항만시설ㆍ선박항만연계활동 또는 선박상호활동의 보안을 위협하는 행위 또는 그 행위와 관련된 상황을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보안등급» : LegalTerm .maritimeSecurity :=
  ⟨"보안등급", "제2조제6호", "“보안등급”이란 보안사건이 발생할 수 있는 위험의 정도를 단계적으로 표시한 것으로서 「1974년 해상에서의 인명안전을 위한 국제협약」(이하 “협약”이라 한다)에 따른 등급구분 방식을 반영한 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국제항해선박소유자» : LegalTerm .maritimeSecurity :=
  ⟨"국제항해선박소유자", "제2조제7호", "“국제항해선박소유자”란 국제항해선박의 소유자ㆍ관리자 또는 국제항해선박의 소유자ㆍ관리자로부터 선박의 운영을 위탁받은 법인ㆍ단체 또는 개인을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항만시설소유자» : LegalTerm .maritimeSecurity :=
  ⟨"항만시설소유자", "제2조제8호", "“항만시설소유자”란 항만시설의 소유자ㆍ관리자 또는 항만시설의 소유자ㆍ관리자로부터 그 운영을 위탁받은 법인ㆍ단체 또는 개인을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국가보안기관» : LegalTerm .maritimeSecurity :=
  ⟨"국가보안기관", "제2조제9호", "“국가보안기관”이란 국가정보원ㆍ국방부ㆍ관세청ㆍ경찰청 및 해양경찰청 등 보안업무를 수행하는 국가기관을 말한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«국제항해선박및항만시설보안위원회» : Institution .maritimeSecurity :=
  ⟨"국제항해선박및항만시설보안위원회", "제34조제1항", .required, "국제항해선박 및 항만시설의 보안에 관한 주요사항을 심의ㆍ의결하기 위하여 해양수산부장관 소속으로 국제항해선박및항만시설보안위원회(이하 “보안위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제5항. 보안위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제51조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제48조 또는 제49조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가항만보안계획 등 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제3항. 국가항만보안계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 총괄보안책임자 중 ‘2인 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제2항. 총괄보안책임자 중 ‘7일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제16조제2항. 선박이력기록부의 비치 등 중 ‘3개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제9항. 항만국통제 중 ‘90일 이내’. -/
abbrev bound19p9 (days : Nat) : Prop :=
  days ≤ 90

/-- 제19조제10항. 항만국통제 중 ‘60일 이내’. -/
abbrev bound19p10 (days : Nat) : Prop :=
  days ≤ 60

/-- 제21조제1항. 재심사 중 ‘90일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제21조제2항. 재심사 중 ‘60일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제23조제1항. 항만시설보안책임자 중 ‘2인 이상’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조제2항. 항만시설보안책임자 중 ‘7일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제3항. 항만시설보안평가 중 ‘5년마다’. -/
abbrev cycle24p3 (years : Nat) : Prop :=
  years = 5

/-- 제30조의4. 보안검색장비 성능 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의7제1항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조의7제1항. 시험기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound30s7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제2항. 경비ㆍ검색인력 및 보안시설ㆍ장비의 확보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 경비ㆍ검색인력 및 보안시설ㆍ장비의 확보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제4항제3호. 경비ㆍ검색인력 및 보안시설ㆍ장비의 확보 등 중 ‘3개월 이내’. -/
abbrev bound31p4i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조제3항. 보안위원회 중 ‘10인 이내’. -/
abbrev bound34p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제34조제5항. 보안위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes34p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제36조제1항. 내부보안심사 중 ‘1년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제2항. 보안심사업무 등의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제2항. 보안심사업무 등의 대행 중 ‘6개월 이내’. -/
abbrev bound38p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제2항. 보안교육 및 훈련 중 ‘3개월 이내’. -/
abbrev bound39p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제39조제3항. 보안교육 및 훈련 중 ‘1회 이상’. -/
abbrev bound39p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제39조제3항. 보안교육 및 훈련 중 ‘매년’의 주기. -/
abbrev annual39p3 (years : Nat) : Prop :=
  years = 1

/-- 제40조제3항. 보안교육기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제3항. 보안교육기관 중 ‘6개월 이내’. -/
abbrev bound40p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 ‘3년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MaritimeSecurity
