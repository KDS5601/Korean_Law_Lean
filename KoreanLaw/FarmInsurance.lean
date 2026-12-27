import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업재해보험법 -/

namespace KoreanLaw.FarmInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어업재해» : LegalTerm .farmInsurance :=
  ⟨"농어업재해", "제2조제1호", "“농어업재해”란 농작물ㆍ임산물ㆍ가축 및 농업용 시설물에 발생하는 자연재해ㆍ병충해ㆍ조수해(鳥獸害)ㆍ질병 또는 화재(이하 “농업재해”라 한다)와 양식수산물 및 어업용 시설물에 발생하는 자연재해ㆍ질병 또는 화재(이하 “어업재해”라 한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어업재해보험» : LegalTerm .farmInsurance :=
  ⟨"농어업재해보험", "제2조제2호", "“농어업재해보험”이란 농어업재해로 발생하는 재산 피해에 따른 손해를 보상하기 위한 보험을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보험가입금액» : LegalTerm .farmInsurance :=
  ⟨"보험가입금액", "제2조제3호", "“보험가입금액”이란 보험가입자의 재산 피해에 따른 손해가 발생한 경우 보험에서 최대로 보상할 수 있는 한도액으로서 보험가입자와 보험사업자 간에 약정한 금액을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보험료» : LegalTerm .farmInsurance :=
  ⟨"보험료", "제2조제4호", "“보험료”란 보험가입자와 보험사업자 간의 약정에 따라 보험가입자가 보험사업자에게 내야 하는 금액을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보험금» : LegalTerm .farmInsurance :=
  ⟨"보험금", "제2조제5호", "“보험금”이란 보험가입자에게 재해로 인한 재산 피해에 따른 손해가 발생한 경우 보험가입자와 보험사업자 간의 약정에 따라 보험사업자가 보험가입자에게 지급하는 금액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«시범사업» : LegalTerm .farmInsurance :=
  ⟨"시범사업", "제2조제6호", "“시범사업”이란 농어업재해보험사업(이하 “재해보험사업”이라 한다)을 전국적으로 실시하기 전에 보험의 효용성 및 보험 실시 가능성 등을 검증하기 위하여 일정 기간 제한된 지역에서 실시하는 보험사업을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«농업재해보험심의회» : Institution .farmInsurance :=
  ⟨"농업재해보험심의회", "제3조제1항", .required, "농업재해보험 및 농업재해재보험에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 농업재해보험심의회(이하 이 조에서 “심의회”라 한다)를 둔다.\n1. 제2조의4 각 호의 사항\n2. 재해보험 목적물의 선정 및 확대에 관한 사항\n3. 기본계획의 수립ㆍ시행에 관한 사항\n4. 다른 법령에서 심의회의 심의사항으로 정하고 있는 사항"⟩

/-- 제3조제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .farmInsurance :=
  ⟨"분과위원회", "제3조제6항", .required, "심의회는 그 심의 사항을 검토ㆍ조정하고, 심의회의 심의를 보조하게 하기 위하여 심의회에 다음 각 호의 분과위원회를 둔다.\n1. 농작물재해보험분과위원회\n2. 임산물재해보험분과위원회\n3. 가축재해보험분과위원회\n4. 삭제\n5. 그 밖에 대통령령으로 정하는 바에 따라 두는 분과위원회"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제30조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 기본계획 및 시행계획의 수립ㆍ변경 중 ‘5년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의2제2항. 기본계획 및 시행계획의 수립ㆍ변경 중 각 호의 결합(모두). -/
abbrev allItems2s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제2조의2제3항. 기본계획 및 시행계획의 수립ㆍ변경 중 ‘매년’의 주기. -/
abbrev annual2s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제2조의2제5항. 기본계획 및 시행계획의 수립ㆍ변경 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation2s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조제2항. 농업재해보험심의회 중 ‘21명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 21

/-- 제3조제4항. 농업재해보험심의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제4항. 농업재해보험심의회 중 ‘1명 이상’. -/
abbrev bound3p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제5조제2항. 보험목적물 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제5항. 손해평가 등 중 ‘1회 이상’. -/
abbrev bound11p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조의4제3항. 손해평가사의 시험 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의5제1항. 손해평가사의 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의6제1항. 손해평가사의 감독 중 ‘1년 이내’. -/
abbrev bound11s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제1항. 보험가입촉진계획의 수립 중 ‘매년’의 주기. -/
abbrev annual28s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FarmInsurance
