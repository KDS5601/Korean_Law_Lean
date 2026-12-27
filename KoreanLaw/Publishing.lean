import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 출판문화산업 진흥법 -/

namespace KoreanLaw.Publishing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«출판» : LegalTerm .publishing :=
  ⟨"출판", "제2조제1호", "\"출판\"이란 저작물 등을 종이나 전자적 매체에 실어 편집ㆍ복제하여 간행물(전자적 매체를 이용하여 발행하는 경우에는 전자출판물만 해당한다)을 발행하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«출판사» : LegalTerm .publishing :=
  ⟨"출판사", "제2조제2호", "\"출판사\"란 출판을 업(業)으로 하는 인적ㆍ물적 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«간행물» : LegalTerm .publishing :=
  ⟨"간행물", "제2조제3호", "\"간행물\"이란 종이나 전자적 매체에 실어 읽거나 보거나 들을 수 있게 만든 것으로 저자, 발행인, 발행일, 그 밖에 대통령령으로 정하는 기록 사항을 표시한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자출판물» : LegalTerm .publishing :=
  ⟨"전자출판물", "제2조제4호", "\"전자출판물\"이란 이 법에 따라 신고한 출판사가 저작물 등의 내용을 전자적 매체에 실어 이용자가 컴퓨터 등 정보처리장치를 이용하여 그 내용을 읽거나 보거나 들을 수 있게 발행한 전자책 등의 간행물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외국간행물» : LegalTerm .publishing :=
  ⟨"외국간행물", "제2조제5호", "\"외국간행물\"이란 외국(북한을 포함한다. 이하 같다)에서 출판된 간행물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«배포» : LegalTerm .publishing :=
  ⟨"배포", "제2조제6호", "\"배포\"란 일반인에게 대가를 받거나 받지 아니하고 간행물을 양도(讓渡)하거나 빌려 주거나 전시하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«출판문화산업» : LegalTerm .publishing :=
  ⟨"출판문화산업", "제2조제7호", "\"출판문화산업\"이란 간행물의 출판ㆍ유통산업 및 그에 밀접히 연관된 산업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«유해간행물» : LegalTerm .publishing :=
  ⟨"유해간행물", "제2조제8호", "\"유해간행물\"이란 국가의 안전이나 공공질서 또는 인간의 존엄성을 뚜렷이 해치는 등 반국가적ㆍ반사회적ㆍ반윤리적인 내용의 유해한 간행물로서 제17조에 따른 간행물윤리위원회가 제19조제1항에 따라 심의ㆍ결정한 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«서점» : LegalTerm .publishing :=
  ⟨"서점", "제2조제9호", "\"서점\"이란 간행물을 최종소비자에게 판매하는 상행위를 업으로 하는 장소ㆍ시설 또는 정보통신설비를 이용하여 재화 등을 거래할 수 있도록 설정된 가상의 영업장을 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«한국출판문화산업진흥원» : Institution .publishing :=
  ⟨"한국출판문화산업진흥원", "제16조제1항", .required, "출판문화산업의 진흥ㆍ발전을 효율적으로 지원하기 위하여 한국출판문화산업진흥원(이하 \"진흥원\"이라 한다)을 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«간행물윤리위원회» : Institution .publishing :=
  ⟨"간행물윤리위원회", "제17조제1항", .required, "간행물의 윤리적ㆍ사회적 책임을 구현하고 간행물의 유해성 여부를 심의하기 위하여 진흥원에 간행물윤리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .publishing :=
  ⟨"소위원회", "제20조제1항", .optional, "위원회의 심의를 효율적이고 전문적으로 수행하기 위하여 필요한 경우에는 분야별로 소위원회를 둘 수 있다."⟩

/-- 제22조제8항. 정의 선언. -/
def «정의».«경제상의 이익» : LegalTerm .publishing :=
  ⟨"경제상의 이익", "제22조제8항", "제5항에서 \"경제상의 이익\"이란 간행물의 거래에 부수하여 소비자에게 제공되는 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 물품\n2. 마일리지(판매가의 일정 비율에 해당하는 점수 등을 말한다)\n3. 할인권\n4. 상품권\n5. 제1호부터 제4호까지에서 규정한 것 외에 소비자가 일반적으로 대가를 지급하지 아니하고는 취득할 수 없는 것이라고 인정되는 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제5항. 가격할인 10%, 할인과 경제상 이익 합계 15% 상한(원). 제6항ㆍ제7항은 별도. -/
abbrev ordinarySale (listPrice discount benefits : Nat) : Prop :=
  100 * discount ≤ 10 * listPrice ∧ 100 * (discount + benefits) ≤ 15 * listPrice

/-- 제22조제6항. 국가ㆍ지자체ㆍ공공기관ㆍ공공도서관에 판매할 때 가격할인만 허용(원). -/
abbrev publicSale (listPrice discount benefits : Nat) : Prop :=
  100 * discount ≤ 10 * listPrice ∧ benefits = 0

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제1항. 출판문화산업 진흥계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 출판문화산업 진흥계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제11조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2. 진흥원의 정관 중 각 호의 결합(모두). -/
abbrev allItems16s2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제16조의3제1항. 진흥원의 임원 중 ‘9명 이내’. -/
abbrev bound16s3p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제17조제2항. 간행물윤리위원회의 설치 등 중 ‘10명 이상 20명 이하’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제19조제1항. 간행물의 유해성 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제7항. 간행물 정가 표시 및 판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item2 item3 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5

/-- 제22조제8항. 간행물 정가 표시 및 판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 불법복제간행물등의 수거ㆍ폐기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle27s2 (years : Nat) : Prop :=
  years = 3

/-- 제27조의3. 벌칙 중 ‘2년 이하’. -/
abbrev bound27s3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조의3. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27s3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제27조의4. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27s4 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Publishing
