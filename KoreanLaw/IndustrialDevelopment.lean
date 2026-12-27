import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업발전법 -/

namespace KoreanLaw.IndustrialDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제12조제2항. 설치 선언. -/
def «설치».«인적자원개발협의체» : Institution .industrialDevelopment :=
  ⟨"인적자원개발협의체", "제12조제2항", .optional, "정부는 다음 각 호의 업무를 하기 위하여 산업을 경영하는 자(이하 “사업자”라 한다), 사업자단체(사업자들이 「민법」 제32조에 따라 비영리법인으로 설립한 단체를 말한다), 교육훈련기관, 연구기관, 노동조합 등으로 산업부문별 인적자원개발협의체를 구성ㆍ운영할 수 있다.\n1. 인력 수급 및 교육훈련 수요에 관한 분석\n2. 자격 및 직무능력에 관한 기준의 개발 및 제안\n3. 교육훈련 프로그램의 개발"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«한국생산성본부» : Institution .industrialDevelopment :=
  ⟨"한국생산성본부", "제32조제1항", .required, "산업의 생산성 향상을 효율적이고 체계적으로 추진하기 위하여 한국생산성본부를 설립한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .industrialDevelopment :=
  ⟨"공제조합", "제40조제1항", .optional, "사업자는 대통령령으로 정하는 바에 따라 산업통상부장관의 인가를 받아 다음 각 호의 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다.\n1. 기계ㆍ부품ㆍ소재산업 등의 자본재(資本財) 산업을 경영하는 자 상호 간의 자율적 경제 활동을 도모하고 사업의 경영에 필요한 각종 보증과 품질보장 등을 목적으로 하는 자본재공제조합\n2. 건조 중인 선박이나 또는 건조 후 선주(船主)에게 인도하기 전의 선박이 사고로 인하여 손실을 입은 경우 그 손실에 대한 보상을 목적으로 하는 조선공제조합(造船共濟組合)"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조제1항. 정부의 지속가능경영 촉진 종합시책 수립·시행 주기. -/
abbrev sustainability (formulated implemented : Prop) (intervalYears : Nat) : Prop :=
  formulated ∧ implemented ∧ intervalYears = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 중ㆍ장기 산업발전전망의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제2항. 부문별 경쟁력 강화시책 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제2항. 신산업의 창출 촉진 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제1항. 기업 간 협력의 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 지속가능경영 종합시책 중 ‘5년마다’. -/
abbrev cycle19p1 (years : Nat) : Prop :=
  years = 5

/-- 제19조제2항. 지속가능경영 종합시책 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제20조제1항제1호. 기업구조개선 기관전용 사모집합투자기구의 등록 등 중 ‘100분의 50 이상’. -/
abbrev ratio20p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제20조제1항제2호. 기업구조개선 기관전용 사모집합투자기구의 등록 등 중 ‘100억원 이내’(원 단위). -/
abbrev amount20p1i2 (won : Nat) : Prop :=
  won ≤ 10000000000

/-- 제20조제1항제3호. 기업구조개선 기관전용 사모집합투자기구의 등록 등 중 ‘100억원 이내’(원 단위). -/
abbrev amount20p1i3 (won : Nat) : Prop :=
  won ≤ 10000000000

/-- 제21조. 구조조정 대상기업의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제1호. 구조조정 대상기업의 범위 중 ‘3년 이내’. -/
abbrev bound21i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제1호. 구조조정 대상기업의 범위 중 ‘1회 이상’. -/
abbrev bound21i1n2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조제1항. 기업구조개선 기관전용 사모집합투자기구의 재산운용방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 기업구조개선 기관전용 사모집합투자기구의 재산운용방법 등 중 ‘2년 이내’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제1항. 기업구조개선 기관전용 사모집합투자기구의 재산운용방법 등 중 ‘100분의 50 이상’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제34조제2항. 국제산업협력 증진시책 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제43조제1항. 공제조합의 지분 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle49s2 (years : Nat) : Prop :=
  years = 3

/-- 제50조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.IndustrialDevelopment
