import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유네스코 활동에 관한 법률 -/

namespace KoreanLaw.Unesco

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«유네스코 활동» : LegalTerm .unesco :=
  ⟨"유네스코 활동", "제2조", "이 법에서 “유네스코 활동”이라 함은 국제연합교육과학문화기구(이하 “유네스코”라 한다)의 목적을 실현하기 위하여 행하는 다음 각 호의 활동을 말한다.\n1. 교육ㆍ과학ㆍ문화 등 관련 분야 국제협력의 증진과 정보 및 인적 교류\n2. 교육ㆍ과학ㆍ문화 등 관련 분야 연구 및 사업 지원\n3. 그 밖에 유네스코의 목적을 실현하기 위한 활동"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«유네스코한국위원회» : Institution .unesco :=
  ⟨"유네스코한국위원회", "제7조제1항", .required, "유네스코 헌장 제7조에 따라 대한민국에서의 유네스코 활동을 촉진하고, 유네스코와 대한민국 정부, 교육ㆍ과학ㆍ문화 등 관련 분야 전문기관ㆍ단체 간의 연계ㆍ협력을 원활하게 하기 위하여 유네스코한국위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«집행위원회» : Institution .unesco :=
  ⟨"집행위원회", "제18조제1항", .required, "총회의 심의를 돕고, 총회에서 위임한 사항과 총회에서 의결된 사항의 집행 등에 관한 사항을 심의ㆍ의결하기 위하여 위원회에 집행위원회를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .unesco :=
  ⟨"전문위원회", "제20조제1항", .optional, "위원회의 활동을 효율적으로 수행하기 위하여 총회의 의결을 거쳐 위원회에 위원으로 구성되는 분과위원회와 전문가로 구성되는 전문위원회를 둘 수 있다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«유네스코 아시아ㆍ태평양 국제이해교육원» : Institution .unesco :=
  ⟨"유네스코 아시아ㆍ태평양 국제이해교육원", "제25조제1항", .required, "아시아ㆍ태평양 지역에서 국제이해교육(國際理解敎育)을 증진시키기 위하여 유네스코 아시아ㆍ태평양 국제이해교육원(이하 “아태교육원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 총회의 운영 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 위원회의 구성 등 중 ‘60인 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 60

/-- 제10조제3항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제3항제1호. 위원회의 구성 등 중 ‘20인 이내’. -/
abbrev bound10p3i1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제3항제2호. 위원회의 구성 등 중 ‘20인 이내’. -/
abbrev bound10p3i2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제3항제3호. 위원회의 구성 등 중 ‘6인 이내’. -/
abbrev bound10p3i3 (people : Nat) : Prop :=
  people ≤ 6

/-- 제13조제3항. 위원의 결격 사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제7항. 감사 중 ‘3개월 이내’. -/
abbrev bound14p7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제9항. 감사 중 ‘매년’의 주기. -/
abbrev annual14p9 (years : Nat) : Prop :=
  years = 1

/-- 제15조제3항. 총회 중 ‘10인 이상’. -/
abbrev bound15p3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제15조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual15p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 총회의 운영 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes17p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제18조제3항. 집행위원회 중 ‘3개월 이내’. -/
abbrev bound18p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제5항. 집행위원회 중 ‘5인 이상’. -/
abbrev bound18p5 (people : Nat) : Prop :=
  people ≥ 5

/-- 제18조제5항. 집행위원회 중 ‘3개월마다’. -/
abbrev cycle18p5 (months : Nat) : Prop :=
  months = 3

end KoreanLaw.Unesco
