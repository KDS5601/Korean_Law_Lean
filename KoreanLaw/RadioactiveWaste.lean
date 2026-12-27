import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방사성폐기물 관리법 -/

namespace KoreanLaw.RadioactiveWaste

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방사성폐기물» : LegalTerm .radioactiveWaste :=
  ⟨"방사성폐기물", "제2조제1호", "“방사성폐기물”이란 「원자력안전법」 제2조제18호에 따른 방사성폐기물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방사성폐기물 관리» : LegalTerm .radioactiveWaste :=
  ⟨"방사성폐기물 관리", "제2조제2호", "“방사성폐기물 관리”란 방사성폐기물을 발생시키는 자(이하 “방사성폐기물 발생자”로 한다)로부터 「원자력안전법」 제70조제2항에 따라 처분이 제한된 방사성폐기물을 인수하여 운반ㆍ저장ㆍ처리 및 처분하는 것과 이를 위한 모든 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방사성폐기물 관리시설» : LegalTerm .radioactiveWaste :=
  ⟨"방사성폐기물 관리시설", "제2조제3호", "“방사성폐기물 관리시설”이란 방사성폐기물 관리를 위한 시설과 그 부대시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처리» : LegalTerm .radioactiveWaste :=
  ⟨"처리", "제2조제4호", "“처리”란 방사성폐기물의 저장ㆍ처분ㆍ재활용 등을 위하여 방사성폐기물을 물리적ㆍ화학적 방법으로 다루는 것을 말한다. 다만, 「원자력안전법」 제2조제14호의 사용후핵연료처리는 제외한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«처분» : LegalTerm .radioactiveWaste :=
  ⟨"처분", "제2조제5호", "“처분”이란 방사성폐기물을 인간의 생활권으로부터 영구히 격리시키는 것을 말한다."⟩

/-- 제6조의2제2항. 설치 선언. -/
def «설치».«공론화위원회» : Institution .radioactiveWaste :=
  ⟨"공론화위원회", "제6조의2제2항", .optional, "기후에너지환경부장관은 공론화를 위하여 한시적으로 운영되는 공론화위원회(이하 이 조에서 “위원회”라 한다)를 설치할 수 있다. 이 경우 위원회의 기능 및 활동기한은 기후에너지환경부장관이 정한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«한국원자력환경공단» : Institution .radioactiveWaste :=
  ⟨"한국원자력환경공단", "제18조제1항", .required, "방사성폐기물 관리를 효율적으로 수행하기 위하여 한국원자력환경공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제2항. 제1항 검사계획 사전 고지와 긴급·목적 달성 불가 예외. -/
abbrev inspection (urgent purposeDefeated notified : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬purposeDefeated → notified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 방사성폐기물 관리 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 방사성폐기물 관리 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조의2제3항. 공론화 등 중 ‘15명 이내’. -/
abbrev bound6s2p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제1항. 방사성폐기물 관리 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 방사성폐기물 관리시설의 운영기준 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제14조제4항. 방사성폐기물의 관리비용 중 ‘매년’의 주기. -/
abbrev annual14p4 (years : Nat) : Prop :=
  years = 1

/-- 제15조제5항. 사용후핵연료관리부담금 중 ‘15일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조제1항. 원자력발전소 해체비용의 적립 등 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 원자력발전소 해체비용의 적립 등 중 ‘매년’의 주기. -/
abbrev annual17p2 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제25조제1항. 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 기금의 용도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제39조제2항. 벌칙 중 ‘7년 이상’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제39조제4항. 벌칙 중 ‘1년 이상’. -/
abbrev bound39p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제40조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제40조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조. 벌칙 중 ‘3년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조. 벌칙 중 ‘2년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.RadioactiveWaste
