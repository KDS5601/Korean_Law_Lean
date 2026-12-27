import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양수산발전 기본법 -/

namespace KoreanLaw.OceanPolicy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«해양» : LegalTerm .oceanPolicy :=
  ⟨"해양", "제3조제1호", "\"해양\"이라 함은 대한민국의 내수ㆍ영해ㆍ배타적경제수역ㆍ대륙붕 등 대한민국의 주권ㆍ주권적권리 또는 관할권이 미치는 해역과 헌법에 의하여 체결ㆍ공포된 조약 또는 일반적으로 승인된 국제법규에 의하여 대한민국의 정부 또는 국민이 개발ㆍ이용ㆍ보전에 참여할 수 있는 해역을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«해양수산자원» : LegalTerm .oceanPolicy :=
  ⟨"해양수산자원", "제3조제2호", "\"해양수산자원\"이란 개발ㆍ이용이 가능한 해양생물자원ㆍ해양광물자원ㆍ해양에너지ㆍ해양관광자원 및 해양공간자원 등 국가경제 및 국민생활에 유용한 자원을 말한다."⟩

/-- 제3조제2호의2. 정의 선언. -/
def «정의».«해양과학기술» : LegalTerm .oceanPolicy :=
  ⟨"해양과학기술", "제3조제2호의2", "\"해양과학기술\"이란 해양 및 해양수산자원의 관리ㆍ보전과 개발ㆍ이용에 관련된 과학기술을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«해양수산업» : LegalTerm .oceanPolicy :=
  ⟨"해양수산업", "제3조제3호", "\"해양수산업\"이란 해양 및 해양수산자원의 관리ㆍ보전ㆍ개발ㆍ이용에 관련된 산업으로 다음 각 목의 산업을 말한다.\n가. 수산자원의 채취ㆍ포획ㆍ양식ㆍ가공ㆍ유통과 관련된 산업\n나. 해운업, 항만건설ㆍ운영업 등 해양물류 및 해상교통과 관련된 산업\n다. 해저 또는 해수(해양심층수를 포함한다. 이하 같다)로부터 해양광물(「해저광물자원 개발법」 제2조제1호에 따른 해저광물은 제외한다)을 탐사ㆍ채집ㆍ추출ㆍ제련(製鍊)ㆍ생산하거나 이를 위한 시설ㆍ장비의 개발ㆍ운영과 관련된 산업\n라. 해양에너지의 개발ㆍ이용과 관련된 산업\n마. 해양시설물 및 해양공간을 건설ㆍ설치ㆍ조성하거나 이를 위한 시설ㆍ장비의 개발ㆍ운영과 관련된 산업\n바. 해양환경 및 해양생태계의 보전ㆍ복원과 관련된 산업\n사. 어촌ㆍ해양관광, 해양레저스포츠 등 해양관광ㆍ레저와 관련된 산업\n아. 해수를 직접 또는 정제ㆍ가공하여 이용하거나 소금을 제조하는 것과 관련된 산업\n자. 그 밖에 해양 및 해양수산자원과 관련된 산업으로서 대통령령으로 정하는 산업"⟩

/-- 제7조. 설치 선언. -/
def «설치».«해양수산발전위원회» : Institution .oceanPolicy :=
  ⟨"해양수산발전위원회", "제7조", .required, "기본계획, 해양개발등 및 해양환경에 관한 중요정책을 심의하기 위하여 해양수산부장관 소속하에 해양수산발전위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«해양수산발전실무위원회» : Institution .oceanPolicy :=
  ⟨"해양수산발전실무위원회", "제11조제1항", .required, "위원회의 효율적 운영과 안건의 심의를 실무적으로 지원하기 위하여 위원회에 해양수산발전실무위원회(이하 이 조에서 \"실무위원회\"라 한다)를 둔다."⟩

/-- 제32조제2항. 설치 선언. -/
def «설치».«국가해양수산정보센터» : Institution .oceanPolicy :=
  ⟨"국가해양수산정보센터", "제32조제2항", .optional, "해양수산부장관은 해양개발등에 관한 정보의 효율적인 수집ㆍ관리 및 제공을 위하여 국가해양수산정보센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (enactOceanLaw amendOceanLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactOceanLaw ∨ amendOceanLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제5조제1항. 국가 등의 기본책무. -/
abbrev conservation (state localGov marineEnvironment marineResources ecosystems : Prop) : Prop :=
  (state ∨ localGov) → marineEnvironment ∧ marineResources ∧ ecosystems

/-- 제6조제1항. 해양수산발전기본계획 중 수치 기준 ‘10년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 10

/-- 제6조제2항. 해양수산발전기본계획 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제4항. 해양수산발전기본계획 중 주기 ‘매년’. -/
def intervalYears6p4 : Nat := 1

/-- 제6조제6항. 해양수산발전기본계획 중 주기 ‘매년’. -/
def intervalYears6p6 : Nat := 1

/-- 제8조제1항. 위원회의 구성 등 중 수치 기준 ‘25인 이내’. -/
abbrev bound8p1 (people : Nat) : Prop := people ≤ 25

/-- 제8조제4항. 위원회의 구성 등 중 수치 기준 ‘5인 이상’. -/
abbrev bound8p4 (people : Nat) : Prop := 5 ≤ people

end KoreanLaw.OceanPolicy
