import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스포츠산업 진흥법 -/

namespace KoreanLaw.SportsIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«스포츠» : LegalTerm .sportsIndustry :=
  ⟨"스포츠", "제2조제1호", "\"스포츠\"란 건강한 신체를 기르고 건전한 정신을 함양하며 질 높은 삶을 위하여 자발적으로 행하는 신체활동을 기반으로 하는 사회문화적 행태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«스포츠산업» : LegalTerm .sportsIndustry :=
  ⟨"스포츠산업", "제2조제2호", "\"스포츠산업\"이란 스포츠와 관련된 재화와 서비스를 통하여 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«스포츠산업진흥시설» : LegalTerm .sportsIndustry :=
  ⟨"스포츠산업진흥시설", "제2조제3호", "\"스포츠산업진흥시설\"이란 스포츠산업 관련 사업자와 그 지원시설 등을 집단적으로 유치하기 위하여 제11조제1항에 따라 지정된 시설물을 말한다."⟩

/-- 제20조. 설치 선언. -/
def «설치».«사업자단체» : Institution .sportsIndustry :=
  ⟨"사업자단체", "제20조", .optional, "스포츠산업 사업자는 스포츠산업의 진흥과 상호 협력증진 등을 위하여 대통령령으로 정하는 바에 따라 문화체육관광부장관의 인가를 받아 업종별로 사업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 문화체육관광부장관의 스포츠산업 진흥기본계획 주기와 분야별·기간별 세부시행계획. -/
abbrev promotion (adopted implemented plansByFieldAndPeriod plansExecuted : Prop) (intervalYears :
    Nat) : Prop :=
  adopted ∧ implemented ∧ intervalYears = 5 ∧ plansByFieldAndPeriod ∧ plansExecuted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제5항. 기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2. 연차 보고 중 ‘매년’의 주기. -/
abbrev annual5s2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항제2호. 스포츠산업진흥시설의 지정 등 중 ‘100분의 30 이상’. -/
abbrev ratio11p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제14조제1항. 스포츠산업지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 프로스포츠의 육성 중 ‘25년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 25

/-- 제17조제4항. 프로스포츠의 육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.SportsIndustry
