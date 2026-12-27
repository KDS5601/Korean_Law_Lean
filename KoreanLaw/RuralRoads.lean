import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌도로 정비법 -/

namespace KoreanLaw.RuralRoads

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«농어촌도로» : LegalTerm .ruralRoads :=
  ⟨"농어촌도로", "제2조제1항", "이 법에서 “농어촌도로”란 「도로법」에 규정되지 아니한 도로(읍 또는 면 지역의 도로만 해당한다)로서 농어촌지역 주민의 교통 편익과 생산ㆍ유통활동 등에 공용(共用)되는 공로(公路) 중 제4조 및 제6조에 따라 고시된 도로를 말한다."⟩

/-- 제3조제1호. 정의 선언. -/
def «정의».«도로망» : LegalTerm .ruralRoads :=
  ⟨"도로망", "제3조제1호", "“도로망”이란 읍 또는 면 단위별로 구성된 도로체계를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«도로 부속물» : LegalTerm .ruralRoads :=
  ⟨"도로 부속물", "제3조제2호", "“도로 부속물”이란 도로 관리에 필요한 시설 또는 인공구조물로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 도로원표(道路元標), 이정표 및 교통ㆍ도로 표지\n나. 도로의 방호울타리, 가로수 또는 가로등으로서 군수(도농복합형태의 시의 시장, 특별자치시장 및 특별자치도지사를 포함한다. 이하 같다)가 설치한 것\n다. 도로에 맞닿은 주차장 및 도로 수선용 재료 적치장(積置場)으로서 군수가 설치한 것\n라. 그 밖에 대통령령으로 정한 것"⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«타 인공구조물» : LegalTerm .ruralRoads :=
  ⟨"타 인공구조물", "제3조제3호", "“타(他) 인공구조물”이란 다음 각 목의 어느 하나에 해당하는 것으로서 도로와 그 효용을 겸하는 인공구조물을 말한다.\n가. 둑\n나. 호안(護岸)\n다. 철도 또는 궤도용(軌道用) 다리\n라. 횡단보도(지하통로를 포함한다)\n마. 육교 등"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«도로의 정비» : LegalTerm .ruralRoads :=
  ⟨"도로의 정비", "제3조제4호", "“도로의 정비”란 도로의 개설, 확장, 포장 및 유지ㆍ관리를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조의2제2항. 권리 또는 의무의 승계사유 발생일부터 군수에 대한 신고기한. -/
abbrev succession (rights duties reportedToCounty : Prop) (months : Nat) : Prop :=
  rights ∨ duties → reportedToCounty ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 도로기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제1항. 도로정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 도로정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제1항. 도로사업계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제2항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제18조의2제2항. 권리ㆍ의무의 승계 등 중 ‘3개월 이내’. -/
abbrev bound18s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조의2. 점용료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제25조. 법령 위반자 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제4항. 공용 부담으로 인한 손실 보상 중 ‘30일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound31 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.RuralRoads
