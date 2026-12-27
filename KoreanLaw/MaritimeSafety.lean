import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해사안전기본법 -/

namespace KoreanLaw.MaritimeSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«해사안전관리» : LegalTerm .maritimeSafety :=
  ⟨"해사안전관리", "제3조제1호", "“해사안전관리”란 선원ㆍ선박소유자 등 인적 요인, 선박ㆍ화물 등 물적 요인, 해상교통체계ㆍ교통시설 등 환경적 요인, 국제협약ㆍ안전제도 등 제도적 요인을 종합적ㆍ체계적으로 관리함으로써 선박의 운용과 관련된 모든 일에서 발생할 수 있는 사고로부터 사람의 생명ㆍ신체 및 재산의 안전을 확보하기 위한 모든 활동을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«선박» : LegalTerm .maritimeSafety :=
  ⟨"선박", "제3조제2호", "“선박”이란 물에서 항행수단으로 사용하거나 사용할 수 있는 모든 종류의 배로 수상항공기(물 위에서 이동할 수 있는 항공기를 말한다)와 수면비행선박(표면효과 작용을 이용하여 수면 가까이 비행하는 선박을 말한다)을 포함한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«해양시설» : LegalTerm .maritimeSafety :=
  ⟨"해양시설", "제3조제3호", "“해양시설”이란 자원의 탐사ㆍ개발, 해양과학조사, 선박의 계류(繫留)ㆍ수리ㆍ하역, 해상주거ㆍ관광ㆍ레저 등의 목적으로 해저(海底)에 고착된 교량ㆍ터널ㆍ케이블ㆍ인공섬ㆍ시설물이거나 해상부유 구조물(선박은 제외한다)인 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«해사안전산업» : LegalTerm .maritimeSafety :=
  ⟨"해사안전산업", "제3조제4호", "“해사안전산업”이란 「해양사고의 조사 및 심판에 관한 법률」 제2조에 따른 해양사고로부터 사람의 생명ㆍ신체ㆍ재산을 보호하기 위한 기술ㆍ장비ㆍ시설ㆍ제품 등을 개발ㆍ생산ㆍ유통하거나 관련 서비스를 제공하는 산업을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«해상교통망» : LegalTerm .maritimeSafety :=
  ⟨"해상교통망", "제3조제5호", "“해상교통망”이란 선박의 운항상 안전을 확보하고 원활한 운항흐름을 위하여 해양수산부장관이 영해 및 내수에 설정하는 각종 항로, 각종 수역 등의 해양공간과 이에 설치되는 해양교통시설의 결합체를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«해사 사이버안전» : LegalTerm .maritimeSafety :=
  ⟨"해사 사이버안전", "제3조제6호", "“해사 사이버안전”이란 사이버공격으로부터 선박운항시스템을 보호함으로써 선박운항시스템과 정보의 기밀성ㆍ무결성ㆍ가용성 등 안전성을 유지하는 상태를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state localGov safetyMeasuresAdopted implemented : Prop) : Prop :=
  (state ∨ localGov) → safetyMeasuresAdopted ∧ implemented

/-- 제5조제1항. 국민 등의 책무. -/
abbrev cooperation (citizen activePolicyCooperation : Prop) : Prop :=
  citizen → activePolicyCooperation

/-- 제7조제1항. 국가해사안전기본계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound7p1_1 (years : Nat) : Prop := years = 5

/-- 제7조제1항. 국가해사안전기본계획 중 수치 기준 ‘10년 단위’. -/
abbrev bound7p1_2 (years : Nat) : Prop := years = 10

/-- 제8조제1항. 해사안전시행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제1항. 해사안전실태조사 중 수치 기준 ‘5년마다’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제13조제4항. 해사안전관리 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev items13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 국제해사기구의 국제협약 이행 기본계획 등 중 수치 기준 ‘7년마다’. -/
abbrev bound20p1 (years : Nat) : Prop := years = 7

/-- 제20조제2항. 국제해사기구의 국제협약 이행 기본계획 등 중 주기 ‘매년’. -/
def intervalYears20p2 : Nat := 1

/-- 제31조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound31_1 (years : Nat) : Prop := years ≤ 3

/-- 제31조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound31_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제33조제1항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound33p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 수치 기준 ‘200만원 이하’. -/
abbrev bound33p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 200

end KoreanLaw.MaritimeSafety
