import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고준위 방사성폐기물 관리에 관한 특별법 -/

namespace KoreanLaw.HighLevelWaste

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고준위 방사성폐기물» : LegalTerm .highLevelWaste :=
  ⟨"고준위 방사성폐기물", "제2조제1호", "\"고준위 방사성폐기물\"이란 「원자력안전법」 제2조제18호에 따른 방사성폐기물 중 그 방사능 농도 및 열발생률이 「원자력안전위원회의 설치 및 운영에 관한 법률」 제3조에 따라 설치된 원자력안전위원회가 정하는 값 이상의 방사성폐기물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사용후핵연료» : LegalTerm .highLevelWaste :=
  ⟨"사용후핵연료", "제2조제2호", "\"사용후핵연료\"란 원자로의 연료로 사용된 핵연료물질 또는 그 밖의 방법으로 원자핵분열을 시킨 핵연료물질을 말한다. 다만, 「원자력안전법」 제36조의2에 따라 폐기하기로 결정한 사용후핵연료는 제1호에 따른 고준위 방사성폐기물로 본다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고준위 방사성폐기물 관리» : LegalTerm .highLevelWaste :=
  ⟨"고준위 방사성폐기물 관리", "제2조제3호", "\"고준위 방사성폐기물 관리\"란 고준위 방사성폐기물을 인수하여 저장 또는 처분하는 활동과 이에 수반되는 운반, 안전성 분석ㆍ평가 등의 모든 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«저장» : LegalTerm .highLevelWaste :=
  ⟨"저장", "제2조제4호", "\"저장\"이란 고준위 방사성폐기물 또는 사용후핵연료를 처분하기 전까지 일정 기간 보관하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«처분» : LegalTerm .highLevelWaste :=
  ⟨"처분", "제2조제5호", "\"처분\"이란 고준위 방사성폐기물을 인간의 생활권으로부터 영구히 격리시키는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«고준위 방사성폐기물 관리시설» : LegalTerm .highLevelWaste :=
  ⟨"고준위 방사성폐기물 관리시설", "제2조제6호", "\"고준위 방사성폐기물 관리시설\"이란 고준위 방사성폐기물 관리를 위한 시설로서 다음 각 목의 시설과 그 부속시설을 말한다.\n가. 고준위 방사성폐기물 중간저장시설: 고준위 방사성폐기물을 발생시키는 자로부터 인수ㆍ운반한 고준위 방사성폐기물을 처분하기 전까지 저장하기 위한 시설. 다만, 원자력발전소 부지 내 사용후핵연료 저장시설은 제외한다.\n나. 고준위 방사성폐기물 처분시설: 고준위 방사성폐기물을 발생시키는 자 또는 고준위 방사성폐기물 중간저장시설로부터 인수ㆍ운반한 고준위 방사성폐기물을 처분하는 시설\n다. 고준위 방사성폐기물 처분시설 부지 내 지하연구시설: 고준위 방사성폐기물 처분시설이 건설될 부지 내의 지하 환경에서 그 부지의 지질학적 특성 등 처분시설의 안전성과 관련된 요소의 성능을 연구ㆍ실증하는 시설"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«원자력발전소 부지 내 사용후핵연료 저장시설» : LegalTerm .highLevelWaste :=
  ⟨"원자력발전소 부지 내 사용후핵연료 저장시설", "제2조제7호", "\"원자력발전소 부지 내 사용후핵연료 저장시설\"이란 원자력발전소에서 발생한 사용후핵연료를 고준위 방사성폐기물 중간저장시설 또는 고준위 방사성폐기물 처분시설로 인도하기 전까지 원자력발전소 부지 내에서 저장하는 시설을 말한다. 다만, 「원자력안전법」 제20조제1항 전단에 따른 운영허가를 받아 설치하는 시설은 제외한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«연구용 지하연구시설» : LegalTerm .highLevelWaste :=
  ⟨"연구용 지하연구시설", "제2조제8호", "\"연구용 지하연구시설\"이란 고준위 방사성폐기물 처분시설의 부지를 선정하기 전에 건설하여 처분시설의 지질환경과 유사한 조건에서 처분시스템의 성능과 안전성을 연구하고, 필요한 기술개발 등을 수행하는 시설을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«고준위 방사성폐기물 관리위원회» : Institution .highLevelWaste :=
  ⟨"고준위 방사성폐기물 관리위원회", "제6조제1항", .required, "고준위 방사성폐기물 관리 및 관리시설 부지의 조사ㆍ선정 등에 필요한 업무를 독자적으로 수행하기 위하여 국무총리 소속으로 고준위 방사성폐기물 관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제8조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .highLevelWaste :=
  ⟨"전문위원회", "제8조제6항", .optional, "위원회는 제7조제1항 각 호의 사무에 대한 조사ㆍ연구를 위하여 전문적인 검토가 필요한 경우에는 분야별 전문위원회를 둘 수 있다."⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«공론화위원회» : Institution .highLevelWaste :=
  ⟨"공론화위원회", "제18조제2항", .optional, "위원회는 공론화를 위하여 한시적으로 운영되는 공론화위원회(이하 이 조에서 \"공론화위원회\"라 한다)를 설치할 수 있다. 이 경우 공론화위원회의 기능 및 활동기한은 위원회의 의결로 정한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«관리시설 유치지역 지원위원회» : Institution .highLevelWaste :=
  ⟨"관리시설 유치지역 지원위원회", "제24조제1항", .required, "제23조제2항에 따라 선정된 관리시설 부지의 유치지역과 그 주변지역으로서 대통령령으로 정하는 범위의 지역 및 부지적합성 기본조사 또는 심층조사를 실시한 지역(이하 \"관리시설유치지역등\"이라 한다)에 대한 지원에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 관리시설 유치지역 지원위원회(이하 \"지원위원회\"라 한다)를 둔다."⟩

/-- 제24조제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .highLevelWaste :=
  ⟨"실무위원회", "제24조제6항", .required, "지원위원회를 효율적으로 운영하기 위하여 지원위원회에 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 고준위 방사성폐기물 관리위원회 존속기간과 그 기간 내 정부의 중앙행정기관 변경 여부 검토·보고. -/
abbrev duration (reviewedCentralAgency reportedToStandingCommittee : Prop) (yearsFromEffect
    reportMonths : Nat) : Prop :=
  yearsFromEffect = 5 ∧ (reviewedCentralAgency ∧ reportedToStandingCommittee ∧ reportMonths ≤ 60)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 위원회의 회의 중 ‘2명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제2항. 위원회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes13p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제2항. 관계기관 등과의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 고준위 방사성폐기물 관리 기본계획 등 중 ‘5년마다’. -/
abbrev cycle17p2 (years : Nat) : Prop :=
  years = 5

/-- 제17조제3항. 고준위 방사성폐기물 관리 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems17p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제18조제3항. 공론화 등 중 ‘15명 이내’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제19조제1항. 고준위 방사성폐기물 관리 시행계획 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제3항. 부지적합성 조사계획 수립 중 각 호의 결합(모두). -/
abbrev allItems20p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제24조제2항. 관리시설 유치지역 지원위원회의 설치 중 ‘20명 이내’. -/
abbrev bound24p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제26조제3항. 관리시설 유치지역 지원계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems26p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제32조제3항. 관리시설의 운영기준 중 각 호의 결합(모두). -/
abbrev allItems32p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제33조제2항. 고준위 방사성폐기물 관리 기반 조성 중 ‘10년 이상’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제33조제2항. 고준위 방사성폐기물 관리 기반 조성 중 ‘5년마다’. -/
abbrev cycle33p2 (years : Nat) : Prop :=
  years = 5

/-- 제35조제3항. 전문인력 양성사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 부지내저장시설 주변지역의 지원 중 각 호의 결합(모두). -/
abbrev allItems37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제46조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제46조제2항. 벌칙 중 ‘7년 이상’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제46조제4항. 벌칙 중 ‘1년 이상’. -/
abbrev bound46p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제47조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.HighLevelWaste
