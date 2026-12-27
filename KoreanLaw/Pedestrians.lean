import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보행안전 및 편의증진에 관한 법률 -/

namespace KoreanLaw.Pedestrians

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보행자길» : LegalTerm .pedestrians :=
  ⟨"보행자길", "제2조제1호", "“보행자길”이란 보행자(유모차 및 행정안전부와 국토교통부의 공동부령으로 정하는 보행보조용 의자차를 포함한다. 이하 같다)의 통행을 위한 장소로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「도로교통법」 제2조제10호에 따른 보도\n나. 「도로교통법」 제2조제11호에 따른 길가장자리구역\n다. 「도로교통법」 제2조제12호에 따른 횡단보도(이하 “횡단보도”라 한다)\n라. 「도로교통법」 제2조제31호에 따른 보행자전용도로\n마. 「자연공원법」 제2조제5호에 따른 공원구역 및 「도시공원 및 녹지 등에 관한 법률」 제2조제3호에 따른 도시공원 안에서 보행자의 통행에 제공되는 장소\n바. 「항만법」 제2조제5호라목에 따른 항만친수시설 중 보행자의 통행에 제공되는 장소\n사. 지하보도, 육교, 그 밖의 도로횡단시설\n아. 그 밖에 통학로, 탐방로, 산책로, 등산로, 숲체험코스, 골목길 등 불특정 다수의 보행자가 통행할 수 있도록 공개된 장소"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보행환경» : LegalTerm .pedestrians :=
  ⟨"보행환경", "제2조제2호", "“보행환경”이란 보행자가 통행하면서 접하게 되는 물리적ㆍ생태적ㆍ역사적ㆍ문화적 요소와 보행자의 안전하고 쾌적한 통행에 영향을 미치는 모든 요소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보행자우선도로» : LegalTerm .pedestrians :=
  ⟨"보행자우선도로", "제2조제3호", "“보행자우선도로”란 차도와 보도가 분리되지 아니한 도로로서 보행자의 안전과 편의를 보장하기 위하여 보행자 통행이 차마(「도로교통법」 제2조제17호에 따른 차마를 말한다. 이하 같다) 통행에 우선하도록 지정한 도로를 말한다."⟩

/-- 제8조의2제1항. 설치 선언. -/
def «설치».«중앙보행안전편의증진위원회» : Institution .pedestrians :=
  ⟨"중앙보행안전편의증진위원회", "제8조의2제1항", .required, "보행안전 및 편의증진에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 행정안전부에 중앙보행안전편의증진위원회(이하 “중앙위원회”라 한다)를 둔다.\n1. 기본계획에 관한 사항\n2. 보행정책 및 편의증진에 관한 주요 정책 수립 및 조정에 관한 사항\n3. 그 밖에 보행안전 및 편의증진에 관련된 사항으로서 위원장이 부의하는 사항"⟩

/-- 제8조의2제2항. 설치 선언. -/
def «설치».«실무위원회» : Institution .pedestrians :=
  ⟨"실무위원회", "제8조의2제2항", .optional, "중앙위원회를 효율적으로 지원하기 위하여 필요한 경우에는 실무위원회를 둘 수 있다."⟩

/-- 제8조의3제1항. 설치 선언. -/
def «설치».«지역보행안전편의증진위원회» : Institution .pedestrians :=
  ⟨"지역보행안전편의증진위원회", "제8조의3제1항", .qualified, "지역별 보행안전 및 편의증진에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 특별시장등의 소속으로 지역보행안전편의증진위원회(이하 “지역위원회”라 한다)를 둔다. 다만, 지방자치단체에 지역위원회와 성격과 기능이 유사한 위원회가 설치되어 있는 경우 해당 지방자치단체의 조례로 정하는 바에 따라 그 위원회가 지역위원회의 기능을 대신할 수 있다.\n1. 지역계획에 관한 사항\n2. 보행안전 및 편의증진에 관한 지역 주요 정책의 수립 및 조정에 관한 사항\n3. 그 밖에 보행안전 및 편의증진에 관련된 사항으로서 위원장이 부의하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제4항. 보행환경이 부적절한 경우 보행자에게 불리한 책임 부과 또는 법 적용ㆍ해석 제한. -/
abbrev protection (safeEnvironment specialCircumstance adverseLiability adverseApplication
    adverseInterpretation : Prop) : Prop :=
  ¬safeEnvironment ∧ ¬specialCircumstance →
    ¬adverseLiability ∧ ¬adverseApplication ∧ ¬adverseInterpretation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 보행안전 및 편의증진 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 국가보행안전 및 편의증진 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 국가보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제4항. 국가보행안전 및 편의증진 기본계획의 수립 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의2제1항. 지역보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 지역보행안전 및 편의증진 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제2항. 지역보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조의2제4항. 지역보행안전 및 편의증진 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 연차별 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 연차별 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 보행환경개선사업의 시행 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제12조제1항. 보행환경개선지구의 관리 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 불법시설물의 우선 정비 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 보행자전용길 등의 관리 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 개발사업 등의 시행 시 보행환경 검토 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제2항. 보행안전지수의 산정 및 공표 중 ‘매년’의 주기. -/
abbrev annual26s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.Pedestrians
