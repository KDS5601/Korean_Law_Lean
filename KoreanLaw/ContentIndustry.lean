import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 콘텐츠산업 진흥법 -/

namespace KoreanLaw.ContentIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«콘텐츠» : LegalTerm .contentIndustry :=
  ⟨"콘텐츠", "제2조제1항제1호", "“콘텐츠”란 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지 및 영상 등(이들의 복합체를 포함한다)의 자료 또는 정보를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«콘텐츠산업» : LegalTerm .contentIndustry :=
  ⟨"콘텐츠산업", "제2조제1항제2호", "“콘텐츠산업”이란 경제적 부가가치를 창출하는 콘텐츠 또는 이를 제공하는 서비스(이들의 복합체를 포함한다)의 제작ㆍ유통ㆍ이용 등과 관련한 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«콘텐츠제작» : LegalTerm .contentIndustry :=
  ⟨"콘텐츠제작", "제2조제1항제3호", "“콘텐츠제작”이란 창작ㆍ기획ㆍ개발ㆍ생산 등을 통하여 콘텐츠를 만드는 것을 말하며, 이를 전자적인 형태로 변환하거나 처리하는 것을 포함한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«콘텐츠제작자» : LegalTerm .contentIndustry :=
  ⟨"콘텐츠제작자", "제2조제1항제4호", "“콘텐츠제작자”란 콘텐츠의 제작에 있어 그 과정의 전체를 기획하고 책임을 지는 자(이 자로부터 적법하게 그 지위를 양수한 자를 포함한다)를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«콘텐츠사업자» : LegalTerm .contentIndustry :=
  ⟨"콘텐츠사업자", "제2조제1항제5호", "“콘텐츠사업자”란 콘텐츠의 제작ㆍ유통 등과 관련된 경제활동을 영위하는 자를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .contentIndustry :=
  ⟨"이용자", "제2조제1항제6호", "“이용자”란 콘텐츠사업자가 제공하는 콘텐츠를 이용하는 자를 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«기술적보호조치» : LegalTerm .contentIndustry :=
  ⟨"기술적보호조치", "제2조제1항제7호", "“기술적보호조치”란 콘텐츠제작자의 이익의 침해를 효과적으로 방지하기 위하여 콘텐츠에 적용하는 기술 또는 장치를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«콘텐츠산업진흥위원회» : Institution .contentIndustry :=
  ⟨"콘텐츠산업진흥위원회", "제7조제1항", .required, "정부는 콘텐츠산업의 진흥에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 콘텐츠산업진흥위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획의 수립ㆍ추진에 관한 사항\n2. 콘텐츠산업 진흥 정책의 총괄ㆍ조정\n3. 콘텐츠산업 진흥 정책의 개발과 자문\n4. 콘텐츠산업의 지역별 특성화에 관한 사항\n5. 콘텐츠산업에 대한 중복규제 조정에 관한 사항\n6. 그 밖에 위원장이 콘텐츠산업의 진흥을 위하여 필요하다고 인정하는 사항"⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«콘텐츠분쟁조정위원회» : Institution .contentIndustry :=
  ⟨"콘텐츠분쟁조정위원회", "제29조제1항", .qualified, "콘텐츠사업자 간, 콘텐츠사업자와 이용자 간, 이용자와 이용자 간의 콘텐츠 거래 또는 이용에 관한 분쟁을 조정(調停)하기 위하여 콘텐츠분쟁조정위원회(이하 “조정위원회”라 한다)를 둔다. 다만, 저작권과 관련한 분쟁은 「저작권법」에 따르며, 방송통신과 관련된 분쟁 중 「방송법」 제35조의3에 따른 분쟁조정의 대상(같은 법 제2조제27호에 따른 외주제작사가 분쟁의 당사자인 경우는 제외한다)이 되거나 「전기통신사업법」 제45조에 따른 재정의 대상이 되는 분쟁은 각각 해당 법률의 규정에 따른다."⟩

/-- 제29조의2제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .contentIndustry :=
  ⟨"분과위원회", "제29조의2제5항", .optional, "조정위원회는 콘텐츠의 종류에 따른 분과위원회를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제3항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 콘텐츠산업진흥위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제20조의2제4항. 콘텐츠공제조합의 설립 중 ‘3개월 이내’. -/
abbrev bound20s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조의9제1항. 공제조합의 지분취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 콘텐츠 거래사실 인증사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제4항. 콘텐츠 거래사실 인증사업의 추진 중 ‘6개월 이내’. -/
abbrev bound21p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제4항제2호. 콘텐츠 거래사실 인증사업의 추진 중 ‘1년 이상’. -/
abbrev bound21p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제3항. 콘텐츠제공서비스의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제3항. 콘텐츠제공서비스의 품질인증 중 ‘6개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항제2호. 콘텐츠제공서비스의 품질인증 중 ‘1년 이상’. -/
abbrev bound22p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의2제1항. 분쟁조정위원회의 구성 중 ‘10명 이상 50명 이하’. -/
abbrev bound29s2p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 50

/-- 제29조의2제2항. 분쟁조정위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조의3. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의4제1항. 조정부 중 ‘5명 이하’. -/
abbrev bound29s4p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제29조의4제3항. 조정부 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes29s4p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제30조제2항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제4항. 분쟁의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 조정의 효력 중 ‘5일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제33조의3제1항. 직권조정결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제1항제2호. 직권조정결정 중 ‘1천만원 미만’(원 단위). -/
abbrev amount33s3p1i2 (won : Nat) : Prop :=
  won < 10000000

/-- 제33조의3제3항. 직권조정결정 중 ‘14일 이내’. -/
abbrev bound33s3p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제33조의4제2항. 분쟁조정의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의4제2항. 분쟁조정의 특례 중 ‘60일 이내’. -/
abbrev bound33s4p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제33조의4제7항. 분쟁조정의 특례 중 ‘30일 이내’. -/
abbrev bound33s4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ContentIndustry
