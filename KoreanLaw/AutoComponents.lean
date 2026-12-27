import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 미래자동차 부품산업의 전환촉진 및 생태계 육성에 관한 특별법 -/

namespace KoreanLaw.AutoComponents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«미래자동차» : LegalTerm .autoComponents :=
  ⟨"미래자동차", "제2조제1호", "“미래자동차”란 다음 각 목의 어느 하나에 해당하는 것 중 제3호의 미래자동차 부품이 장착되거나 사용된 자동차(「자동차관리법」 제2조제1호의 자동차와 「건설기계관리법」 제2조제1항제1호의 건설기계를 포함한다. 이하 같다)로서 산업통상부장관이 고시한 것을 말한다.\n가. 「환경친화적 자동차의 개발 및 보급 촉진에 관한 법률」 제2조제2호의 환경친화적 자동차\n나. 가목 이외의 자동차 중 제2호의 미래자동차 기술이 적용된 산업통상부령으로 정하는 자동차"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«미래자동차 기술» : LegalTerm .autoComponents :=
  ⟨"미래자동차 기술", "제2조제2호", "“미래자동차 기술”이란 다음 각 목의 어느 하나에 해당하는 기술 중 산업통상부장관이 자동차 부품산업의 미래 성장 발전에 핵심적인 기술로서 사회적ㆍ경제적 파급효과가 클 것이라고 인정하여 고시하는 기술을 말한다.\n가. 「환경친화적 자동차의 개발 및 보급 촉진에 관한 법률」 제2조제2호의 환경친화적 자동차 관련 기술\n나. 「자율주행자동차 상용화 촉진 및 지원에 관한 법률」 제2조제1항제2호의 자율주행시스템 및 같은 항 제3호의 자율협력주행시스템 관련 기술\n다. 「소프트웨어 진흥법」 제2조제1호의 소프트웨어 및 같은 조 제6호의 소프트웨어융합 기술로서 자동차에 적용되는 기술\n라. 「지능정보화 기본법」 제2조제4호의 지능정보기술로서 자동차에 적용되는 기술\n마. 그 밖에 탄소중립 달성, 에너지효율 및 안전ㆍ편의 향상 등에 관한 기술 중 자동차에 적용되는 기술로서 산업통상부령으로 정하는 기술"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«미래자동차 부품» : LegalTerm .autoComponents :=
  ⟨"미래자동차 부품", "제2조제3호", "“미래자동차 부품”이란 자동차의 제조에 사용되는 중간생산물로서 미래자동차 기술이 적용된 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미래자동차 부품산업» : LegalTerm .autoComponents :=
  ⟨"미래자동차 부품산업", "제2조제4호", "“미래자동차 부품산업”이란 다음 각 목의 어느 하나에 해당하는 것의 연구ㆍ개발ㆍ실증ㆍ제작ㆍ생산ㆍ제공ㆍ유통 등과 관련된 산업을 말한다.\n가. 미래자동차 부품\n나. 미래자동차 관련 기기, 장치 또는 소프트웨어 등\n다. 미래자동차 부품의 연구 및 개발, 생산, 제작 등을 지원하거나 고도화하기 위한 기반시설, 건축물 또는 공작물 등\n라. 미래자동차 부품과 관련된 서비스"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«미래자동차 부품산업 생태계» : LegalTerm .autoComponents :=
  ⟨"미래자동차 부품산업 생태계", "제2조제5호", "“미래자동차 부품산업 생태계”란 미래자동차 부품산업을 구성하거나 미래자동차 부품과 공급망이 연계되어 있는 기업, 기관 및 단체 등이 유기적인 상호작용을 하며 유지되고 발전하는 체계를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 미래자동차 부품산업 생태계 활성화 기본계획 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제34조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제33조에 따라 위탁받은 업무에 종사하는 기관, 법인 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 미래자동차 부품산업 생태계 활성화 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 미래자동차 부품산업 생태계 활성화 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 미래자동차 부품산업 생태계 활성화 기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 미래자동차 부품산업 생태계 활성화 전략회의 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제3항제1호. 미래자동차 부품산업 생태계 활성화 전략회의 중 ‘2명 이상’. -/
abbrev bound6p3i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 미래자동차 부품 전문기업의 지정 및 지원 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제19조제2항. 계약에 의한 직업교육훈련과정 등의 설치 지원 중 ‘매년’의 주기. -/
abbrev annual19p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 규제개선의 신청과 적극행정 중 ‘15일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조제3항. 규제개선의 신청과 적극행정 중 ‘45일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제30조제3항. 규제개선의 신청과 적극행정 중 ‘30일 이내’. -/
abbrev bound30p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제1항. 교육공무원 등의 휴직에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 교육공무원 등의 휴직에 관한 특례 중 ‘3년 이내’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제3항. 교육공무원 등의 휴직에 관한 특례 중 ‘6개월 이상’. -/
abbrev bound31p3 (months : Nat) : Prop :=
  months ≥ 6

end KoreanLaw.AutoComponents
