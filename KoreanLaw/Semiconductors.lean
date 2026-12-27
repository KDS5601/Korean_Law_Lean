import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 반도체산업 경쟁력 강화 및 지원에 관한 특별법 -/

namespace KoreanLaw.Semiconductors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«반도체산업» : LegalTerm .semiconductors :=
  ⟨"반도체산업", "제2조제1호", "“반도체산업”이란 다음 각 목의 어느 하나에 해당하는 산업을 말한다.\n가. 메모리반도체, 비메모리반도체(시스템반도체, 광개별소자 등 산업통상부장관이 고시하는 것을 말한다) 등을 설계 또는 제조하는 산업\n나. 외부업체가 설계한 반도체 설계자산을 위탁받아 제조ㆍ공급하는 산업\n다. 가목 및 나목의 산업에 필요한 설계ㆍ설계자산ㆍ소프트웨어ㆍ소재ㆍ부품ㆍ장비ㆍ패키징 등 공급망생태계에 해당하는 제품 및 서비스를 공급하는 산업\n라. 가목부터 다목까지의 산업에 필요한 연구ㆍ개발 등을 하는 산업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«반도체클러스터» : LegalTerm .semiconductors :=
  ⟨"반도체클러스터", "제2조제2호", "“반도체클러스터”란 반도체산업의 경쟁력 강화를 위한 혁신생태계를 조성하기 위하여 국내외 투자, 기술개발 및 설계ㆍ제조ㆍ공급ㆍ연구ㆍ판매ㆍ지원 등이 촉진되도록 관련 기관과 시설들이 모인 다음 각 목의 지역 중 제11조에 따라 지정된 곳을 말한다.\n가. 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지\n나. 「국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법」 제2조제3호에 따른 국가첨단전략산업 특화단지\n다. 그 밖에 반도체클러스터로 지정할 필요성이 인정되어 대통령령으로 정하는 지역"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«반도체산업경쟁력강화특별위원회» : Institution .semiconductors :=
  ⟨"반도체산업경쟁력강화특별위원회", "제9조제1항", .required, "반도체산업의 경쟁력 강화와 관련된 주요 정책 및 계획에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 반도체산업경쟁력강화특별위원회(이하 “위원회”라 한다)를 설치한다.\n1. 기본계획 및 실행계획의 수립ㆍ시행, 이행실적 점검 및 평가에 관한 사항\n2. 반도체산업의 발전을 위한 전력망ㆍ용수망ㆍ도로망 등 산업기반시설 설치 및 확충에 관한 사항\n3. 반도체산업의 경쟁력 강화에 필요한 관계 중앙행정기관 규제 일원화 및 인ㆍ허가 의제 확대 등 규제 개선에 관한 사항\n4. 반도체의 설계, 제조 및 공급 등을 위한 반도체산업의 혁신생태계 조성 및 지원에 관한 사항\n5. 반도체산업의 경쟁력 강화를 위한 절차 간소화, 관계 법령의 개선 권고, 특례 제공 및 고충 처리에 관한 사항\n6. 반도체클러스터의 조성ㆍ운영ㆍ지정ㆍ해제 및 지원에 관한 사항\n7. 반도체클러스터의 사업시행자에 대한 인ㆍ허가 등의 의제 및 신속처리 특례에 관한 사항\n8. 반도체클러스터 산업기반시설 설치에 대한 인ㆍ허가 등의 의제 및 신속처리 특례에 관한 사항\n9. 반도체클러스터 입주 기업ㆍ기관 지원에 관한 사항\n10. 관계 중앙행정기관 및 지방자치단체의 반도체산업 지원 특례에 관한 사항\n11. 그 밖에 반도체산업 경쟁력 강화와 관련하여 재정ㆍ행정 지원 등을 포함하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«특별위원회» : Institution .semiconductors :=
  ⟨"특별위원회", "제9조제4항", .optional, "위원회의 업무를 전문적으로 수행하기 위하여 필요한 경우 위원회의 위원 또는 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있으며, 반도체산업의 경쟁력 강화 정책과 관련한 특정한 현안 사항을 논의하기 위하여 필요한 경우 위원회의 위원 또는 외부 전문가로 구성되는 다음 각 호의 특별위원회를 둘 수 있다.\n1. 반도체산업 위기 대응 특별위원회\n2. 그 밖에 위원장이 필요하다고 인정하는 특별위원회"⟩

/-- 제9조제5항. 설치 선언. -/
def «설치».«반도체산업조정위원회» : Institution .semiconductors :=
  ⟨"반도체산업조정위원회", "제9조제5항", .required, "위원회에서 심의ㆍ의결하는 사항을 미리 검토ㆍ조정 및 협의하고 대통령령으로 정하는 기준에 따라 위원회로부터 위임된 사항을 다루기 위하여 위원회에 반도체산업조정위원회(이하 “조정위원회”라 한다)를 두며, 조정위원회의 위원장은 산업통상부차관이 된다."⟩

/-- 제9조제6항. 설치 선언. -/
def «설치».«소위원회» : Institution .semiconductors :=
  ⟨"소위원회", "제9조제6항", .optional, "조정위원회의 심의를 효율적으로 운영하기 위하여 소위원회를 둘 수 있다."⟩

/-- 제14조제3항. 설치 선언. -/
def «설치».«지원협의체» : Institution .semiconductors :=
  ⟨"지원협의체", "제14조제3항", .optional, "반도체클러스터의 조성ㆍ운영을 지원하기 위하여 관련 중앙행정기관, 지방자치단체, 반도체클러스터에 입주하는 기업ㆍ기관 등이 참여하는 지원협의체를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 반도체산업 경쟁력 강화 기본계획 수립. -/
abbrev basicPlan (governmentAdopts : Prop) (years : Nat) : Prop :=
  years = 5 ∧ governmentAdopts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 반도체산업 경쟁력 강화 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제6조제1항. 반도체산업 경쟁력 강화 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 반도체산업 경쟁력 강화 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 반도체산업의 현황조사 및 발전 전망 예측 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 반도체산업경쟁력강화특별위원회 중 ‘20명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제11조제5항. 반도체클러스터의 지정 중 각 호의 결합(모두). -/
abbrev allItems11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조제1항. 반도체클러스터 지정의 변경 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 반도체클러스터 육성시책 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제15조제2항. 반도체클러스터 입주 기업ㆍ기관 등 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제15조제8항. 반도체클러스터 입주 기업ㆍ기관 등 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제10항. 반도체클러스터 입주 기업ㆍ기관 등 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 규제 개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 규제 개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제23조제3항. 규제 개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound23p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제3항. 인ㆍ허가 등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제27조제3항. 인ㆍ허가 등의 신속처리 특례 중 ‘30일 이내’. -/
abbrev bound27p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제4항. 인ㆍ허가 등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound27p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제27조제4항. 인ㆍ허가 등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound27p4n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제40조. 다른 특별회계를 통한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Semiconductors
