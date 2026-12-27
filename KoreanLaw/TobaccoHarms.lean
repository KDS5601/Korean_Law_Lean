import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 담배의 유해성 관리에 관한 법률 -/

namespace KoreanLaw.TobaccoHarms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«담배» : LegalTerm .tobaccoHarms :=
  ⟨"담배", "제2조제1호", "“담배”란 「담배사업법」 제2조에 따른 담배를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«제조자등» : LegalTerm .tobaccoHarms :=
  ⟨"제조자등", "제2조제2호", "“제조자등”이란 「담배사업법」에 따른 담배의 제조업자 또는 수입판매업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«담배첨가물» : LegalTerm .tobaccoHarms :=
  ⟨"담배첨가물", "제2조제3호", "“담배첨가물”이란 제조장에서 담배를 제조하는 과정에서 연초 및 니코틴 용액 이외에 첨가하는 일체의 물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«담배배출물» : LegalTerm .tobaccoHarms :=
  ⟨"담배배출물", "제2조제4호", "“담배배출물”이란 담배로부터 생성되거나 방출되는 연기 또는 증기를 포함한 일체의 물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«담배성분» : LegalTerm .tobaccoHarms :=
  ⟨"담배성분", "제2조제5호", "“담배성분”이란 담배(담배첨가물을 포함한다. 이하 같다) 및 담배배출물에 포함된 성분을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«유해성» : LegalTerm .tobaccoHarms :=
  ⟨"유해성", "제2조제6호", "“유해성”이란 독성 등 사람의 건강에 해로운 영향을 미치는 물질 고유의 성질을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«유해성분» : LegalTerm .tobaccoHarms :=
  ⟨"유해성분", "제2조제7호", "“유해성분”이란 담배성분 중 유해성이 있는 물질로서 제11조제2항에 따라 식품의약품안전처장이 고시한 성분을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«담배의 유해성 관리» : LegalTerm .tobaccoHarms :=
  ⟨"담배의 유해성 관리", "제2조제8호", "“담배의 유해성 관리”란 유해성분의 종류와 함유량을 분석하여 유해성분 정보를 공개하고, 유해성분 정보를 금연정책에 활용하는 등의 제반활동을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«담배유해성관리정책위원회» : Institution .tobaccoHarms :=
  ⟨"담배유해성관리정책위원회", "제9조제1항", .required, "담배의 유해성 관리에 관한 다음 각 호의 사항을 심의하기 위하여 「인체적용제품의 위해성평가에 관한 법률」 제8조제6항에 따른 위해성평가정책위원회의 특별위원회로 담배유해성관리정책위원회(이하 “정책위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획\n2. 유해성분의 검사방법에 관한 사항\n3. 제11조제2항에 따른 검사대상이 되는 유해성분의 범위 및 기준에 관한 사항\n4. 제14조에 따른 유해성분 정보의 공개 범위 및 방법에 관한 사항\n5. 그 밖에 위원장이 담배의 유해성 관리를 위하여 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 취소 처분일부터 2년 미경과 시 검사기관 재지정 금지. -/
abbrev redesignation (cancelled twoYearsPassed designated : Prop) : Prop :=
  cancelled ∧ ¬twoYearsPassed → ¬designated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 담배의 유해성 관리에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 담배의 유해성 관리에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제2항. 계획 수립 등의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 담배유해성관리정책위원회의 구성ㆍ운영 중 ‘15명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제4항. 담배유해성관리정책위원회의 구성ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 유해성분의 정기검사 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 유해성분의 정기검사 중 ‘2년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 2

/-- 제16조제3항. 담배 검사기관의 지정 중 ‘1개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조제1항. 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 지정취소 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제4호. 지정취소 중 ‘1개월 이내’. -/
abbrev bound17p1i4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TobaccoHarms
