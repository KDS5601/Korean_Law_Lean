import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지적재조사에 관한 특별법 -/

namespace KoreanLaw.CadastralResurvey

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지적공부» : LegalTerm .cadastralResurvey :=
  ⟨"지적공부", "제2조제1호", "“지적공부”란 「공간정보의 구축 및 관리 등에 관한 법률」 제2조제19호에 따른 지적공부를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지적재조사사업» : LegalTerm .cadastralResurvey :=
  ⟨"지적재조사사업", "제2조제2호", "“지적재조사사업”이란 「공간정보의 구축 및 관리 등에 관한 법률」 제71조부터 제73조까지의 규정에 따른 지적공부의 등록사항을 조사ㆍ측량하여 기존의 지적공부를 디지털에 의한 새로운 지적공부로 대체함과 동시에 지적공부의 등록사항이 토지의 실제 현황과 일치하지 아니하는 경우 이를 바로 잡기 위하여 실시하는 국가사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지적재조사지구» : LegalTerm .cadastralResurvey :=
  ⟨"지적재조사지구", "제2조제3호", "“지적재조사지구”란 지적재조사사업을 시행하기 위하여 제7조 및 제8조에 따라 지정ㆍ고시된 지구를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지현황조사» : LegalTerm .cadastralResurvey :=
  ⟨"토지현황조사", "제2조제4호", "“토지현황조사”란 지적재조사사업을 시행하기 위하여 필지별로 소유자, 지번, 지목, 면적, 경계 또는 좌표, 지상건축물 및 지하건축물의 위치, 개별공시지가 등을 조사하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지적소관청» : LegalTerm .cadastralResurvey :=
  ⟨"지적소관청", "제2조제5호", "“지적소관청”이란 「공간정보의 구축 및 관리 등에 관한 법률」 제2조제18호에 따른 지적소관청을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«토지소유자협의회» : Institution .cadastralResurvey :=
  ⟨"토지소유자협의회", "제13조제1항", .optional, "지적재조사예정지구 또는 지적재조사지구의 토지소유자는 토지소유자 총수의 2분의 1 이상과 토지면적 2분의 1 이상에 해당하는 토지소유자의 동의를 받아 토지소유자협의회를 구성할 수 있다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«중앙지적재조사위원회» : Institution .cadastralResurvey :=
  ⟨"중앙지적재조사위원회", "제28조제1항", .required, "지적재조사사업에 관한 주요 정책을 심의ㆍ의결하기 위하여 국토교통부장관 소속으로 중앙지적재조사위원회(이하 “중앙위원회”라 한다)를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«시ㆍ도 지적재조사위원회» : Institution .cadastralResurvey :=
  ⟨"시ㆍ도 지적재조사위원회", "제29조제1항", .optional, "시ㆍ도의 지적재조사사업에 관한 주요 정책을 심의ㆍ의결하기 위하여 시ㆍ도지사 소속으로 시ㆍ도 지적재조사위원회(이하 “시ㆍ도 위원회”라 한다)를 둘 수 있다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 지적재조사위원회» : Institution .cadastralResurvey :=
  ⟨"시ㆍ군ㆍ구 지적재조사위원회", "제30조제1항", .optional, "시ㆍ군ㆍ구의 지적재조사사업에 관한 주요 정책을 심의ㆍ의결하기 위하여 지적소관청 소속으로 시ㆍ군ㆍ구 지적재조사위원회(이하 “시ㆍ군ㆍ구 위원회”라 한다)를 둘 수 있다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«경계결정위원회» : Institution .cadastralResurvey :=
  ⟨"경계결정위원회", "제31조제1항", .required, "다음 각 호의 사항을 의결하기 위하여 지적소관청 소속으로 경계결정위원회를 둔다.\n1. 경계설정에 관한 결정\n2. 경계설정에 따른 이의신청에 관한 결정"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«지적재조사기획단» : Institution .cadastralResurvey :=
  ⟨"지적재조사기획단", "제32조제1항", .required, "기본계획의 입안, 지적재조사사업의 지도ㆍ감독, 기술ㆍ인력 및 예산 등의 지원, 중앙위원회 심의ㆍ의결사항에 대한 보좌를 위하여 국토교통부에 지적재조사기획단을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제4항. 경계결정위원회의 이의신청서 수령 후 결정기한과 부득이한 연장. -/
abbrev objectionPeriod (unavoidable : Prop) (extension elapsed : Nat) : Prop :=
  extension ≤ 30 ∧ (0 < extension → unavoidable) ∧ elapsed ≤ 30 + extension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 기본계획의 수립 중 ‘20일 이내’. -/
abbrev bound4p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제4조제4항. 기본계획의 수립 중 ‘30일 이내’. -/
abbrev bound4p4n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의2제3항. 시ㆍ도종합계획의 수립 중 ‘14일 이내’. -/
abbrev bound4s2p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제2항. 실시계획의 수립 중 ‘30일 이상’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제7조제2항. 지적재조사지구의 지정 중 ‘3분의 2 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제2항. 지적재조사지구의 지정 중 ‘3분의 2 이상’. -/
abbrev ratio7p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제3항. 지적재조사지구의 지정 중 ‘4분의 3 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제12조제2항. 경계복원측량 및 지적공부정리의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 토지소유자협의회 중 ‘2분의 1 이상’. -/
abbrev ratio13p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제1항. 토지소유자협의회 중 ‘2분의 1 이상’. -/
abbrev ratio13p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제2항. 토지소유자협의회 중 ‘5명 이상 20명 이하’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 20

/-- 제16조제3항. 경계의 결정 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 경계결정에 대한 이의신청 중 ‘60일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제17조제3항. 경계결정에 대한 이의신청 중 ‘14일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조제4항. 경계결정에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제5항. 경계결정에 대한 이의신청 중 ‘7일 이내’. -/
abbrev bound17p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제5항. 경계결정에 대한 이의신청 중 ‘60일 이내’. -/
abbrev bound17p5n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조제1항제2호. 경계의 확정 중 ‘60일 이내’. -/
abbrev bound18p1i2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제2항. 지목의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제3항. 조정금의 지급ㆍ징수 또는 공탁 중 ‘10일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제4항. 조정금의 지급ㆍ징수 또는 공탁 중 ‘6개월 이내’. -/
abbrev bound21p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제5항. 조정금의 지급ㆍ징수 또는 공탁 중 ‘6개월 이내’. -/
abbrev bound21p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제7항. 조정금의 지급ㆍ징수 또는 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제1항. 조정금에 관한 이의신청 중 ‘60일 이내’. -/
abbrev bound21s2p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제21조의2제3항. 조정금에 관한 이의신청 중 ‘45일 이내’. -/
abbrev bound21s2p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제23조제2항. 사업완료 공고 및 공람 등 중 ‘10분의 1 이하’. -/
abbrev ratio23p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 1 * base

/-- 제23조제2항. 사업완료 공고 및 공람 등 중 ‘10분의 1 이하’. -/
abbrev ratio23p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 1 * base

/-- 제28조제3항. 중앙지적재조사위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound28p3 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제28조제5항. 중앙지적재조사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제7항. 중앙지적재조사위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes28p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제29조제3항. 시ㆍ도 지적재조사위원회 중 ‘10명 이내’. -/
abbrev bound29p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제29조제5항. 시ㆍ도 지적재조사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제7항. 시ㆍ도 지적재조사위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes29p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제30조제3항. 시ㆍ군ㆍ구 지적재조사위원회 중 ‘10명 이내’. -/
abbrev bound30p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제30조제5항. 시ㆍ군ㆍ구 지적재조사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제7항. 시ㆍ군ㆍ구 지적재조사위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes30p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제31조제2항. 경계결정위원회 중 ‘11명 이내’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≤ 11

/-- 제43조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.CadastralResurvey
