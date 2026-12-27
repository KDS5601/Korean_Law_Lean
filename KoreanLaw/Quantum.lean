import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양자과학기술 및 양자산업 육성에 관한 법률 -/

namespace KoreanLaw.Quantum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«양자과학기술» : LegalTerm .quantum :=
  ⟨"양자과학기술", "제2조제1호", "“양자과학기술”이란 양자(量子)역학적 특성에 기반하여 시스템을 만들거나 정보를 생성ㆍ제어ㆍ계측ㆍ전송ㆍ저장ㆍ처리하는 기술로서 양자암호, 양자통신, 양자센서, 양자소자, 양자컴퓨터, 양자시뮬레이터 등을 구현하기 위한 과학과 기술 일체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«양자지원기술» : LegalTerm .quantum :=
  ⟨"양자지원기술", "제2조제2호", "“양자지원기술”이란 양자과학기술의 구현을 위하여 필요한 소재, 부품, 장비, 시스템 및 소프트웨어(「소프트웨어 진흥법」 제2조제1호에 따른 소프트웨어를 말한다)와 관련된 기술을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«양자산업» : LegalTerm .quantum :=
  ⟨"양자산업", "제2조제3호", "“양자산업”이란 양자과학기술 또는 양자지원기술 관련 제품을 생산하거나 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«양자클러스터» : LegalTerm .quantum :=
  ⟨"양자클러스터", "제2조제4호", "“양자클러스터”란 양자과학기술 및 양자산업을 육성하기 위하여 기업, 대학, 연구소 등을 상호 연계하여 조성하는 지역으로서 제25조제1항에 따라 지정된 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대학» : LegalTerm .quantum :=
  ⟨"대학", "제2조제5호", "“대학”이란 다음 각 목의 학교 및 기관을 말한다.\n가. 「고등교육법」 제2조에 따른 학교\n나. 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「대구경북과학기술원법」에 따른 대구경북과학기술원 및 「울산과학기술원법」에 따른 울산과학기술원"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«양자팹» : LegalTerm .quantum :=
  ⟨"양자팹", "제2조제6호", "“양자팹”이란 양자과학기술 및 양자산업의 육성을 위한 장비와 공정을 지원하는 인력과 시설의 집합체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«양자 테스트베드» : LegalTerm .quantum :=
  ⟨"양자 테스트베드", "제2조제7호", "“양자 테스트베드”란 연구개발성과의 실증과 표준화 및 신뢰성ㆍ안전성 검증 등을 위한 환경, 시스템 또는 설비를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«양자인공지능» : LegalTerm .quantum :=
  ⟨"양자인공지능", "제2조제8호", "“양자인공지능”이란 양자과학기술과 인공지능의 융합 또는 양자연산이나 양자데이터를 활용하여 학습ㆍ추론ㆍ생성을 수행하는 양자기술(양자과학기술과 양자지원기술을 모두 포함한다. 이하 같다) 기반의 인공지능을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«양자보안» : LegalTerm .quantum :=
  ⟨"양자보안", "제2조제9호", "“양자보안”이란 양자컴퓨팅 기술의 발전으로 인하여 발생하는 보안 위협에 대응하기 위하여 양자과학기술 및 암호기술 등을 활용하여 사이버 보안을 강화하는 모든 기술, 시스템 및 절차를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«양자전략위원회» : Institution .quantum :=
  ⟨"양자전략위원회", "제7조제1항", .required, "양자과학기술 및 양자산업에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 양자전략위원회(이하 “양자전략위원회”라 한다)를 둔다.\n1. 양자종합계획, 제24조 및 제25조에 따른 양자클러스터 기본계획 및 개발계획(이하 이 항에서 “종합계획등”이라 한다)에 관한 사항\n2. 종합계획등과 관련된 정부의 중요 정책 및 관계 중앙행정기관의 주요 업무의 조정에 관한 사항\n3. 양자클러스터의 지정, 지정해제 및 변경에 관한 사항\n4. 그 밖에 양자과학기술 및 양자산업에 관한 주요 사항으로서 위원장이 회의에 부치는 사항"⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .quantum :=
  ⟨"실무위원회", "제7조제5항", .optional, "양자전략위원회는 그 심의사항에 관한 사전검토 및 실무적인 자문과 대통령령으로 정하는 바에 따라 양자전략위원회가 위임한 안건을 심의하기 위하여 실무위원회를 둘 수 있다."⟩

/-- 제7조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .quantum :=
  ⟨"전문위원회", "제7조제6항", .optional, "양자전략위원회 및 실무위원회를 지원하기 위하여 전문가로 구성된 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 양자종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 양자종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 양자종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제2항. 양자전략위원회의 설치 등 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제1항. 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 양자과학기술 영향분석 및 대응 중 ‘2년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 2

/-- 제14조제3항. 상용화 촉진 중 ‘5년마다’. -/
abbrev cycle14p3 (years : Nat) : Prop :=
  years = 5

/-- 제14조제4항. 상용화 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제4항제3호. 상용화 촉진 중 ‘2년 이상’. -/
abbrev bound14p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조의2제2항. 규제개선의 신청 등 중 ‘15일 이내’. -/
abbrev bound14s2p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조의2제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound14s2p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제14조의2제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound14s2p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조의3제3항. 양자인공지능 활성화 중 ‘5년마다’. -/
abbrev cycle14s3p3 (years : Nat) : Prop :=
  years = 5

/-- 제14조의3제4항. 양자인공지능 활성화 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의3제4항제3호. 양자인공지능 활성화 중 ‘2년 이상’. -/
abbrev bound14s3p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조의4제3항. 양자지원기술 공급망 확보 중 ‘5년마다’. -/
abbrev cycle14s4p3 (years : Nat) : Prop :=
  years = 5

/-- 제14조의4제4항. 양자지원기술 공급망 확보 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의4제4항제3호. 양자지원기술 공급망 확보 중 ‘2년 이상’. -/
abbrev bound14s4p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제15조제3항. 표준화 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 창업 및 기업육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 양자팹의 구축ㆍ운영 지원 중 ‘매년’의 주기. -/
abbrev annual17p3 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 양자과학기술 연구센터의 지정 중 ‘매년’의 주기. -/
abbrev annual18p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제4항. 양자과학기술 연구센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 양자클러스터 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle24p1 (years : Nat) : Prop :=
  years = 5

/-- 제24조제2항. 양자클러스터 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제24조제6항. 양자클러스터 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual24p6 (years : Nat) : Prop :=
  years = 1

/-- 제25조제4항. 양자클러스터 개발계획 수립과 양자클러스터의 지정 중 ‘14일 이상’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제26조제1항. 양자클러스터 개발계획의 변경 및 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 양자클러스터에 대한 성과점검 중 ‘매년’의 주기. -/
abbrev annual27p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Quantum
