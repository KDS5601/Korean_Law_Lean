import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 외식산업 진흥법 -/

namespace KoreanLaw.Restaurants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«외식» : LegalTerm .restaurants :=
  ⟨"외식", "제2조제1호", "“외식”이란 가정에서 취사(炊事)를 통하여 음식을 마련하지 아니하고 음식점 등에서 음식을 사서 이루어지는 식사형태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외식상품» : LegalTerm .restaurants :=
  ⟨"외식상품", "제2조제2호", "“외식상품”이란 외식을 위하여 판매가 가능하도록 생산한 제품 및 외식과 관련된 서비스, 교육훈련, 운영체계, 상표ㆍ서비스표 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외식산업» : LegalTerm .restaurants :=
  ⟨"외식산업", "제2조제3호", "“외식산업”이란 외식상품의 기획ㆍ개발ㆍ생산ㆍ유통ㆍ소비ㆍ수출ㆍ수입ㆍ가맹사업 및 이에 관련된 서비스를 행하는 산업과 그 밖에 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외식사업» : LegalTerm .restaurants :=
  ⟨"외식사업", "제2조제4호", "“외식사업”이란 외식산업과 관련된 경제활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외식사업자» : LegalTerm .restaurants :=
  ⟨"외식사업자", "제2조제5호", "“외식사업자”란 외식사업을 영위하는 자를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .restaurants :=
  ⟨"사업자단체", "제12조제1항", .optional, "외식사업자는 외식산업의 진흥을 위하여 농림축산식품부장관의 인가를 받아 사업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 외식산업 진흥 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제19조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제18조에 따라 권한 또는 업무를 위탁받은 사무에 종사하는 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 외식산업 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 외식산업 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제7항. 외식산업 진흥 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제4항. 외식산업 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제4항. 외식산업 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제5항. 우수 외식업 지구의 지정 및 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 우수 외식사업자의 지정 및 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Restaurants
