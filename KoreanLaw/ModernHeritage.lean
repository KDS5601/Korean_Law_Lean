import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 근현대문화유산의 보존 및 활용에 관한 법률 -/

namespace KoreanLaw.ModernHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«근현대문화유산» : LegalTerm .modernHeritage :=
  ⟨"근현대문화유산", "제2조제1호", "“근현대문화유산”이란 개항기 전후부터 현재에 이르는 동안 형성된 문화유산 중 역사적ㆍ예술적ㆍ사회적 또는 학술적인 가치가 인정되어 특별히 보존할 필요가 있는 것으로서 다음 각 목의 것을 말한다. 다만, 「문화유산의 보존 및 활용에 관한 법률」에 따라 지정된 문화유산은 제외한다.\n가. 근현대부동산유산: 시설물ㆍ건축물, 무덤ㆍ터ㆍ유적지, 가로ㆍ경관 등\n나. 근현대동산유산: 회화ㆍ조각ㆍ공예품, 문서ㆍ서적, 의복ㆍ기념품ㆍ생활용품, 기계ㆍ기구ㆍ도구 등"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록문화유산» : LegalTerm .modernHeritage :=
  ⟨"등록문화유산", "제2조제2호", "“등록문화유산”이란 근현대문화유산 중 다음 각 목의 구분에 따라 등록한 것을 말한다.\n가. 국가등록문화유산: 국가유산청장이 제6조제1항에 따라 등록한 근현대문화유산\n나. 시ㆍ도등록문화유산: 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)가 제39조제1항에 따라 등록한 근현대문화유산"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«근현대문화유산지구» : LegalTerm .modernHeritage :=
  ⟨"근현대문화유산지구", "제2조제3호", "“근현대문화유산지구”란 등록문화유산(근현대부동산유산에 한정한다)이 있는 지역으로 주변지역과 함께 보존 및 활용할 필요가 있어 국가유산청장이 제33조제1항에 따라 지정한 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«예비문화유산» : LegalTerm .modernHeritage :=
  ⟨"예비문화유산", "제2조제4호", "“예비문화유산”이란 근현대문화유산 중 장래 등록문화유산으로 등록될 가능성이 높아 특별히 보존 및 활용할 필요가 있어 국가유산청장이 제44조제1항에 따라 선정한 근현대문화유산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제59조. 국가ㆍ시도 등록문화유산 부정 등록에 대한 형의 상한. -/
abbrev fraud (improperRegistration national provincial imprisonment : Prop) (years : Nat) : Prop :=
  improperRegistration ∧ (national ∨ provincial) → imprisonment ∧ years ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 국가등록문화유산의 등록 중 ‘50년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 50

/-- 제6조제1항. 국가등록문화유산의 등록 중 ‘50년 이상’. -/
abbrev bound6p1n2 (years : Nat) : Prop :=
  years ≥ 50

/-- 제10조제3항. 임시국가등록문화유산 중 ‘6개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제1항. 국가등록문화유산의 신고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제1항. 현상변경의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 현상변경 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 현상변경 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 등록 말소의 고시 및 통지 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제3항. 수출 및 반출 등의 금지 중 ‘2년 이내’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항. 근현대문화유산지구 구역의 변경 및 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 근현대문화유산지구 활용계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 근현대문화유산지구의 지정 및 활용계획 수립의 제안 중 각 호의 결합(모두). -/
abbrev allItems36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제42조제1항. 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 보고 등 중 ‘15일 이내’. -/
abbrev bound42p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제47조제1항. 예비문화유산의 선정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 예비문화유산의 선정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항제3호. 예비문화유산의 선정 취소 등 중 ‘50년 이상’. -/
abbrev bound47p2i3 (years : Nat) : Prop :=
  years ≥ 50

/-- 제58조제1항. 무허가수출 등의 죄 중 ‘5년 이상’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제2항. 무허가수출 등의 죄 중 ‘3년 이상’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제59조. 허위 등록 등 유도죄 중 ‘3년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제1항. 무허가 행위 등의 죄 중 ‘2년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조제1항. 무허가 행위 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제61조. 관리행위 방해 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조. 관리행위 방해 등의 죄 중 ‘1년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 1

/-- 제61조. 관리행위 방해 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제62조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.ModernHeritage
