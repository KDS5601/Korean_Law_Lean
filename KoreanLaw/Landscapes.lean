import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경관법 -/

namespace KoreanLaw.Landscapes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경관» : LegalTerm .landscapes :=
  ⟨"경관", "제2조제1호", "“경관”(景觀)이란 자연, 인공 요소 및 주민의 생활상(生活相) 등으로 이루어진 일단(一團)의 지역환경적 특징을 나타내는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .landscapes :=
  ⟨"건축물", "제2조제2호", "“건축물”이란 「건축법」 제2조제1항제2호에 따른 건축물을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«경관사업추진협의체» : Institution .landscapes :=
  ⟨"경관사업추진협의체", "제17조제1항", .optional, "중앙행정기관의 장 또는 시ㆍ도지사등은 경관사업을 원활하게 추진하기 위하여 필요한 경우 지역주민, 시민단체, 관계 전문가 등으로 구성된 경관사업추진협의체를 설치할 수 있다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«경관위원회» : Institution .landscapes :=
  ⟨"경관위원회", "제29조제1항", .qualified, "경관과 관련된 사항에 대한 심의 또는 자문을 위하여 국토교통부장관 또는 시ㆍ도지사등 소속으로 경관위원회를 둔다. 다만, 경관위원회를 설치ㆍ운영하기 어려운 경우에는 대통령령으로 정하는 경관과 관련된 위원회가 그 기능을 수행할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 협의 요청 수령 후 의견 제출과 기간 내 미제출에 따른 협의 간주. -/
abbrev consultation (specialReason submittedInThirtyDays deemed : Prop) : Prop :=
  (¬specialReason → submittedInThirtyDays) ∧ (¬submittedInThirtyDays → deemed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 경관정책기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 경관정책기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제5항. 경관정책기본계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제1항. 경관계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제11조제3항. 공청회 및 지방의회의 의견청취 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 경관계획의 수립절차 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조. 경관계획의 정비 중 ‘5년마다’. -/
abbrev cycle15 (years : Nat) : Prop :=
  years = 5

/-- 제26조제3항. 사회기반시설 사업의 경관 심의 중 ‘15일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제28조제1항. 건축물의 경관 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.Landscapes
