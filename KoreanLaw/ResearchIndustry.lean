import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연구산업진흥법 -/

namespace KoreanLaw.ResearchIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연구산업» : LegalTerm .researchIndustry :=
  ⟨"연구산업", "제2조제1호", "“연구산업”이란 과학기술 분야의 연구개발 활동과 관련된 다음 각 목의 산업을 말한다.\n가. 연구개발을 독립적으로 수행하거나 그 전부 또는 일부를 외부로부터 위탁받아 수행하는 산업\n나. 연구개발 기획, 연구개발의 관리 및 사업화 지원, 연구개발 관련 기술정보의 조사ㆍ제공 등 연구개발 활동을 지원하는 산업\n다. 연구개발에 이용되는 장비와 주변시스템 및 부품을 개발하거나 개조ㆍ유지ㆍ보수하는 산업\n라. 연구개발에 필요한 재료나 소재를 개발하여 제공하는 산업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구사업자» : LegalTerm .researchIndustry :=
  ⟨"연구사업자", "제2조제2호", "“연구사업자”란 연구산업을 영위하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전문연구사업자» : LegalTerm .researchIndustry :=
  ⟨"전문연구사업자", "제2조제3호", "“전문연구사업자”란 전문성을 갖추어 연구산업을 영위하는 자로서 제6조제1항에 따라 신고한 자를 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«연구산업협회» : Institution .researchIndustry :=
  ⟨"연구산업협회", "제13조제1항", .optional, "연구사업자는 연구산업의 역량 강화와 기반 조성 등을 위하여 과학기술정보통신부장관의 인가를 받아 연구산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제5항. 신고 수리일부터의 유효기간과 계속 지원을 받을 때의 갱신 의무. -/
abbrev renewal (years : Nat) (continuing renewed : Prop) : Prop :=
  years = 3 ∧ (continuing → renewed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 연구산업 진흥 기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 연구산업 진흥 기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제3항. 연구산업 진흥 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 전문연구사업자의 신고 등 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제4항. 연구장비성능평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 연구산업진흥단지의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ResearchIndustry
