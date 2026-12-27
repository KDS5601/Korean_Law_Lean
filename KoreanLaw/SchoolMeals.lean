import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교급식법 -/

namespace KoreanLaw.SchoolMeals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교급식» : LegalTerm .schoolMeals :=
  ⟨"학교급식", "제2조제1호", "“학교급식”이라 함은 제1조의 목적을 달성하기 위하여 제4조의 규정에 따른 학교 또는 학급의 학생을 대상으로 학교의 장이 실시하는 급식을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교급식공급업자» : LegalTerm .schoolMeals :=
  ⟨"학교급식공급업자", "제2조제2호", "“학교급식공급업자”라 함은 제15조의 규정에 따라 학교의 장과 계약에 의하여 학교급식에 관한 업무를 위탁받아 행하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«급식에 관한 경비» : LegalTerm .schoolMeals :=
  ⟨"급식에 관한 경비", "제2조제3호", "“급식에 관한 경비”라 함은 학교급식을 위한 식품비, 급식운영비 및 급식시설ㆍ설비비를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학교급식종사자» : LegalTerm .schoolMeals :=
  ⟨"학교급식종사자", "제2조제4호", "“학교급식종사자”란 제6조에 따른 급식시설을 이용하여 조리업무 등에 종사하는 「식품위생법」 제53조제1항에 따른 조리사, 조리실무사 등을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«학교급식위원회» : Institution .schoolMeals :=
  ⟨"학교급식위원회", "제5조제1항", .required, "교육감은 학교급식에 관한 다음 각 호의 사항을 심의하기 위하여 그 소속하에 학교급식위원회를 둔다.\n1. 제3조의2제3항에 따른 학교급식에 관한 시행계획\n2. 제9조의 규정에 따른 급식에 관한 경비 및 식재료 등의 지원\n3. 그 밖에 학교급식의 운영 및 지원에 관한 사항으로서 교육감이 필요하다고 인정하는 사항"⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«학교급식지원심의위원회» : Institution .schoolMeals :=
  ⟨"학교급식지원심의위원회", "제5조제3항", .optional, "특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사 및 시장ㆍ군수ㆍ자치구의 구청장은 제8조제4항의 규정에 따른 학교급식 지원에 관한 중요사항을 심의하기 위하여 그 소속하에 학교급식지원심의위원회를 둘 수 있다."⟩

/-- 제5조제4항. 설치 선언. -/
def «설치».«학교급식지원센터» : Institution .schoolMeals :=
  ⟨"학교급식지원센터", "제5조제4항", .optional, "특별자치도지사ㆍ시장ㆍ군수ㆍ자치구의 구청장은 우수한 식자재 공급 등 학교급식을 지원하기 위하여 그 소속하에 학교급식지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 학교급식에 관한 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 학교급식에 관한 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제3조의2제3항. 학교급식에 관한 기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual3s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조. 학교급식 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항. 영양교사의 배치 등 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제2항. 급식에 관한 경비의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 품질 및 안전을 위한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제23조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제23조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제23조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SchoolMeals
