import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군사경찰의 직무수행에 관한 법률 -/

namespace KoreanLaw.MilitaryPolice

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«군사경찰» : LegalTerm .militaryPolice :=
  ⟨"군사경찰", "제3조제1호", "“군사경찰”이란 「군사법원법」 제43조제1호에 따른 병과의 장교ㆍ준사관ㆍ부사관ㆍ병(兵)과 「군무원인사법」에 따른 군무원으로서 군사경찰부대에 소속되어 군사에 관한 경찰의 직무를 수행하는 사람 중 대통령령으로 정하는 사람을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«군사지역» : LegalTerm .militaryPolice :=
  ⟨"군사지역", "제3조제2호", "“군사지역”이란 「군사기지 및 군사시설 보호법」 제2조제1호ㆍ제2호에 따른 군사기지 및 군사시설과 같은 법 제5조제1항제1호가목의 민간인통제선 이북(以北)지역을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«군사경찰장비» : LegalTerm .militaryPolice :=
  ⟨"군사경찰장비", "제3조제3호", "“군사경찰장비”란 군사경찰의 직무수행을 위하여 필요한 것으로서 무기, 군사경찰장구, 최루제와 그 발사장치, 음주측정기, 속도측정기, 감식기구, 해안 감시기구, 통신기기, 차량ㆍ선박ㆍ항공기 등의 장치와 기구를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«위해성 군사경찰장비» : LegalTerm .militaryPolice :=
  ⟨"위해성 군사경찰장비", "제3조제4호", "“위해성 군사경찰장비”란 군사경찰장비 중 다른 사람의 생명이나 신체에 위해를 끼칠 수 있는 군사경찰장비를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«군사경찰장구» : LegalTerm .militaryPolice :=
  ⟨"군사경찰장구", "제3조제5호", "“군사경찰장구”란 군사경찰이 휴대하여 범인검거와 범죄 진압 등의 직무수행에 사용하는 수갑ㆍ포승(捕繩)ㆍ경찰봉ㆍ전자충격기ㆍ전자충격총 및 방패 등 대통령령으로 정하는 장치와 기구를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«분사기등» : LegalTerm .militaryPolice :=
  ⟨"분사기등", "제3조제6호", "“분사기등”이란 「총포ㆍ도검ㆍ화약류 등의 안전관리에 관한 법률」에 따른 분사기와 그에 사용하는 최루 등의 작용제 및 최루탄을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«무기» : LegalTerm .militaryPolice :=
  ⟨"무기", "제3조제7호", "“무기”란 사람의 생명이나 신체에 위해를 끼칠 수 있도록 제작된 권총ㆍ소총ㆍ도검 등을 말한다."⟩

/-- 제5조제2항. 설치 선언. -/
def «설치».«조사본부» : Institution .militaryPolice :=
  ⟨"조사본부", "제5조제2항", .required, "국방부장관은 군사경찰 직무의 최고 지휘자ㆍ감독자로서 군사경찰에 관한 정책을 총괄하기 위하여 국방부 소속으로 조사본부를 둔다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«군사경찰실» : Institution .militaryPolice :=
  ⟨"군사경찰실", "제5조제3항", .qualified, "각 군 참모총장은 각 군 군사경찰 직무의 지휘자ㆍ감독자로서 각 군 소속 부대의 군사경찰 직무를 총괄하기 위하여 군사경찰실이나 군사경찰단을 둔다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«군사경찰단» : Institution .militaryPolice :=
  ⟨"군사경찰단", "제5조제3항", .qualified, "각 군 참모총장은 각 군 군사경찰 직무의 지휘자ㆍ감독자로서 각 군 소속 부대의 군사경찰 직무를 총괄하기 위하여 군사경찰실이나 군사경찰단을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 군사경찰 직무수행 중 장비 사용 허용과 위해성 장비의 사용 전 안전교육·검사. -/
abbrev equipment (onDuty usePermitted hazardousUse trained inspected : Prop) : Prop :=
  (onDuty → usePermitted) ∧ (hazardousUse → trained ∧ inspected)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 직무질문 및 동행요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1호. 군사경찰장구의 사용 중 ‘3년 이상’. -/
abbrev bound12i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제2항. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제19조제2항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제19조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19p2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.MilitaryPolice
