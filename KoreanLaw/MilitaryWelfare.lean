import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인복지기본법 -/

namespace KoreanLaw.MilitaryWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군인» : LegalTerm .militaryWelfare :=
  ⟨"군인", "제2조제1호", "\"군인\"이란 현역으로서 「군인사법」 제2조제1호에 따른 장교ㆍ준사관ㆍ부사관 및 병을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군인가족» : LegalTerm .militaryWelfare :=
  ⟨"군인가족", "제2조제2호", "\"군인가족\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 배우자\n나. 본인 및 배우자의 직계존속\n다. 본인 및 배우자의 직계비속"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«복지시설» : LegalTerm .militaryWelfare :=
  ⟨"복지시설", "제2조제3호", "\"복지시설\" 이란 군인의 복지를 증진하기 위하여 국방부장관이 운영하는 다음 각 목의 시설을 말한다.\n가. 군인 자녀 기숙사\n나. 군 매점, 영내 주유소\n다. 복지회관, 휴양소 및 콘도미니엄\n라. 그 밖에 군인의 복지 증진에 필요하다고 인정하여 국방부장관이 지정하는 시설\n마. 가목부터 라목까지에 따른 시설에 부수되는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«체육시설» : LegalTerm .militaryWelfare :=
  ⟨"체육시설", "제2조제4호", "\"체육시설\"이란 군인의 체력을 유지ㆍ향상시키기 위하여 설치된 시설(군 골프장을 포함한다)을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«군인복지위원회» : Institution .militaryWelfare :=
  ⟨"군인복지위원회", "제8조제1항", .required, "군인에 대한 복지정책의 수립 및 그 시행 등에 관한 사항을 심의하기 위하여 국방부에 군인복지위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가의 책무. -/
abbrev conditions (state conditionsForService conditionsForStableLifeAfterDischarge : Prop) : Prop :=
  state → conditionsForService ∧ conditionsForStableLifeAfterDischarge

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (militaryWelfareMatter otherLawGoverns thisActApplies : Prop) : Prop :=
  militaryWelfareMatter ∧ ¬ otherLawGoverns → thisActApplies

/-- 제6조제1항. 군인복지기본계획의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제6조제2항. 군인복지기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제1항. 실태조사 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 군인복지위원회 중 수치 기준 ‘10인 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 10

/-- 제9조제1항. 군 숙소 지원 등 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 군 숙소 관리 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev items9s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항. 군 숙소 관리 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev items9s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 주택의 우선공급 등 중 수치 기준 ‘10년 이상’. -/
abbrev bound10p1 (years : Nat) : Prop := 10 ≤ years

/-- 제11조제3항. 보육 및 교육 지원 중 각 호의 결합(어느 하나). -/
abbrev items11p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.MilitaryWelfare
