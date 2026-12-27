import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가초고성능컴퓨터 활용 및 육성에 관한 법률 -/

namespace KoreanLaw.Supercomputing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«초고성능컴퓨터» : LegalTerm .supercomputing :=
  ⟨"초고성능컴퓨터", "제2조제1호", "“초고성능컴퓨터”란 대용량 데이터를 초고속으로 생산ㆍ처리ㆍ활용할 수 있는 컴퓨터로서 제7조제1항에 따른 국가초고성능컴퓨팅위원회가 정하는 기준에 적합한 컴퓨터를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«초고성능컴퓨팅» : LegalTerm .supercomputing :=
  ⟨"초고성능컴퓨팅", "제2조제2호", "“초고성능컴퓨팅”이란 초고성능컴퓨터나 초고성능컴퓨터 기술을 이용한 고용량ㆍ고속의 전산망의 활용, 특수 목적의 실험시스템의 구축, 응용 및 시스템 소프트웨어, 대용량 데이터 관리 등을 포함하는 컴퓨팅, 통신 및 정보기술을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가초고성능컴퓨팅» : LegalTerm .supercomputing :=
  ⟨"국가초고성능컴퓨팅", "제2조제3호", "“국가초고성능컴퓨팅”이란 공공 및 산업적 목적으로 활용되는 과학기술ㆍ국방ㆍ교육ㆍ사회ㆍ문화ㆍ경제 등 국가차원에서 이루어지는 초고성능컴퓨팅시스템의 개발ㆍ구축ㆍ운영 및 활용을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«초고성능컴퓨팅자원» : LegalTerm .supercomputing :=
  ⟨"초고성능컴퓨팅자원", "제2조제4호", "“초고성능컴퓨팅자원”은 초고성능컴퓨팅 및 이와 관련된 설비ㆍ기술ㆍ소프트웨어(응용 및 시스템 소프트웨어)ㆍ네트워크기반ㆍ인력 및 정보 등 국가초고성능컴퓨팅 육성에 필요한 자원으로서 과학기술정보통신부령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«첨단연구망» : LegalTerm .supercomputing :=
  ⟨"첨단연구망", "제2조제5호", "“첨단연구망”이란 첨단연구를 위한 초고성능컴퓨팅 관련 네트워크를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가초고성능컴퓨팅위원회» : Institution .supercomputing :=
  ⟨"국가초고성능컴퓨팅위원회", "제7조제1항", .required, "국가초고성능컴퓨팅 육성에 관한 사항을 심의하기 위하여 과학기술정보통신부장관 소속으로 국가초고성능컴퓨팅위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«국가초고성능컴퓨팅실무위원회» : Institution .supercomputing :=
  ⟨"국가초고성능컴퓨팅실무위원회", "제7조제5항", .required, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 과학기술정보통신부차관을 위원장으로 하는 국가초고성능컴퓨팅실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 국가초고성능컴퓨팅 육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 국가초고성능컴퓨팅 육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 국가초고성능컴퓨팅위원회 중 ‘20명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제4항. 국가초고성능컴퓨팅위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 국가초고성능컴퓨팅센터 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 초고성능컴퓨팅 연구개발 활동 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Supercomputing
