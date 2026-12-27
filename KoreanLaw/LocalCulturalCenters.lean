import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방문화원진흥법 -/

namespace KoreanLaw.LocalCulturalCenters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«지방문화원» : LegalTerm .localCulturalCenters :=
  ⟨"지방문화원", "제2조", "이 법에서 “지방문화원”이란 지역문화의 진흥을 위한 지역문화사업을 수행하기 위하여 이 법에 따라 설립된 법인을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«한국문화원연합회» : Institution .localCulturalCenters :=
  ⟨"한국문화원연합회", "제12조제1항", .optional, "지방문화원은 지방문화원의 균형발전과 지방문화원 간의 상호협조 및 공동이익 증진을 위하여 문화체육관광부장관의 인가를 받아 한국문화원연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2제1항. 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제3항. 기본계획의 수립 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation3s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의2제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual3s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조제5항. 지방문화원의 설립 중 ‘20일 이내’. -/
abbrev bound4p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제7조제1항. 임원 중 ‘5명 이상 30명 이하’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 30

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocalCulturalCenters
