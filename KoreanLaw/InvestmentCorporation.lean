import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국투자공사법 -/

namespace KoreanLaw.InvestmentCorporation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«자산위탁» : LegalTerm .investmentCorporation :=
  ⟨"자산위탁", "제2조", "이 법에서 “자산위탁”이라 함은 정부ㆍ한국은행 또는 「국가재정법」에 의한 기금의 관리주체(이하 “위탁기관”이라 한다)가 보유하는 자산의 운용을 한국투자공사(이하 “공사”라 한다)에 맡기고, 그 운용에 대한 대가로 공사에 수수료를 지급하는 것을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .investmentCorporation :=
  ⟨"운영위원회", "제9조제1항", .required, "공사의 운영에 관한 기본방침을 수립하고, 경영성과의 평가 등을 심의하기 위하여 공사에 운영위원회(이하 “운영위원회”라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«민간위원후보추천위원회» : Institution .investmentCorporation :=
  ⟨"민간위원후보추천위원회", "제14조제1항", .required, "민간위원후보를 추천하기 위하여 공사에 민간위원후보추천위원회를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«사장추천위원회» : Institution .investmentCorporation :=
  ⟨"사장추천위원회", "제18조제1항", .required, "운영위원회는 사장후보 추천을 위하여 사장추천위원회(이하 “추천위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제2항. 한국투자공사의 준법감시인 최소 인원. -/
abbrev complianceOfficers (officers : Nat) : Prop :=
  1 ≤ officers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 운영위원회의 구성 중 ‘12인 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 12

/-- 제10조제2항제2호. 운영위원회의 구성 중 ‘6인 이내’. -/
abbrev bound10p2i2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제11조제1항제1호. 민간위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제1항제2호. 민간위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제1항제3호. 민간위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound11p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제2항. 민간위원의 자격요건 중 ‘3년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제4항. 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes12p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제12조제6항. 운영 중 ‘3인 이내’. -/
abbrev bound12p6 (people : Nat) : Prop :=
  people ≤ 3

/-- 제14조제2항. 민간위원후보추천위원회 중 ‘6인 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제15조. 임원 중 ‘5인 이내’. -/
abbrev bound15 (people : Nat) : Prop :=
  people ≤ 5

/-- 제16조제1항. 임원의 자격요건 중 ‘10년 이상’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제2항. 임원의 자격요건 중 ‘10년 이상’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제3항제1호. 임원의 자격요건 중 ‘10년 이상’. -/
abbrev bound16p3i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제3항제2호. 임원의 자격요건 중 ‘10년 이상’. -/
abbrev bound16p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제26조제2항. 내부통제기준 중 ‘1인 이상’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제34조의2제2호. 손익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio34s2i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제40조. 벌칙 중 ‘2년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InvestmentCorporation
