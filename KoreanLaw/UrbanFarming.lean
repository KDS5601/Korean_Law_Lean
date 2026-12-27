import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시농업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.UrbanFarming

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도시농업» : LegalTerm .urbanFarming :=
  ⟨"도시농업", "제2조제1호", "\"도시농업\"이란 도시지역에 있는 토지, 건축물 또는 다양한 생활공간을 활용한 다음 각 목의 어느 하나에 해당하는 행위로서 대통령령으로 정하는 행위를 말한다.\n가. 농작물을 경작 또는 재배하는 행위\n나. 수목 또는 화초를 재배하는 행위\n다. 「곤충산업의 육성 및 지원에 관한 법률」 제2조제1호의 곤충을 사육(양봉을 포함한다)하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시지역» : LegalTerm .urbanFarming :=
  ⟨"도시지역", "제2조제2호", "\"도시지역\"이란 「국토의 계획 및 이용에 관한 법률」 제6조에 따른 도시지역 및 관리지역 중 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도시농업인» : LegalTerm .urbanFarming :=
  ⟨"도시농업인", "제2조제3호", "\"도시농업인\"이란 도시농업을 직접 하는 사람 또는 도시농업에 관련되는 일을 하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도시농업관리사» : LegalTerm .urbanFarming :=
  ⟨"도시농업관리사", "제2조제4호", "\"도시농업관리사\"란 도시민의 도시농업에 대한 이해를 높일 수 있도록 도시농업 관련 해설, 교육, 지도 및 기술보급을 하는 사람으로서 제11조의2제1항에 따라 도시농업관리사 자격을 취득한 사람을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«도시농업협의회» : Institution .urbanFarming :=
  ⟨"도시농업협의회", "제7조제1항", .required, "도시농업의 육성 및 지원에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 도시농업협의회(이하 \"협의회\"라 한다)를 둔다.\n1. 종합계획의 수립 및 변경\n2. 제6조제2항에 따른 시행계획의 추진실적 평가\n3. 제12조에 따른 도시농업 관련 연구 및 기술개발\n4. 제20조에 따른 도시농업종합정보시스템의 구축 및 운영\n5. 그 밖에 도시농업의 육성 및 지원에 관한 사항으로서 농림축산식품부장관이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제5항. 종합계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 도시농업협의회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제3항. 도시농업협의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제4항. 도시농업지원센터의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제10조제4항제4호. 도시농업지원센터의 설치 등 중 ‘1년 이상’. -/
abbrev bound10p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제11조제3항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound11p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조의2제1항. 도시농업관리사 중 각 호의 결합(모두). -/
abbrev allItems11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조의3. 도시농업관리사의 자격 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2제1항. 도시농업의 날 중 ‘매년’의 주기. -/
abbrev annual21s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound23s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.UrbanFarming
