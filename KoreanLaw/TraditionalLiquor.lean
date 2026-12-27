import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통주 등의 산업진흥에 관한 법률 -/

namespace KoreanLaw.TraditionalLiquor

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«술» : LegalTerm .traditionalLiquor :=
  ⟨"술", "제2조제1호", "“술”이란 「주세법」 제3조제1호에 따른 알코올분(分) 1도 이상의 음료(용해하여 음료로 할 수 있는 분말상태의 것을 포함하되, 「약사법」에 따른 의약품으로서 알코올분 6도 미만의 것은 제외한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전통주» : LegalTerm .traditionalLiquor :=
  ⟨"전통주", "제2조제2호", "“전통주”란 다음 각 목에 해당하는 술을 말한다.\n가. 「무형유산의 보전 및 진흥에 관한 법률」에 따라 지정된 주류부문의 국가무형유산 또는 시ㆍ도무형유산의 보유자가 「주류 면허 등에 관한 법률」 제3조에 따라 면허를 받아 제조한 술\n나. 「식품산업진흥법」에 따라 지정된 주류부문의 대한민국식품명인이 「주류 면허 등에 관한 법률」 제3조에 따라 면허를 받아 제조한 술\n다. 「농업ㆍ농촌 및 식품산업 기본법」 제3조에 따른 농업경영체 및 생산자단체와 「수산업ㆍ어촌 발전 기본법」 제3조에 따른 어업경영체 및 생산자단체가 직접 생산하거나 제조장 소재지 관할 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구(자치구를 말한다. 이하 같다) 및 그 인접 특별자치시ㆍ시ㆍ군ㆍ구에서 생산한 농산물을 주원료로 제조한 술로서 제8조에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)의 제조면허 추천을 받아 「주류 면허 등에 관한 법률」 제3조에 따라 면허를 받아 제조한 술(이하 “지역특산주”라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전통주 등» : LegalTerm .traditionalLiquor :=
  ⟨"전통주 등", "제2조제3호", "“전통주 등”이란 다음 각 목에 해당하는 술을 말한다.\n가. 전통주\n나. 예로부터 전승되어 오는 원리를 계승ㆍ발전시켜 진흥이 필요하다고 인정하여 농림축산식품부장관이 정한 술"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«주원료» : LegalTerm .traditionalLiquor :=
  ⟨"주원료", "제2조제4호", "“주원료”란 제조하려는 술의 제품 특성을 나타낼 수 있는 원료(원료가 여러 종류인 경우에는 최종 제품의 중량비에 따라 상위 3개 이내의 원료)를 말한다. 다만, 양조용수(釀造用水)와 첨가하는 주정(酒精)은 제외한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전통주 등의 산업» : LegalTerm .traditionalLiquor :=
  ⟨"전통주 등의 산업", "제2조제5호", "“전통주 등의 산업”이란 다음 각 목에 해당하는 산업을 말한다.\n가. 「주류 면허 등에 관한 법률」 제3조에 따라 면허를 받은 전통주를 생산하는 산업\n나. 제3호나목에 해당하는 술을 생산하는 산업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«원산지 표시» : LegalTerm .traditionalLiquor :=
  ⟨"원산지 표시", "제2조제6호", "“원산지 표시”란 「농수산물의 원산지 표시 등에 관한 법률」 제5조에 따른 원산지 표시를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지리적표시» : LegalTerm .traditionalLiquor :=
  ⟨"지리적표시", "제2조제7호", "“지리적표시”란 「농수산물 품질관리법」 제2조제1항제8호에 따른 지리적표시를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«유기가공식품인증» : LegalTerm .traditionalLiquor :=
  ⟨"유기가공식품인증", "제2조제8호", "“유기가공식품인증”이란 「친환경농어업 육성 및 유기식품 등의 관리ㆍ지원에 관한 법률」 제19조에 따른 유기식품등의 인증을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제35조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제23조제1항에 따른 인증기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제37조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제36조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제6항. 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 통계조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제4항. 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제4항. 교육훈련 중 ‘6개월 이내’. -/
abbrev bound11p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제4항제2호. 교육훈련 중 ‘1년 이상’. -/
abbrev bound11p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제4항. 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 전문인력 양성 중 ‘6개월 이내’. -/
abbrev bound12p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제4항제2호. 전문인력 양성 중 ‘1년 이상’. -/
abbrev bound12p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제1항. 인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항제2호. 인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound24p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조. 부정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 표시변경 등의 명령 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 품질인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TraditionalLiquor
