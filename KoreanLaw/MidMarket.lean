import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중견기업 성장촉진 및 경쟁력 강화에 관한 특별법 -/

namespace KoreanLaw.MidMarket

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중견기업» : LegalTerm .midMarket :=
  ⟨"중견기업", "제2조제1호", "“중견기업”이란 다음 각 목의 요건을 모두 갖추고 영리를 목적으로 사업을 하는 기업을 말한다.\n가. 「중소기업기본법」 제2조에 따른 중소기업이 아닐 것\n나. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관, 「지방공기업법」에 따른 지방공기업 등 대통령령으로 정하는 기관이 아닐 것\n다. 그 밖에 지분 소유나 출자관계 등이 대통령령으로 정하는 기준에 적합한 기업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중견기업 후보기업» : LegalTerm .midMarket :=
  ⟨"중견기업 후보기업", "제2조제2호", "“중견기업 후보기업”이란 중소기업 중에서 중견기업으로의 성장가능성이 높고 혁신역량이 있는 기업으로서 대통령령으로 정하는 기업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중견기업자» : LegalTerm .midMarket :=
  ⟨"중견기업자", "제2조제3호", "“중견기업자”란 중견기업을 영위하는 자를 말한다."⟩

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«중견기업정책위원회» : Institution .midMarket :=
  ⟨"중견기업정책위원회", "제6조의2제1항", .required, "중견기업 성장촉진 및 경쟁력 강화에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 산업통상부에 중견기업정책위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획의 수립에 관한 사항\n2. 시행계획의 수립ㆍ시행에 관한 사항\n3. 제8조에 따른 중견기업 초기 성장부담 완화에 관한 사항\n4. 제9조에 따른 업종별 중견기업시책에 관한 사항\n5. 제10조에 따른 지역별 중견기업시책에 관한 사항\n6. 중견기업 성장촉진과 관련된 제도 및 법령에 관한 사항\n7. 중견기업의 투명한 경영과 고용창출, 중소기업과의 상생협력 등 중견기업의 사회적 책임에 관한 사항\n8. 그 밖에 중견기업의 성장촉진 및 경쟁력 강화에 관한 사항으로서 위원장이 회의에 부치는 사항"⟩

/-- 제6조의2제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .midMarket :=
  ⟨"실무위원회", "제6조의2제5항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 실무위원회를 둘 수 있다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«한국중견기업연합회» : Institution .midMarket :=
  ⟨"한국중견기업연합회", "제27조제1항", .optional, "중견기업자는 중견기업의 건전한 발전과 중견기업자의 공동이익을 도모하기 위하여 한국중견기업연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의2제2항. 위원장을 포함한 중견기업 관련 위원회의 정원. -/
abbrev panel (chair total : Nat) : Prop :=
  chair = 1 ∧ chair ≤ total ∧ total ≤ 25

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 중견기업 성장촉진 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 중견기업 성장촉진 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제2항. 중견기업정책위원회 중 ‘25명 이내’. -/
abbrev bound6s2p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제8조제2항. 중견기업 초기 성장부담 완화 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조제2항. 업종별 중견기업시책 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제2항. 지역별 중견기업시책 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제24조제1항. 중견기업 등 실태조사 및 통계조사 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제1항. 중견기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MidMarket
