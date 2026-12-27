import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양과학조사법 -/

namespace KoreanLaw.MarineResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양과학조사» : LegalTerm .marineResearch :=
  ⟨"해양과학조사", "제2조제1호", "\"해양과학조사\"란 해양의 자연현상을 연구하고 밝히기 위하여 해저면(海底面)ㆍ하층토(下層土)ㆍ상부수역(上部水域) 및 인접대기(隣接大氣)를 대상으로 하는 조사 또는 탐사 등의 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .marineResearch :=
  ⟨"외국인", "제2조제2호", "\"외국인\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대한민국 국적을 가지지 아니한 사람(「국적법」에 따른 복수국적자를 포함한다)\n나. 외국의 법률에 따라 설립된 법인(제3호나목 단서에 따른 법인을 포함한다)\n다. 외국정부"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대한민국 국민» : LegalTerm .marineResearch :=
  ⟨"대한민국 국민", "제2조제3호", "\"대한민국 국민\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대한민국 국적을 가진 사람(「국적법」에 따른 복수국적자는 제외한다)\n나. 대한민국 법률에 따라 설립된 법인. 다만, 외국에 본점 또는 주된 사무소가 있는 법인이나 그 법인의 주식 또는 지분의 2분의 1 이상을 외국인이 소유하고 있는 법인은 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관할해역» : LegalTerm .marineResearch :=
  ⟨"관할해역", "제2조제4호", "\"관할해역\"이란 다음 각 목의 어느 하나에 해당하는 해역을 말한다.\n가. 「영해 및 접속수역법」에 따른 내수(內水) 및 영해\n나. 「배타적 경제수역 및 대륙붕에 관한 법률」에 따른 배타적 경제수역(經濟水域)\n다. 대한민국이 주권적 권리 및 관할권을 행사하는 대륙붕"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«조사자료» : LegalTerm .marineResearch :=
  ⟨"조사자료", "제2조제5호", "\"조사자료\"란 해양과학조사를 통하여 얻은 기초자료 및 시료(試料)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기초자료» : LegalTerm .marineResearch :=
  ⟨"기초자료", "제2조제6호", "\"기초자료\"란 현장에서 얻은 자료 중 이용자가 보편적으로 사용할 수 있도록 정리된 자료와 그 자료를 해석ㆍ평가하는 데에 필수적인 관련 정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 해양과학조사 예정일 전 조사계획서 제출. -/
abbrev application (foreignApplicant planSubmitted viaForeignMinister toOceansMinister : Prop)
    (monthsBefore : Nat) : Prop :=
  foreignApplicant → planSubmitted ∧ viaForeignMinister ∧ toOceansMinister ∧ 6 ≤ monthsBefore

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 영해에서의 해양과학조사에 대한 허가 중 ‘4개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 4

/-- 제7조제3항. 배타적 경제수역 또는 대륙붕에서의 해양과학조사에 대한 동의 중 ‘4개월 이내’. -/
abbrev bound7p3 (months : Nat) : Prop :=
  months ≤ 4

/-- 제7조제4항. 배타적 경제수역 또는 대륙붕에서의 해양과학조사에 대한 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제1항. 해양과학조사의 정지 및 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 해양과학조사의 정지 및 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제3항. 해양과학조사 선박의 기항 허가 중 ‘1개월 이내’. -/
abbrev bound15s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제24조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제24조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.MarineResearch
