import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공차관의 도입 및 관리에 관한 법률 -/

namespace KoreanLaw.PublicLoans

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«외국정부등» : LegalTerm .publicLoans :=
  ⟨"외국정부등", "제2조제1호", "“외국정부등”이란 외국정부 및 대통령령으로 정하는 국제경제협력기구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국법인» : LegalTerm .publicLoans :=
  ⟨"외국법인", "제2조제2호", "“외국법인”이란 외국의 법률에 따라 설립된 법인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대한민국법인» : LegalTerm .publicLoans :=
  ⟨"대한민국법인", "제2조제3호", "“대한민국법인”이란 대한민국의 법률에 따라 설립된 법인(지방자치단체를 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자본재» : LegalTerm .publicLoans :=
  ⟨"자본재", "제2조제4호", "“자본재”란 산업시설(선박ㆍ차량ㆍ항공기 등을 포함한다)에 해당하는 기계, 기자재, 시설품, 기구, 부분품, 부속품 및 농업ㆍ임업ㆍ수산업의 발전에 필요한 가축, 종자, 수목, 어패류, 그 밖에 주무부장관(해당 사업을 관장하는 중앙행정기관의 장을 말한다. 이하 같다)이 해당 시설의 최초 시험운전(시험사업을 포함한다)에 필요하다고 인정하는 원료ㆍ예비품 및 이의 도입에 따르는 운임ㆍ보험료와 시설을 하거나 조언을 하는 기술 또는 용역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원자재» : LegalTerm .publicLoans :=
  ⟨"원자재", "제2조제5호", "“원자재”란 중요 산업 또는 농업ㆍ임업ㆍ수산업에 필요한 원료, 그 밖의 자재와 이의 도입에 따르는 운임 및 보험료를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공차관» : LegalTerm .publicLoans :=
  ⟨"공공차관", "제2조제6호", "“공공차관”이란 대한민국 정부가 외국정부등 및 외국법인으로부터 또는 대통령령으로 정하는 대한민국법인이 대한민국 정부의 지급보증을 받아 외국정부등으로부터 차용하는 대외(對外) 지급수단 및 수출신용제도에 의하여 도입하는 자본재ㆍ원자재를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공공차관협약» : LegalTerm .publicLoans :=
  ⟨"공공차관협약", "제2조제7호", "“공공차관협약”이란 공공차관을 도입하기 위하여 체결하는 협정ㆍ협약 또는 계약을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«차용인» : LegalTerm .publicLoans :=
  ⟨"차용인", "제2조제8호", "“차용인”(借用人)이란 공공차관협약에 따라 대주(貸主)에게 채무(보증채무는 제외한다)를 지고 있는 대한민국 정부, 대한민국법인 또는 그 채무를 인수(引受)한 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전대차용인» : LegalTerm .publicLoans :=
  ⟨"전대차용인", "제2조제9호", "“전대차용인”(轉貸借用人)이란 대한민국 정부가 차용인이 된 공공차관의 전부 또는 일부를 전대(轉貸)하여 해당 차관사업을 수행하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«대주» : LegalTerm .publicLoans :=
  ⟨"대주", "제2조제10호", "“대주”(貸主)란 공공차관협약에 따라 차용인에 대하여 채권을 가지고 있는 외국정부등, 외국법인 또는 그 채권을 양도받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 공공차관 도입일부터 한 달 이내 보고. -/
abbrev report (loanIntroduced sentToMinister withinOneMonth : Prop) : Prop :=
  loanIntroduced → sentToMinister ∧ withinOneMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 공공차관의 도입 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제3항. 공공차관 도입 계획 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 보고 중 ‘1개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조. 벌칙 중 ‘1년 이상’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조. 벌칙 중 ‘2배 이상 10배 이하’. -/
abbrev bound22n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제23조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PublicLoans
