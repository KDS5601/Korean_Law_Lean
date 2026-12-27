import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화훼산업 발전 및 화훼문화 진흥에 관한 법률 -/

namespace KoreanLaw.Floriculture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화훼» : LegalTerm .floriculture :=
  ⟨"화훼", "제2조제1호", "\"화훼(花卉)\"란 관상용, 가공용 등으로 활용하기 위하여 재배하는 식물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«화훼산업» : LegalTerm .floriculture :=
  ⟨"화훼산업", "제2조제2호", "\"화훼산업\"이란 화훼의 품종육성, 재배, 가공, 유통, 판매 및 이와 관련된 교육, 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«화훼문화» : LegalTerm .floriculture :=
  ⟨"화훼문화", "제2조제3호", "\"화훼문화\"란 화훼와 관련하여 변화ㆍ발전되어온 유형ㆍ무형의 생활양식을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 화훼산업육성 종합계획의 수립 및 시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제20조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제18조제3항에 따라 농림축산식품부장관이 위탁한 업무에 종사하는 기관ㆍ단체 등의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 화훼산업육성 종합계획의 수립 및 시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 화훼산업육성 종합계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 화훼산업육성 종합계획의 수립 및 시행 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립 및 시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 시행계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 시행계획의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 통계 작성 및 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 화훼산업 진흥지역 지정 및 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 화훼문화진흥 전담기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 화훼문화진흥 전담기관 중 ‘6개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제3항제3호. 화훼문화진흥 전담기관 중 ‘1년 이상’. -/
abbrev bound11p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Floriculture
