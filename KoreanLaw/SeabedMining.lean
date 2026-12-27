import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해저광물자원 개발법 -/

namespace KoreanLaw.SeabedMining

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해저광물» : LegalTerm .seabedMining :=
  ⟨"해저광물", "제2조제1호", "“해저광물”이란 대한민국의 대륙붕에 부존하는 천연자원 중 석유 및 천연가스 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해저광업» : LegalTerm .seabedMining :=
  ⟨"해저광업", "제2조제2호", "“해저광업”이란 해저광물의 탐사ㆍ채취와 이에 부속되는 사업(가공ㆍ수송ㆍ저장을 말한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해저광물개발구역» : LegalTerm .seabedMining :=
  ⟨"해저광물개발구역", "제2조제3호", "“해저광물개발구역”이란 대통령령으로 정하는 해저구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해저광업권» : LegalTerm .seabedMining :=
  ⟨"해저광업권", "제2조제4호", "“해저광업권”이란 해저광물개발구역에 등록한 일정한 해저의 구역(이하 “해저광구”라 한다)에서 해저광물을 탐사ㆍ채취 및 취득하는 권리를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해저조광권» : LegalTerm .seabedMining :=
  ⟨"해저조광권", "제2조제5호", "“해저조광권”이란 설정행위에 의하여 국가 소유인 해저광구에서 해저광물을 탐사ㆍ채취 및 취득하는 권리를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해저조광구» : LegalTerm .seabedMining :=
  ⟨"해저조광구", "제2조제6호", "“해저조광구”란 해저광구 중 해저조광권이 설정된 구역을 말한다."⟩

/-- 제2조의3제1항. 설치 선언. -/
def «설치».«해저광물자원개발심의위원회» : Institution .seabedMining :=
  ⟨"해저광물자원개발심의위원회", "제2조의3제1항", .required, "해저광물자원개발과 관련된 다음 각 호의 사항을 심의하기 위하여 산업통상부장관 소속으로 해저광물자원개발심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획의 수립 및 변경\n2. 해저광구의 설정\n3. 제3조제4항에 따른 유망광구(有望鑛區)의 지정ㆍ공표 및 자금 지원\n4. 해저조광권의 설정 및 존속기간 연장 허가\n5. 토지의 수용 또는 사용\n6. 해저조광권의 취소\n7. 그 밖에 산업통상부장관이 해저광물자원개발과 관련하여 심의가 필요하다고 인정하는 사항"⟩

/-- 제2조의3제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .seabedMining :=
  ⟨"실무위원회", "제2조의3제6항", .required, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 채취권 설정일부터 존속기간 상한. -/
abbrev duration (years : Nat) : Prop :=
  years ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제2항. 해저광물자원개발 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems2s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제2조의3제2항. 해저광물자원개발심의위원회 중 ‘15명 이내’. -/
abbrev bound2s3p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제14조제1항. 채취권의 설정 중 ‘7일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제19조의2제2항. 원상회복 중 ‘1년 이내’. -/
abbrev bound19s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제1항. 등록 중 ‘30일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조. 탐사권 또는 채취권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제3호. 탐사권 또는 채취권의 취소 중 ‘1년 이상’. -/
abbrev bound32i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제35조. 벌칙 중 ‘5년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SeabedMining
