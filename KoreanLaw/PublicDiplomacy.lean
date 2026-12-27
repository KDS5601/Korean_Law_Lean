import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공외교법 -/

namespace KoreanLaw.PublicDiplomacy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«공공외교» : LegalTerm .publicDiplomacy :=
  ⟨"공공외교", "제2조", "이 법에서 “공공외교”란 국가가 직접 또는 지방자치단체 및 민간부문과 협력하여 문화, 지식, 정책 등을 통하여 대한민국에 대한 외국 국민들의 이해와 신뢰를 증진시키는 외교활동을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«공공외교위원회» : Institution .publicDiplomacy :=
  ⟨"공공외교위원회", "제8조제1항", .required, "공공외교 정책의 종합적ㆍ체계적 추진을 위한 주요사항을 심의ㆍ조정하기 위하여 외교부장관 소속으로 공공외교위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 외교부장관의 관계 중앙행정기관장·시도지사 협의와 기본계획 수립 주기. -/
abbrev diplomacyPlan (consultedAgencies consultedGovernors : Prop) (intervalYears : Nat) : Prop :=
  consultedAgencies ∧ consultedGovernors ∧ intervalYears = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 공공외교 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 공공외교 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제1항. 공공외교 시행계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 공공외교 시행계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 공공외교 시행계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 공공외교위원회 중 ‘20명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제11조제2항. 공공외교 종합정보시스템 구축ㆍ운영 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual13 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.PublicDiplomacy
