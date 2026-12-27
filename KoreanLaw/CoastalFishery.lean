import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연근해어업의 구조개선 및 지원에 관한 법률 -/

namespace KoreanLaw.CoastalFishery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연근해어업» : LegalTerm .coastalFishery :=
  ⟨"연근해어업", "제2조제1호", "“연근해어업”이란 「수산업법」 제7조에 따른 정치망어업과 같은 법 제41조에 따른 근해어업, 연안어업 및 구획어업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어업구조개선» : LegalTerm .coastalFishery :=
  ⟨"어업구조개선", "제2조제2호", "“어업구조개선”이란 수산자원을 조성ㆍ보호하고 연근해어업의 경쟁력 강화 및 외국과의 어업협정 이행의 지연 등으로 상대국 수역에 입어가 제한되거나 금지되는 어업의 경쟁력 약화 방지를 위하여 어선ㆍ어구(漁具)의 감척(減隻)을 추진하고, 어업의 종류를 통합 또는 변경하거나 어구의 사용량 또는 규모를 조정하는 등 어업선진화를 위한 일련의 조치를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어업자» : LegalTerm .coastalFishery :=
  ⟨"어업자", "제2조제3호", "“어업자”란 연근해어업을 경영하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어업종사자» : LegalTerm .coastalFishery :=
  ⟨"어업종사자", "제2조제4호", "“어업종사자”란 어업자를 위하여 수산동식물을 포획ㆍ채취하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제3항. 선진화시행계획 수립 절차의 준용. -/
abbrev procedure (implementationPlan articleSixParagraphsFourToEight : Prop) : Prop :=
  implementationPlan → articleSixParagraphsFourToEight

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 어업실태조사 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 어업구조개선 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 어업구조개선 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제4항. 어업구조개선 기본계획 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 어선ㆍ어구 감척시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제8항. 어선ㆍ어구 감척시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p8 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 어업선진화시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조제1항. 감척 대상 어업의 직권지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 매입한 어선ㆍ어구의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항제3호. 지원금의 환수 중 ‘3년 이내’. -/
abbrev bound20p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.CoastalFishery
