import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 백두대간 보호에 관한 법률 -/

namespace KoreanLaw.Mountains

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«백두대간» : LegalTerm .mountains :=
  ⟨"백두대간", "제2조제1호", "“백두대간”이란 백두산에서 시작하여 금강산, 설악산, 태백산, 소백산을 거쳐 지리산으로 이어지는 큰 산줄기를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«정맥» : LegalTerm .mountains :=
  ⟨"정맥", "제2조제1호의2", "“정맥”이란 백두대간에서 분기하여 주요하천의 분수계(分水界)를 이루는 대통령령으로 정하는 산줄기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«백두대간보호지역» : LegalTerm .mountains :=
  ⟨"백두대간보호지역", "제2조제2호", "“백두대간보호지역”이란 백두대간 중 특별히 보호할 필요가 있다고 인정되어 제6조에 따라 산림청장이 지정ㆍ고시하는 지역을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«정책협의체» : Institution .mountains :=
  ⟨"정책협의체", "제12조제1항", .optional, "산림청장은 백두대간의 관리에 필요한 협력 증진을 위하여 관계 행정기관, 지역주민, 전문가 등이 참여하는 광역 또는 지역단위 정책협의체를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 백두대간보호지역 지정 원칙과 기준 변경이 허용되는 사유와 협의. -/
abbrev amendment (conditionsChanged inevitable consultedForestService : Prop) : Prop :=
  conditionsChanged ∧ inevitable ∧ consultedForestService

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 백두대간보호 기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 10

/-- 제4조제4항. 백두대간보호 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 보호지역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 item8 item8s2 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10

/-- 제7조제2항. 보호지역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제10조의2제1항. 토지등의 매수청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제17조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제17조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제18조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare18 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Mountains
