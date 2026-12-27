import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 숙련기술장려법 -/

namespace KoreanLaw.SkilledWorkers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«숙련기술» : LegalTerm .skilledWorkers :=
  ⟨"숙련기술", "제2조제1호", "“숙련기술”이란 산업 현장에서 업무를 잘 수행하는 데에 필요한 기술로서 해당 업무에 관한 지속적인 경험과 학습을 통하여 얻어지는 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대한민국명장» : LegalTerm .skilledWorkers :=
  ⟨"대한민국명장", "제2조제2호", "“대한민국명장”이란 산업 현장에서 최고 수준의 숙련기술을 보유한 기술자로서 산업 현장에 장기간 종사함으로써 숙련기술 발전 및 숙련기술자의 지위 향상에 크게 공헌한 사람 중에서 이 법에 따라 선정된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기능경기대회» : LegalTerm .skilledWorkers :=
  ⟨"기능경기대회", "제2조제3호", "“기능경기대회”란 국내기능경기대회 및 국제기능올림픽대회를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 숙련기술장려기본계획 수립·시행 주기와 선행 협의·심의. -/
abbrev plan (years : Nat) (consulted reviewed adopted implemented : Prop) : Prop :=
  years = 5 ∧ consulted ∧ reviewed ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 숙련기술장려기본계획의 수립 및 시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 숙련기술장려기본계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제2항. 숙련기술자 등 정보관리체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 대한민국명장의 선정 및 우대 등 중 각 호의 결합(모두). -/
abbrev allItems11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제1항제1호. 대한민국명장의 선정 및 우대 등 중 ‘15년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제13조제1항. 숙련기술전수자의 선정 및 지원 등 중 ‘15년 이상’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제18조의2제1항. 숙련기술인의 날 중 ‘매년’의 주기. -/
abbrev annual18s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SkilledWorkers
