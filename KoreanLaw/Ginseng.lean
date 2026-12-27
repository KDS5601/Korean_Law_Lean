import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인삼산업법 -/

namespace KoreanLaw.Ginseng

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인삼» : LegalTerm .ginseng :=
  ⟨"인삼", "제2조제1호", "“인삼”이란 오갈피나무과(科) 인삼속(人蔘屬) 식물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수삼» : LegalTerm .ginseng :=
  ⟨"수삼", "제2조제2호", "“수삼”(水蔘)이란 말리지 아니한 인삼을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«홍삼» : LegalTerm .ginseng :=
  ⟨"홍삼", "제2조제3호", "“홍삼”(紅蔘)이란 수삼을 증기나 그 밖의 방법으로 쪄서 익혀 말린 것으로서 농림축산식품부령으로 정하는 색상을 띠는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«태극삼» : LegalTerm .ginseng :=
  ⟨"태극삼", "제2조제4호", "“태극삼”(太極蔘)이란 수삼을 물로 익히거나 그 밖의 방법으로 익혀서 말린 것으로서 농림축산식품부령으로 정하는 색상을 띠는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«백삼» : LegalTerm .ginseng :=
  ⟨"백삼", "제2조제5호", "“백삼”(白蔘)이란 수삼을 햇볕ㆍ열풍 또는 그 밖의 방법으로 익히지 아니하고 말린 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«그 밖의 인삼» : LegalTerm .ginseng :=
  ⟨"그 밖의 인삼", "제2조제6호", "“그 밖의 인삼”이란 수삼을 원료로 하여 제조한 것(제3호부터 제5호까지에 해당하는 것은 제외한다)으로서 농림축산식품부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«인삼류» : LegalTerm .ginseng :=
  ⟨"인삼류", "제2조제7호", "“인삼류”란 제2호부터 제6호까지에 규정된 것 모두를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«연근» : LegalTerm .ginseng :=
  ⟨"연근", "제2조제8호", "“연근”(年根)이란 인삼이 출아(出芽)하여 자란 햇수를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«원산지» : LegalTerm .ginseng :=
  ⟨"원산지", "제2조제9호", "“원산지”란 인삼이 생산된 국가나 지역을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«인삼류제조» : LegalTerm .ginseng :=
  ⟨"인삼류제조", "제2조제10호", "“인삼류제조”란 수삼을 원료로 하여 홍삼, 태극삼, 백삼 또는 그 밖의 인삼을 제조하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«인삼제품류» : LegalTerm .ginseng :=
  ⟨"인삼제품류", "제2조제11호", "“인삼제품류”란 「식품위생법」 제14조에 따른 식품등의 공전(公典) 또는 「건강기능식품에 관한 법률」 제19조에 따른 건강기능식품의 공전에 수록된 식품 중 인삼류를 원료로 하여 제조ㆍ가공된 식품을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«생산자단체» : LegalTerm .ginseng :=
  ⟨"생산자단체", "제2조제12호", "“생산자단체”란 「농업협동조합법」에 따른 인삼 관련 품목조합(이하 “조합”이라 한다), 농업협동조합중앙회 및 농림축산식품부령으로 정하는 인삼 관련 법인을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«인삼산업» : LegalTerm .ginseng :=
  ⟨"인삼산업", "제2조제13호", "“인삼산업”이란 인삼류 및 인삼제품류의 생산ㆍ가공ㆍ제조ㆍ유통ㆍ판매 또는 수출과 관련된 산업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 인삼산업 종합계획의 마련. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제30조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제9조에 따른 연근확인 업무에 종사하는 조합의 임원ㆍ직원과 제17조제1항ㆍ제6항에 따라 검사업무에 종사하는 인삼류검사기관 및 인삼종자ㆍ종묘검사기관의 임원ㆍ직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 인삼산업 종합계획의 마련 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 인삼산업 종합계획의 마련 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제2항. 경작신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 경작신고 중 ‘2개월 이내’. -/
abbrev bound4p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제4조제3항. 경작신고 중 ‘10일 이내’. -/
abbrev bound4p3n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제3항. 인삼류제조업 및 인삼제품류 제조의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제4항. 인삼류제조업 및 인삼제품류 제조의 신고 등 중 ‘10일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제1항. 영업자의 지위승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 영업자의 지위승계 등 중 ‘20일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제14조제3항. 영업자의 지위승계 등 중 ‘10일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제1항. 영업폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 영업폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2제3항. 자체검사업체의 지정 등 중 ‘1개월 이내’. -/
abbrev bound17s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조의2제4항. 자체검사업체의 지정 등 중 ‘10일 이내’. -/
abbrev bound17s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조의3제1항. 자체검사업체 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조의3제1항. 자체검사업체 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound17s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Ginseng
