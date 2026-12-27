import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경오염피해 배상책임 및 구제에 관한 법률 -/

namespace KoreanLaw.PollutionDamage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환경오염피해» : LegalTerm .pollutionDamage :=
  ⟨"환경오염피해", "제2조제1호", "\"환경오염피해\"란 시설의 설치ㆍ운영으로 인하여 발생되는 대기오염, 수질오염, 토양오염, 해양오염, 소음ㆍ진동, 그 밖에 대통령령으로 정하는 원인으로 인하여 다른 사람의 생명ㆍ신체(정신적 피해를 포함한다) 및 재산에 발생된 피해(동일한 원인에 의한 일련의 피해를 포함한다)를 말한다. 다만, 해당 사업자가 받은 피해와 해당 사업자의 종업원이 업무상 받은 피해는 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«시설» : LegalTerm .pollutionDamage :=
  ⟨"시설", "제2조제2호", "\"시설\"이란 이 법에 따른 배상책임과 신고의무 등이 적용되는 제3조의 시설로서 해당 시설의 설치ㆍ운영과 밀접한 관계가 있는 사업장, 창고, 토지에 정착된 설비, 그 밖에 장소 이동을 수반하는 기계ㆍ기구, 차량, 기술설비 및 부속설비를 포함한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .pollutionDamage :=
  ⟨"사업자", "제2조제3호", "\"사업자\"란 해당 시설에 대한 사실적 지배관계에 있는 시설의 소유자, 설치자 또는 운영자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환경책임보험» : LegalTerm .pollutionDamage :=
  ⟨"환경책임보험", "제2조제4호", "\"환경책임보험\"이란 사업자와 보험자가 환경오염피해가 발생한 경우 이 법에 따른 환경오염피해 배상책임을 보장하는 내용을 약정하는 보험을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보험자» : LegalTerm .pollutionDamage :=
  ⟨"보험자", "제2조제5호", "\"보험자\"란 환경책임보험의 약정에 따라 환경오염피해를 전보(塡補)하거나 배상의무의 이행을 담보하는 자로서 「보험업법」에 따른 보험회사를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보험가입자» : LegalTerm .pollutionDamage :=
  ⟨"보험가입자", "제2조제6호", "\"보험가입자\"란 환경책임보험에 가입한 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«운영기관» : LegalTerm .pollutionDamage :=
  ⟨"운영기관", "제2조제7호", "\"운영기관\"이란 제17조제2항에 따른 보장계약의 체결, 제44조제2항에 따라 위탁받은 구제계정운용 등을 위하여 기후에너지환경부령으로 정하는 기관을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«보장계약» : LegalTerm .pollutionDamage :=
  ⟨"보장계약", "제2조제8호", "\"보장계약\"이란 사업자와 운영기관이 환경오염피해 배상책임을 보장하기 위하여 체결하는 환경오염피해 배상 보장계약을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보장금» : LegalTerm .pollutionDamage :=
  ⟨"보장금", "제2조제9호", "\"보장금\"이란 제17조제2항에 따른 보장계약에 따라 운영기관이 해당 사업자에게 지급하는 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제17조제2항. 환경책임보험의 가입 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항제1호. 환경책임보험의 운영ㆍ관리 중 ‘1개월 이내’. -/
abbrev bound19p4i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조제1항. 환경오염피해 구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 환경오염피해 구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 구제급여의 신청 및 지급 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제4항. 구제급여의 신청 및 지급 중 ‘60일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제25조제5항. 구제급여의 신청 및 지급 중 ‘30일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제4항. 유족의 범위 및 순위 중 ‘2명 이상’. -/
abbrev bound27p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제27조제5항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 재심사청구의 제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제1항. 재심사청구에 대한 심리ㆍ결정 중 ‘30일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제1항. 행정처분 등 중 ‘6개월 이내’. -/
abbrev bound43p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PollutionDamage
