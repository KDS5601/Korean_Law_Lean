import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도산업발전기본법 -/

namespace KoreanLaw.Railways

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .railways :=
  ⟨"철도", "제3조제1호", "\"철도\"라 함은 여객 또는 화물을 운송하는 데 필요한 철도시설과 철도차량 및 이와 관련된 운영ㆍ지원체계가 유기적으로 구성된 운송체계를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«철도시설» : LegalTerm .railways :=
  ⟨"철도시설", "제3조제2호", "\"철도시설\"이라 함은 다음 각 목의 어느 하나에 해당하는 시설(부지를 포함한다)을 말한다.\n가. 철도의 선로(선로에 부대되는 시설을 포함한다), 역시설(물류시설ㆍ환승시설 및 편의시설 등을 포함한다) 및 철도운영을 위한 건축물ㆍ건축설비\n나. 선로 및 철도차량을 보수ㆍ정비하기 위한 선로보수기지, 차량정비기지 및 차량유치시설\n다. 철도의 전철전력설비, 정보통신설비, 신호 및 열차제어설비\n라. 철도노선간 또는 다른 교통수단과의 연계운영에 필요한 시설\n마. 철도기술의 개발ㆍ시험 및 연구를 위한 시설\n바. 철도경영연수 및 철도전문인력의 교육훈련을 위한 시설\n사. 그 밖에 철도의 건설ㆍ유지보수 및 운영을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«철도운영» : LegalTerm .railways :=
  ⟨"철도운영", "제3조제3호", "\"철도운영\"이라 함은 철도와 관련된 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 철도 여객 및 화물 운송\n나. 철도차량의 정비 및 열차의 운행관리\n다. 철도시설ㆍ철도차량 및 철도부지 등을 활용한 부대사업개발 및 서비스"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«철도차량» : LegalTerm .railways :=
  ⟨"철도차량", "제3조제4호", "\"철도차량\"이라 함은 선로를 운행할 목적으로 제작된 동력차ㆍ객차ㆍ화차 및 특수차를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«선로» : LegalTerm .railways :=
  ⟨"선로", "제3조제5호", "\"선로\"라 함은 철도차량을 운행하기 위한 궤도와 이를 받치는 노반 또는 공작물로 구성된 시설을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«철도시설의 건설» : LegalTerm .railways :=
  ⟨"철도시설의 건설", "제3조제6호", "\"철도시설의 건설\"이라 함은 철도시설의 신설과 기존 철도시설의 직선화ㆍ전철화ㆍ복선화 및 현대화 등 철도시설의 성능 및 기능향상을 위한 철도시설의 개량을 포함한 활동을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«철도시설의 유지보수» : LegalTerm .railways :=
  ⟨"철도시설의 유지보수", "제3조제7호", "\"철도시설의 유지보수\"라 함은 기존 철도시설의 현상유지 및 성능향상을 위한 점검ㆍ보수ㆍ교체ㆍ개량 등 일상적인 활동을 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«철도산업» : LegalTerm .railways :=
  ⟨"철도산업", "제3조제8호", "\"철도산업\"이라 함은 철도운송ㆍ철도시설ㆍ철도차량 관련산업과 철도기술개발관련산업 그 밖에 철도의 개발ㆍ이용ㆍ관리와 관련된 산업을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«철도시설관리자» : LegalTerm .railways :=
  ⟨"철도시설관리자", "제3조제9호", "\"철도시설관리자\"라 함은 철도시설의 건설 및 관리 등에 관한 업무를 수행하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 제19조에 따른 관리청\n나. 제20조제3항에 따라 설립된 국가철도공단\n다. 제26조제1항에 따라 철도시설관리권을 설정받은 자\n라. 가목부터 다목까지의 자로부터 철도시설의 관리를 대행ㆍ위임 또는 위탁받은 자"⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«철도운영자» : LegalTerm .railways :=
  ⟨"철도운영자", "제3조제10호", "\"철도운영자\"라 함은 제21조제3항에 따라 설립된 한국철도공사 등 철도운영에 관한 업무를 수행하는 자를 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«공익서비스» : LegalTerm .railways :=
  ⟨"공익서비스", "제3조제11호", "\"공익서비스\"라 함은 철도운영자가 영리목적의 영업활동과 관계없이 국가 또는 지방자치단체의 정책이나 공공목적 등을 위하여 제공하는 철도서비스를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«철도산업위원회» : Institution .railways :=
  ⟨"철도산업위원회", "제6조제1항", .required, "철도산업에 관한 기본계획 및 중요정책 등을 심의ㆍ조정하기 위하여 국토교통부에 철도산업위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .railways :=
  ⟨"분과위원회", "제6조제4항", .required, "위원회에 상정할 안건을 미리 검토하고 위원회가 위임한 안건을 심의하기 위하여 위원회에 분과위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev items2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 시책의 기본방향. -/
abbrev policy (state pursuingRailwayPolicy efficiencyConsidered publicFunctionConsidered : Prop) : Prop :=
  state ∧ pursuingRailwayPolicy → efficiencyConsidered ∧ publicFunctionConsidered

/-- 제5조제1항. 철도산업발전기본계획의 수립 등. -/
abbrev plan (transportMinister planAdopted planImplemented : Prop) : Prop :=
  transportMinister → planAdopted ∧ planImplemented

/-- 제5조제1항. 철도산업발전기본계획의 수립 등 중 수치 기준 ‘5년 단위’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제6조제3항. 철도산업위원회 중 수치 기준 ‘25인 이내’. -/
abbrev bound6p3 (people : Nat) : Prop := people ≤ 25

/-- 제9조제3항. 철도산업전문인력의 교육ㆍ훈련 등 중 주기 ‘매년’. -/
def intervalYears9p3 : Nat := 1

/-- 제34조제1항. 특정노선 폐지 등의 승인 중 각 호의 결합(어느 하나). -/
abbrev items34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 승인의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev items35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound40p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제40조제1항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound40p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound40p2_1 (years : Nat) : Prop := years ≤ 2

/-- 제40조제2항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound40p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제42조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound42p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.Railways
