import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방대학 및 지역균형인재 육성에 관한 법률 -/

namespace KoreanLaw.LocalUniversities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지방대학» : LegalTerm .localUniversities :=
  ⟨"지방대학", "제2조제1호", "“지방대학”이란 「수도권정비계획법」 제2조제1호에 따른 수도권(이하 “수도권”이라 한다)이 아닌 지역에 소재하는 「고등교육법」 제2조 각 호에 따른 학교(원격대학 및 각종학교는 제외한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역균형인재» : LegalTerm .localUniversities :=
  ⟨"지역균형인재", "제2조제2호", "“지역균형인재”(이하 “지역인재”라 한다)란 지방대학의 학생 또는 지방대학을 졸업한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의2제1항. 대학ㆍ지역 동반성장 지원전략의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제6조의3제4항. 대학ㆍ지역 동반성장 세부 지원전략의 수립ㆍ시행. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 지방대학 및 지역균형인재 육성지원 시ㆍ도 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 지방대학 및 지역균형인재 육성지원 시ㆍ도 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제3항. 연도별 시ㆍ도 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제1항. 대학ㆍ지역 동반성장 지원전략의 수립 중 ‘5년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조의2제3항. 대학ㆍ지역 동반성장 지원전략의 수립 중 각 호의 결합(모두). -/
abbrev allItems6s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조의2제4항. 대학ㆍ지역 동반성장 지원전략의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의3제2항. 대학ㆍ지역 동반성장 세부 지원전략의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조의3제4항. 대학ㆍ지역 동반성장 세부 지원전략의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 공공기관 등의 채용 확대 등 중 ‘300명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 300

/-- 제13조제2항. 공공기관 등의 채용 확대 등 중 ‘100분의 35 이상’. -/
abbrev ratio13p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 35 * base

/-- 제15조제2항. 대학의 입학기회 확대 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제15조제4항. 대학의 입학기회 확대 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 특성화 지방대학의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.LocalUniversities
