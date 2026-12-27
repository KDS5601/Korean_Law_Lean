import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 에너지산업융복합단지의 지정 및 육성에 관한 특별법 -/

namespace KoreanLaw.EnergyClusters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«에너지산업융복합단지» : LegalTerm .energyClusters :=
  ⟨"에너지산업융복합단지", "제2조제1호", "“에너지산업융복합단지”란 에너지산업과 에너지연관산업의 집적 및 융복합을 촉진하기 위하여 조성된 지역으로서 제8조제1항에 따라 지정된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«에너지산업» : LegalTerm .energyClusters :=
  ⟨"에너지산업", "제2조제2호", "“에너지산업”이란 「에너지법」 제2조에 따른 에너지 및 신ㆍ재생에너지를 생산ㆍ공급ㆍ이용하는 것과 관련된 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«에너지연관산업» : LegalTerm .energyClusters :=
  ⟨"에너지연관산업", "제2조제3호", "“에너지연관산업”이란 에너지산업과 전ㆍ후방산업 연관효과가 크거나 융복합화를 통한 고도화의 가능성이 높은 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«에너지중점산업» : LegalTerm .energyClusters :=
  ⟨"에너지중점산업", "제2조제4호", "“에너지중점산업”이란 에너지산업융복합단지에서 중점적으로 육성하려는 에너지산업 및 에너지연관산업으로서 제13조제1항에 따라 지정된 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«에너지특화기업» : LegalTerm .energyClusters :=
  ⟨"에너지특화기업", "제2조제5호", "“에너지특화기업”이란 에너지중점산업과 관련하여 제14조에 따라 지정된 기업을 말한다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«에너지산업융복합단지 운영위원회» : Institution .energyClusters :=
  ⟨"에너지산업융복합단지 운영위원회", "제10조의2제1항", .required, "에너지산업융복합단지의 효율적 관리ㆍ운영을 지원하기 위하여 에너지산업융복합단지에 에너지산업융복합단지 운영위원회(이하 “운영위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 에너지산업융복합단지기본계획의 수립 및 변경 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 에너지산업융복합단지기본계획의 수립 및 변경 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제6항. 에너지산업융복합단지의 조성계획 수립과 지정 중 ‘14일 이상’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제1항. 에너지산업융복합단지 조성계획의 내용과 변경 중 각 호의 결합(모두). -/
abbrev allItems10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제10조의2제3항. 에너지산업융복합단지 운영위원회 중 ‘15명 이내’. -/
abbrev bound10s2p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조의2제3항. 에너지산업융복합단지 운영위원회 중 ‘20명 이내’. -/
abbrev bound10s2p3n2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제11조제1항. 에너지산업융복합단지의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2. 에너지특화기업 관련 제품 등에 대한 우선구매 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 전문인력의 양성 등 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

end KoreanLaw.EnergyClusters
