import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한옥 등 건축자산의 진흥에 관한 법률 -/

namespace KoreanLaw.Hanok

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건축자산» : LegalTerm .hanok :=
  ⟨"건축자산", "제2조제1호", "“건축자산”이란 현재와 미래에 유효한 사회적ㆍ경제적ㆍ경관적 가치를 지닌 것으로서 한옥 등 고유의 역사적ㆍ문화적 가치를 지니거나 국가의 건축문화 진흥 및 지역의 정체성 형성에 기여하고 있는 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 「문화유산의 보존 및 활용에 관한 법률」 및 「근현대문화유산의 보존 및 활용에 관한 법률」에 따라 지정ㆍ등록된 문화유산 또는 「자연유산의 보존 및 활용에 관한 법률」에 따라 지정된 자연유산은 제외한다.\n가. 「건축법」 제2조제1항제2호에 따른 건축물\n나. 「건축기본법」 제3조제2호에 따른 공간환경\n다. 「국토의 계획 및 이용에 관한 법률」 제2조제6호의 기반시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한옥» : LegalTerm .hanok :=
  ⟨"한옥", "제2조제2호", "“한옥”이란 주요 구조가 기둥ㆍ보 및 한식지붕틀로 된 목구조로서 우리나라 전통양식이 반영된 건축물 및 그 부속건축물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한옥건축양식» : LegalTerm .hanok :=
  ⟨"한옥건축양식", "제2조제3호", "“한옥건축양식”이란 한옥의 형태와 구조를 갖추거나 또는 이를 현대적인 재료와 기술을 사용하여 건축한 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 건축자산 진흥 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제40조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국가한옥센터의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 건축자산 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 건축자산 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제1항. 건축자산 진흥 시행계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 우수건축자산의 등록 중 ‘4분의 1 이상’. -/
abbrev ratio10p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제13조제1항. 우수건축자산의 증축ㆍ개축 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 우수건축자산의 증축ㆍ개축 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 건축자산 진흥구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 건축자산 진흥구역의 변경 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 건축자산 진흥구역 관리계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 건축자산 진흥구역 관리계획 입안의 제안 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Hanok
