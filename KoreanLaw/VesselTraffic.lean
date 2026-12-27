import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박교통관제에 관한 법률 -/

namespace KoreanLaw.VesselTraffic

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박교통관제» : LegalTerm .vesselTraffic :=
  ⟨"선박교통관제", "제2조제1호", "\"선박교통관제\"란 선박교통의 안전을 증진하고 해양환경과 해양시설을 보호하기 위하여 선박의 위치를 탐지하고 선박과 통신할 수 있는 설비를 설치ㆍ운영함으로써 선박의 동정을 관찰하며 선박에 대하여 안전에 관한 정보 및 항만의 효율적 운영에 필요한 항만운영정보를 제공하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박교통관제구역» : LegalTerm .vesselTraffic :=
  ⟨"선박교통관제구역", "제2조제2호", "\"선박교통관제구역\"이란 선박교통관제를 시행하기 위하여 다음 각 목의 수역 내에서 해양경찰청장이 해양수산부장관과 협의하여 고시하는 수역을 말한다.\n가. 「영해 및 접속수역법」 제1조에 따른 영해(이하 \"영해\"라 한다)\n나. 「영해 및 접속수역법」 제3조에 따른 내수(해상항행선박이 항행을 계속할 수 없는 하천ㆍ호수ㆍ늪 등은 제외하며, 이하 \"내수\"라 한다)"⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«영해 밖 관제수역» : LegalTerm .vesselTraffic :=
  ⟨"영해 밖 관제수역", "제2조제2호의2", "\"영해 밖 관제수역\"이란 제3호에 따른 관제대상선박이 항행하는 영해와 영해 사이의 수역으로서 해양경찰청장이 해양수산부장관과 협의하여 고시하는 수역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관제대상선박» : LegalTerm .vesselTraffic :=
  ⟨"관제대상선박", "제2조제3호", "\"관제대상선박\"이란 「선박법」 제1조의2제1항에 따른 선박(같은 항 제3호에 따른 부선은 제외한다) 중에서 선박교통관제 실시 대상이 되는 다음 각 목의 어느 하나에 해당하는 선박을 말한다.\n가. 국제항해에 취항하는 선박\n나. 총톤수 300톤 이상의 선박. 다만, 「어선법」 제2조제1호에 따른 어선 중 국내항 사이만을 항행하는 내항어선은 제외한다.\n다. 「해상교통안전법」 제2조제4호에 따른 위험화물운반선\n라. 그 밖에 해양경찰청장이 선박교통의 안전 등을 위하여 관찰확인 등이 필요하다고 인정하여 고시하는 선박"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선박교통관제사» : LegalTerm .vesselTraffic :=
  ⟨"선박교통관제사", "제2조제4호", "\"선박교통관제사\"란 해양수산부령으로 정하는 자격을 갖추고 선박교통관제를 시행하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양사고» : LegalTerm .vesselTraffic :=
  ⟨"해양사고", "제2조제5호", "\"해양사고\"란 「해양사고의 조사 및 심판에 관한 법률」 제2조제1호에 따른 해양사고를 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«한국선박교통관제협회» : Institution .vesselTraffic :=
  ⟨"한국선박교통관제협회", "제24조제1항", .optional, "선박교통관제에 대한 연구ㆍ개발 및 교육훈련 등 해양경찰청장 등의 행정기관이 위탁하는 업무의 수행을 위하여 한국선박교통관제협회(이하 \"관제협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조. 선박교통관제사의 부령상 관제절차 준수와 명백한 사고위험 우려 판단 시 이탈 허용. -/
abbrev procedures (onDuty clearAccidentRisk followed mayDepart : Prop) : Prop :=
  (onDuty ∧ ¬clearAccidentRisk → followed) ∧ (onDuty ∧ clearAccidentRisk → mayDepart)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application7 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제8조제3항. 선박교통관제 기본계획 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제1항. 선박교통관제 시행계획 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제5항. 전문교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조. 벌칙 중 ‘1년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제27조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.VesselTraffic
