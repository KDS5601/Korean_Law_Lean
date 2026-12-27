import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노인ㆍ장애인 등 사회복지시설의 급식안전 지원에 관한 법률 -/

namespace KoreanLaw.MealSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«취약계층» : LegalTerm .mealSupport :=
  ⟨"취약계층", "제2조제1호", "\"취약계층\"이란 「사회복지사업법」 제2조제4호의 사회복지시설에 거주하거나 해당 시설을 이용하는 노인ㆍ장애인 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회복지급식소» : LegalTerm .mealSupport :=
  ⟨"사회복지급식소", "제2조제2호", "\"사회복지급식소\"란 취약계층에게 비영리 목적으로 단체급식을 제공하는 사회복지시설의 급식소를 말한다. 다만, 「어린이 식생활안전관리 특별법」 제21조제1항 각 호의 어느 하나에 해당하는 급식소는 제외한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«사회복지급식관리지원센터» : Institution .mealSupport :=
  ⟨"사회복지급식관리지원센터", "제5조제1항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)은 사회복지급식소의 위생 및 영양관리를 지원하기 위하여 사회복지급식관리지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«중앙사회복지급식관리지원센터» : Institution .mealSupport :=
  ⟨"중앙사회복지급식관리지원센터", "제6조제1항", .optional, "식품의약품안전처장은 사회복지급식관리지원센터의 통합 운영ㆍ관리와 사회복지급식소의 위생 및 영양관리 지원을 위하여 다음 각 호의 업무를 수행하는 중앙사회복지급식관리지원센터를 설치ㆍ운영할 수 있다.\n1. 취약계층 단체급식을 위한 식단 및 조리법 개발ㆍ보급\n2. 취약계층 단체급식의 위생 및 영양관리에 관한 교육자료 등의 연구ㆍ개발\n3. 사회복지급식관리지원센터 종사자에 대한 교육ㆍ훈련\n4. 사회복지급식관리지원센터 정보관리시스템의 구축ㆍ운영\n5. 취약계층 단체급식의 위생 및 영양관리에 관한 정보 제공 및 홍보\n6. 그 밖에 식품의약품안전처장이 정하는 취약계층 단체급식의 위생 및 영양관리에 관한 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 식품의약품안전처장의 재량적 지도·점검 등 실시 시 연간 횟수와 대상. -/
abbrev inspection (annualCount : Nat) (center supportedFacilities : Prop) : Prop :=
  1 ≤ annualCount ∧ center ∧ supportedFacilities

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 사회복지급식관리지원센터 등 감독ㆍ지도 중 ‘1회 이상’. -/
abbrev bound7p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제7조제2항. 사회복지급식관리지원센터 등 감독ㆍ지도 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.MealSupport
