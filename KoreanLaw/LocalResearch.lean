import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방자치단체출연 연구원의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.LocalResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«지방자치단체출연 연구원» : LegalTerm .localResearch :=
  ⟨"지방자치단체출연 연구원", "제2조", "이 법에서 “지방자치단체출연 연구원”이란 지방자치단체 등이 출연(出捐)ㆍ보조하고, 연구를 주된 목적으로 수행하는 연구원을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«지방연구원_제4조제1항» : Institution .localResearch :=
  ⟨"지방연구원", "제4조제1항", .optional, "특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)에 지방연구원을 둘 수 있다."⟩

/-- 제4조제2항. 설치 선언. -/
def «설치».«지방연구원_제4조제2항» : Institution .localResearch :=
  ⟨"지방연구원", "제4조제2항", .optional, "제1항에도 불구하고 인구(「주민등록법」에 따라 등록된 주민 수를 말한다) 50만 이상의 시(이하 “대도시”라 한다)에도 지방연구원을 둘 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«지방연구원협의회» : Institution .localResearch :=
  ⟨"지방연구원협의회", "제20조제1항", .optional, "지방연구원은 지방연구원 상호간의 정보교류, 연구실적의 상호활용, 공동연구사업 등을 하기 위하여 해당 시ㆍ도지사 또는 대도시 시장의 승인을 받아 관계 지방연구원 간 지방연구원협의회(이하 “협의회”라 한다)를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조. 설립목적에 현저히 위배되는 행위가 지속된 지방연구원 해산 의결의 재적이사 기준과 서면 금지. -/
abbrev dissolution (sustainedBreach written : Prop) (board votes : Nat) : Prop :=
  sustainedBreach ∧ board > 0 ∧ votes ≤ board ∧ 2 * votes ≥ board ∧ ¬written

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 임원 등 중 ‘30명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제11조제1항. 이사회의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 이사회의 운영 중 ‘20일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제21조. 해산 중 ‘2분의 1 이상’. -/
abbrev ratio21 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.LocalResearch
