import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군용항공기 비행안전성 인증에 관한 법률 -/

namespace KoreanLaw.AircraftCertification

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군용항공기» : LegalTerm .aircraftCertification :=
  ⟨"군용항공기", "제2조제1호", "“군용항공기”란 국군이 사용하거나 군사용으로 국외에 수출하기 위한 다음 각 목의 항공기 및 기기를 말한다.\n가. 다음의 어느 하나에 해당하는 항공기\n1) 비행기\n2) 회전익항공기\n3) 비행선\n4) 활공기(滑空機)\n나. 무인항공기 등 항공에 사용할 수 있는 기기로서 대통령령으로 정하는 기기"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«감항성» : LegalTerm .aircraftCertification :=
  ⟨"감항성", "제2조제2호", "“감항성(堪航性)”이란 군용항공기가 운용범위 내에서 비행안전에 적합하다는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«감항인증» : LegalTerm .aircraftCertification :=
  ⟨"감항인증", "제2조제3호", "“감항인증(堪航認證)”이란 군용항공기가 감항성을 가지고, 그 성능과 기능을 발휘할 수 있음에 대한 정부의 인증을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«군용항공기 사업» : LegalTerm .aircraftCertification :=
  ⟨"군용항공기 사업", "제2조제4호", "“군용항공기 사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 군용항공기를 연구ㆍ개발하는 사업\n나. 군용항공기를 구매하는 사업\n다. 군용항공기를 개조ㆍ개량하는 사업\n라. 군용항공기의 부품ㆍ구성품 및 무기ㆍ장비 등을 제작ㆍ개조 또는 개량하여 군용항공기에 장착하는 사업\n마. 삭제"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업관리기관» : LegalTerm .aircraftCertification :=
  ⟨"사업관리기관", "제2조제5호", "“사업관리기관”이란 개별 군용항공기 사업의 모든 과정을 관리하는 방위사업청 소속 기관, 육군ㆍ해군ㆍ공군(이하 “각 군”이라 한다), 정부출연기관 또는 군용항공기 관련 업체 등과 이들로부터 군용항공기 사업에 관한 권한을 위임ㆍ위탁받은 자를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«감항인증심의위원회» : Institution .aircraftCertification :=
  ⟨"감항인증심의위원회", "제7조제1항", .required, "감항인증 및 관련 주요정책과 감항인증 심사에 관한 사항을 심의ㆍ조정하기 위하여 방위사업청장 소속으로 감항인증심의위원회(이하 “인증위원회”라 한다)를 둔다."⟩

/-- 제7조제4항. 설치 선언. -/
def «설치».«기술실무위원회» : Institution .aircraftCertification :=
  ⟨"기술실무위원회", "제7조제4항", .optional, "인증위원회의 업무를 지원하기 위하여 인증위원회에 감항인증 기술실무위원회(이하 “실무위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 방위사업청장의 재량 자문위원 수와 소속. -/
abbrev advisers (advisersAppointed underAgencyHead : Prop) (count : Nat) : Prop :=
  advisersAppointed → count ≤ 5 ∧ underAgencyHead

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 표준감항인증기준 등의 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제7조제3항. 감항인증심의위원회의 설치 등 중 ‘13명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 13

/-- 제8조제1항. 감항인증 자문위원 중 ‘5명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제10조제4항. 군용항공기 감항인증 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.AircraftCertification
