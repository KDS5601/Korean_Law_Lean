import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 송유관 안전관리법 -/

namespace KoreanLaw.OilPipelines

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석유» : LegalTerm .oilPipelines :=
  ⟨"석유", "제2조제1호", "“석유”란 「석유 및 석유대체연료 사업법」 제2조제1호에 따른 석유 중 천연가스(액화한 것을 포함한다) 및 석유가스(액화한 것을 포함한다)를 제외한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«송유관» : LegalTerm .oilPipelines :=
  ⟨"송유관", "제2조제2호", "“송유관”이란 석유를 수송하는 배관 및 공작물로서 대통령령으로 정하는 시설을 제외한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«송유관설치자» : LegalTerm .oilPipelines :=
  ⟨"송유관설치자", "제2조제3호", "“송유관설치자”란 제3조에 따라 공사계획의 인가를 받아 송유관을 설치하여 운영하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«송유관관리자» : LegalTerm .oilPipelines :=
  ⟨"송유관관리자", "제2조제4호", "“송유관관리자”란 송유관설치자로부터 송유관의 관리를 위탁받아 이를 운영하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .oilPipelines :=
  ⟨"정밀안전진단", "제2조제5호", "“정밀안전진단”이란 송유관 안전관리 전문기관이 송유관 사고를 방지하기 위하여 장비와 기술을 이용하여 송유관의 잠재된 위험요소와 원인을 찾아내는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 송유관설치자의 공사계획 변경인가와 부령상 경미한 변경 신고. -/
abbrev change (changing minor approved reported : Prop) : Prop :=
  (changing ∧ ¬minor → approved) ∧ (changing ∧ minor → reported)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제4항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제13조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제13조제3항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound13p3 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제13조제4항. 벌칙 중 ‘5년 이상’. -/
abbrev bound13p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제13조제5항. 벌칙 중 ‘10년 이하’. -/
abbrev bound13p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제13조제5항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount13p5 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제13조의2제1항. 벌칙 중 ‘2년 이상 10년 이하’. -/
abbrev bound13s2p1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제13조의2제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount13s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제13조의3. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound13s3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제13조의3. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount13s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조. 벌칙 중 ‘3년 이하’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조. 벌칙 중 ‘1년 이하’. -/
abbrev bound15 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OilPipelines
