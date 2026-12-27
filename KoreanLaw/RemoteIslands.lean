import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 울릉도ㆍ흑산도 등 국토외곽 먼섬 지원 특별법 -/

namespace KoreanLaw.RemoteIslands

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국토외곽 먼섬» : LegalTerm .remoteIslands :=
  ⟨"국토외곽 먼섬", "제2조", "이 법에서 “국토외곽 먼섬”이란 사람이 정주하는 섬으로서 다음 각 호의 섬을 말한다. 다만, 제주특별자치도 본도(本島)는 제외한다.\n1. 육지에서 50km 이상 떨어진 섬\n2. 「영해 및 접속수역법」 제2조제2항에 따른 직선 기선을 정하는 기점이 되는 섬\n3. 그 밖에 항로거리 등 섬 접근성을 고려하여 대통령령으로 정하는 섬"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국토외곽 먼섬 종합발전계획의 수립 및 변경. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국토외곽 먼섬 종합발전계획의 수립 및 변경 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국토외곽 먼섬 종합발전계획의 수립 및 변경 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

end KoreanLaw.RemoteIslands
