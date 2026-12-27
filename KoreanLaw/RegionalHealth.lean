import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역보건법 -/

namespace KoreanLaw.RegionalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역보건의료기관» : LegalTerm .regionalHealth :=
  ⟨"지역보건의료기관", "제2조제1호", "“지역보건의료기관”이란 지역주민의 건강을 증진하고 질병을 예방ㆍ관리하기 위하여 이 법에 따라 설치ㆍ운영하는 보건소, 보건의료원, 보건지소 및 건강생활지원센터를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역보건의료서비스» : LegalTerm .regionalHealth :=
  ⟨"지역보건의료서비스", "제2조제2호", "“지역보건의료서비스”란 지역주민의 건강을 증진하고 질병을 예방ㆍ관리하기 위하여 지역보건의료기관이 직접 제공하거나 보건의료 관련기관ㆍ단체를 통하여 제공하는 서비스로서 보건의료인(「보건의료기본법」 제3조제3호에 따른 보건의료인을 말한다. 이하 같다)이 행하는 모든 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보건의료 관련기관ㆍ단체» : LegalTerm .regionalHealth :=
  ⟨"보건의료 관련기관ㆍ단체", "제2조제3호", "“보건의료 관련기관ㆍ단체”란 지역사회 내에서 공중(公衆) 또는 특정 다수인을 위하여 지역보건의료서비스를 제공하는 의료기관, 약국, 보건의료인 단체 등을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«지역보건의료심의위원회» : Institution .regionalHealth :=
  ⟨"지역보건의료심의위원회", "제6조제1항", .required, "지역보건의료에 관한 다음 각 호의 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ도(이하 “시ㆍ도”라 한다) 및 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구(구는 자치구를 말하며, 이하 “시ㆍ군ㆍ구”라 한다)에 지역보건의료심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 지역사회 건강실태조사 등 지역보건의료의 실태조사에 관한 사항\n2. 지역보건의료계획 및 연차별 시행계획의 수립ㆍ시행 및 평가에 관한 사항\n3. 지역보건의료계획의 효율적 시행을 위하여 보건의료 관련기관ㆍ단체, 학교, 직장 등과의 협력이 필요한 사항\n4. 그 밖에 지역보건의료시책의 추진을 위하여 필요한 사항"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«보건소» : Institution .regionalHealth :=
  ⟨"보건소", "제10조제1항", .qualified, "지역주민의 건강을 증진하고 질병을 예방ㆍ관리하기 위하여 시ㆍ군ㆍ구에 1개소의 보건소(보건의료원을 포함한다. 이하 같다)를 설치한다. 다만, 시ㆍ군ㆍ구의 인구가 30만 명을 초과하는 등 지역주민의 보건의료를 위하여 특별히 필요하다고 인정되는 경우에는 대통령령으로 정하는 기준에 따라 해당 지방자치단체의 조례로 보건소를 추가로 설치할 수 있다."⟩

/-- 제13조. 설치 선언. -/
def «설치».«보건지소» : Institution .regionalHealth :=
  ⟨"보건지소", "제13조", .optional, "지방자치단체는 보건소의 업무수행을 위하여 필요하다고 인정하는 경우에는 대통령령으로 정하는 기준에 따라 해당 지방자치단체의 조례로 보건소의 지소(이하 “보건지소”라 한다)를 설치할 수 있다."⟩

/-- 제14조. 설치 선언. -/
def «설치».«건강생활지원센터» : Institution .regionalHealth :=
  ⟨"건강생활지원센터", "제14조", .optional, "지방자치단체는 보건소의 업무 중에서 특별히 지역주민의 만성질환 예방 및 건강한 생활습관 형성을 지원하는 건강생활지원센터를 대통령령으로 정하는 기준에 따라 해당 지방자치단체의 조례로 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 위원장 포함 정원과 위원장 자격. 제4항의 대체위원회에는 조례를 적용한다. -/
abbrev composition (heads total : Nat) (substitute : Bool) (properDeputy byOrdinance : Prop) : Prop
    :=
  heads = 1 ∧ heads ≤ total ∧ total ≤ 20 ∧ (if substitute then byOrdinance else properDeputy)

/-- 제10조제1항. 시·군·구별 보건소 기본 설치와 추가 요건. 인구가 30만 명을 초과한다는 사실만으로 추가 설치를 의무화하지 않는다. -/
abbrev healthCenters (count : Nat) (specialNeed decreeCriteria ordinance : Prop) : Prop :=
  1 ≤ count ∧ (1 < count → specialNeed ∧ decreeCriteria ∧ ordinance)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 지역사회 건강실태조사 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 자료 또는 정보의 처리 및 이용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 자료 또는 정보의 처리 및 이용 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 지역보건의료심의위원회 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제2항. 지역보건의료심의위원회 중 ‘2명 이상’. -/
abbrev bound6p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제1항. 지역보건의료계획의 수립 등 중 ‘4년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 4

/-- 제7조제2항. 지역보건의료계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제6항. 지역보건의료계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제3항. 지역보건의료서비스의 신청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제3항. 신청에 따른 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제2항. 비용의 보조 중 ‘3분의 2 이내’. -/
abbrev ratio24p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 2 * base

/-- 제24조제2항. 비용의 보조 중 ‘2분의 1 이내’. -/
abbrev ratio24p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제32조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.RegionalHealth
