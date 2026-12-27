import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공항소음 방지 및 소음대책지역 지원에 관한 법률 -/

namespace KoreanLaw.AirportNoise

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공항소음» : LegalTerm .airportNoise :=
  ⟨"공항소음", "제2조제1호", "\"공항소음\"이란 공항에 이륙ㆍ착륙하는 항공기로부터 발생하는 소음을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소음대책지역» : LegalTerm .airportNoise :=
  ⟨"소음대책지역", "제2조제2호", "\"소음대책지역\"이란 공항소음피해가 있는 지역으로서 공항소음대책사업과 주민지원사업 등을 추진하기 위하여 국토교통부장관이 제5조제1항에 따라 지정ㆍ고시한 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .airportNoise :=
  ⟨"항공기", "제2조제3호", "\"항공기\"란 「항공안전법」 제2조제1호에 따른 항공기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공항» : LegalTerm .airportNoise :=
  ⟨"공항", "제2조제4호", "\"공항\"이란 「공항시설법」 제2조제3호에 따른 공항과 공항개발사업시행자가 새로이 건설하는 공항을 말한다. 다만, 「군사기지 및 군사시설 보호법」 제2조제4호가목부터 다목까지의 규정에 따른 항공작전기지를 겸하는 공항은 제외하되, 부산광역시 강서구에 있는 공항은 포함한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공항시설관리자» : LegalTerm .airportNoise :=
  ⟨"공항시설관리자", "제2조제5호", "\"공항시설관리자\"란 「공항시설법」 제2조제7호에 따른 공항시설을 관리하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공항개발사업시행자» : LegalTerm .airportNoise :=
  ⟨"공항개발사업시행자", "제2조제6호", "\"공항개발사업시행자\"란 「공항시설법」 제2조제9호에 따른 공항개발사업을 시행하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공항소음대책사업» : LegalTerm .airportNoise :=
  ⟨"공항소음대책사업", "제2조제7호", "\"공항소음대책사업\"이란 공항소음을 줄이고 쾌적한 생활환경을 조성하기 위하여 시행하는 사업으로 제8조제1항제1호부터 제4호까지, 제6호 및 제7호의 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주민지원사업» : LegalTerm .airportNoise :=
  ⟨"주민지원사업", "제2조제8호", "\"주민지원사업\"이란 소음대책지역 주민들의 복지증진 및 소득증대를 위하여 시행하는 사업으로서 제19조제1항에 해당하는 사업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«소음영향도» : LegalTerm .airportNoise :=
  ⟨"소음영향도", "제2조제9호", "\"소음영향도\"란 항공기로부터 발생되는 소음도에 운항횟수, 운항시간대 등을 고려하여 국토교통부령으로 정하는 산정방법에 따라 산정한 값을 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«공항소음대책위원회» : Institution .airportNoise :=
  ⟨"공항소음대책위원회", "제22조제1항", .required, "시설관리자 또는 사업시행자는 다음 각 호의 사항을 심의하기 위하여 소음대책지역으로 지정ㆍ고시된 공항별로 공항소음대책위원회(이하 \"소음대책위원회\"라 한다)를 둔다.\n1. 공항소음대책사업 및 주민지원사업의 추진계획에 관한 사항\n2. 공항소음대책사업과 주민지원사업의 시행방법 및 우선순위에 관한 사항\n3. 공항소음대책사업과 주민지원사업의 시행 결과 및 개선에 관한 사항\n4. 그 밖에 공항소음대책사업 및 주민지원사업의 시행에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제2항. 제1항 검사계획 사전 고지 기한과 긴급·목적 달성 불가 예외. -/
abbrev inspection (urgent purposeDefeated notified : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬purposeDefeated → notified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제6항. 소음대책지역의 지정ㆍ고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 공항소음 방지 및 주민지원에 관한 중기계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 공항소음 방지 및 주민지원에 관한 중기계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제3항. 공항소음대책사업의 계획수립 등 중 ‘5년 이내’. -/
abbrev bound8p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제1항. 토지매수의 절차 등 중 ‘2개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제2항. 토지매수의 절차 등 중 ‘3년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제2항. 공항소음대책사업 등의 본인 부담 시행 중 ‘5년 이내’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AirportNoise
