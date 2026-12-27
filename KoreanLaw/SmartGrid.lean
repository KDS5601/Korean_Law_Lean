import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지능형전력망의 구축 및 이용촉진에 관한 법률 -/

namespace KoreanLaw.SmartGrid

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전력망» : LegalTerm .smartGrid :=
  ⟨"전력망", "제2조제1호", "“전력망”이란 전기를 생산하여 전기사용자에게 공급하는 데에 필요한 전기설비와 이를 통제ㆍ관리하는 체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지능형전력망» : LegalTerm .smartGrid :=
  ⟨"지능형전력망", "제2조제2호", "“지능형전력망”이란 전력망에 정보통신기술을 적용하여 전기의 공급자와 사용자가 실시간으로 정보를 교환하는 등의 방법을 통하여 전기를 공급함으로써 에너지 이용효율을 극대화하는 전력망을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지능형전력망 정보» : LegalTerm .smartGrid :=
  ⟨"지능형전력망 정보", "제2조제3호", "“지능형전력망 정보”란 지능형전력망의 구축 및 이용을 위하여 광(光) 또는 전자적 방식으로 처리되어 부호, 문자, 음성, 음향 및 영상 등으로 표현된 모든 종류의 자료 또는 지식을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지능형전력망 기술» : LegalTerm .smartGrid :=
  ⟨"지능형전력망 기술", "제2조제4호", "“지능형전력망 기술”이란 지능형전력망의 구축 및 이용에 관한 기술로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지능형전력망 사업» : LegalTerm .smartGrid :=
  ⟨"지능형전력망 사업", "제2조제5호", "“지능형전력망 사업”이란 지능형전력망의 구축 및 이용에 관한 재화(財貨) 또는 지능형전력망을 이용한 서비스를 제공하는 사업으로서 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 지능형전력망 기반 구축사업\n나. 지능형전력망 기기 및 제품 제조사업\n다. 지능형전력망 서비스 제공사업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지능형전력망 사업자» : LegalTerm .smartGrid :=
  ⟨"지능형전력망 사업자", "제2조제6호", "“지능형전력망 사업자”란 지능형전력망 사업을 영위하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 지능형전력망 기본계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제20조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 지능형전력망 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 지능형전력망 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 지능형전력망 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 지능형전력망 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조. 연구개발의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 지능형전력망 사업자의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조. 등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 투자비용의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 인증기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제4항. 거점지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 지능형전력망 산업진흥 지원기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 정보보호의 이행확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 정보보호의 이행확인 등 중 ‘매년’의 주기. -/
abbrev annual27p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조. 지능형전력망 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘10년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 10

/-- 제37조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제38조. 벌칙 중 ‘5년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제39조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제3항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SmartGrid
