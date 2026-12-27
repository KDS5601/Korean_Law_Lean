import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외농업ㆍ산림자원 개발협력법 -/

namespace KoreanLaw.OverseasFarming

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대한민국국민» : LegalTerm .overseasFarming :=
  ⟨"대한민국국민", "제2조제1호", "“대한민국국민”이란 대한민국의 국적을 가진 사람과 대한민국 법률에 따라 설립된 법인을 말한다. 다만, 자본금의 과반액 또는 의결권의 과반수가 제2호에 따른 외국인에 속하는 법인 중 외국인이 사실상 지배하는 법인으로서 대통령령으로 정하는 법인은 외국인으로 본다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .overseasFarming :=
  ⟨"외국인", "제2조제2호", "“외국인”이란 외국의 국적을 가진 사람과 외국의 법률에 따라 설립된 법인 및 외국정부를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해외농업자원» : LegalTerm .overseasFarming :=
  ⟨"해외농업자원", "제2조제3호", "“해외농업자원”이란 대통령령으로 정하는 국외(國外)의 농산물(「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호바목에 해당하는 바이오에너지의 원료를 획득하기 위한 것을 포함한다) 및 축산물을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«해외산림자원» : LegalTerm .overseasFarming :=
  ⟨"해외산림자원", "제2조제3호의2", "“해외산림자원”이란 대통령령으로 정하는 국외의 임산물(「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호바목에 해당하는 바이오에너지의 원료를 획득하기 위한 것을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해외농업자원개발» : LegalTerm .overseasFarming :=
  ⟨"해외농업자원개발", "제2조제4호", "“해외농업자원개발”이란 대한민국국민이 국외에서 해외농업자원을 제3조의 방법에 따라 개발(개발을 위한 조사 및 개발에 부대되는 사업을 포함한다. 이하 같다)하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해외산림자원개발» : LegalTerm .overseasFarming :=
  ⟨"해외산림자원개발", "제2조제5호", "“해외산림자원개발”이란 대한민국국민이 국외에서 해외산림자원을 제3조의 방법에 따라 개발(개발을 위한 조사 및 개발에 부대되는 사업을 포함한다. 이하 같다)하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해외농업자원개발사업자» : LegalTerm .overseasFarming :=
  ⟨"해외농업자원개발사업자", "제2조제6호", "“해외농업자원개발사업자”란 제7조에 따라 해외농업자원개발 사업계획을 신고한 자를 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«해외산림자원개발사업자» : LegalTerm .overseasFarming :=
  ⟨"해외산림자원개발사업자", "제2조제6호의2", "“해외산림자원개발사업자”란 제7조에 따라 해외산림자원개발 사업계획을 신고한 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국제농업협력사업» : LegalTerm .overseasFarming :=
  ⟨"국제농업협력사업", "제2조제7호", "“국제농업협력사업”이란 국가, 지방자치단체 또는 「공공기관의 운영에 관한 법률」에 따른 공공기관(이하 “공공기관”이라 한다)이 외국의 농업ㆍ농촌지역 개발을 위하여 추진하는 사업으로서 대통령령으로 정하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국제산림협력사업» : LegalTerm .overseasFarming :=
  ⟨"국제산림협력사업", "제2조제8호", "“국제산림협력사업”이란 국가, 지방자치단체 또는 공공기관이 외국의 임업ㆍ산촌지역 개발과 산림환경 증진을 위하여 추진하는 사업으로서 대통령령으로 정하는 사업을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«해외농업ㆍ산림자원개발심의회» : Institution .overseasFarming :=
  ⟨"해외농업ㆍ산림자원개발심의회", "제6조제1항", .required, "해외농업ㆍ산림자원개발에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부에 해외농업ㆍ산림자원개발심의회(이하 “심의회”라 한다)를 둔다.\n1. 해외농업자원개발종합계획 또는 해외산림자원개발종합계획(이하 “해외농업ㆍ산림자원개발종합계획”이라 한다)의 수립에 관한 사항\n2. 해외농업ㆍ산림자원에 관한 사항\n2의2. 해외농업ㆍ산림자원의 반입에 관한 사항\n3. 해외농업ㆍ산림자원개발의 경쟁력 강화와 발전 기반 조성을 위한 사항\n4. 해외농업ㆍ산림자원개발 촉진을 위한 행정적ㆍ재정적 지원에 관한 사항\n4의2. 국제농업협력사업 또는 국제산림협력사업의 추진에 관한 사항\n5. 그 밖에 해외농업ㆍ산림자원개발에 관한 중요한 사항으로서 농림축산식품부장관이 부의하는 사항"⟩

/-- 제23조제3항. 설치 선언. -/
def «설치».«해외협력센터» : Institution .overseasFarming :=
  ⟨"해외협력센터", "제23조제3항", .optional, "농림축산식품부장관 또는 산림청장은 해외농업ㆍ산림자원개발 지원 업무 및 국제농업협력사업 또는 국제산림협력사업을 효율적으로 추진하기 위하여 필요한 경우에는 대통령령으로 정하는 바에 따라 해외협력센터를 설치ㆍ운영할 수 있다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«해외농업자원개발협회» : Institution .overseasFarming :=
  ⟨"해외농업자원개발협회", "제29조제1항", .optional, "해외농업자원개발사업자는 그 권익의 보호 및 해외농업자원개발의 건전한 발전과 효율적인 수행을 위하여 대통령령으로 정하는 바에 따라 농림축산식품부장관의 인가를 받아 해외농업자원개발협회를 설립할 수 있다."⟩

/-- 제29조제2항. 설치 선언. -/
def «설치».«해외산림자원개발협회» : Institution .overseasFarming :=
  ⟨"해외산림자원개발협회", "제29조제2항", .optional, "해외산림자원개발사업자는 그 권익의 보호 및 해외산림자원개발의 건전한 발전과 효율적인 수행을 위하여 대통령령으로 정하는 바에 따라 산림청장의 인가를 받아 해외산림자원개발협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 해외농업자원개발투자회사나 해외농업자원개발투자전문회사 이외의 자가 해외농업자원개발투자회사나 해외농업자원개발투자전문회사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제37조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제36조제2항 각 호 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 해외농업자원 및 해외산림자원의 개발 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제2항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제2항. 해외농업자원개발종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조의2제2항. 해외산림자원개발종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s2p2 (item1 item2 item3 item4 item5 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item7 ∧ item8

/-- 제5조의3제2항. 국제농업협력사업종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조의4제2항. 국제산림협력사업종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제2항. 해외농업ㆍ산림자원개발심의회의 설치ㆍ운영 중 ‘18명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 18

/-- 제7조제5항. 사업계획의 신고 중 ‘10일 이내’. -/
abbrev bound7p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제1항. 공동신고 중 ‘2인 이상’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조제2항. 공동신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 존립기간 중 ‘20년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 20

/-- 제14조제1항. 존립기간 중 ‘20년 이내’. -/
abbrev bound14p1n2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제17조제1항. 집합투자업에 대한 특례 등 중 ‘10억원 이상’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제19조제1항제5호. 재산운용의 방법 중 ‘100분의 10 이내’. -/
abbrev ratio19p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제19조제1항제6호. 재산운용의 방법 중 ‘100분의 50 이상’. -/
abbrev ratio19p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제20조제1항. 자금차입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제3항. 자금차입 등 중 ‘100분의 30 이내’. -/
abbrev ratio20p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제21조제2항. 재산운용의 방법 중 ‘6개월 이상’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제21조제3항제3호. 재산운용의 방법 중 ‘100분의 5 이내’. -/
abbrev ratio21p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제21조제3항제4호. 재산운용의 방법 중 ‘100분의 5 이내’. -/
abbrev ratio21p3i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제22조제1항. 자금차입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 자금차입 등 중 ‘100분의 30 이내’. -/
abbrev ratio22p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제23조제1항. 보조 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제25조제1항. 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항. 인력의 육성 및 관리 중 각 호의 결합(모두). -/
abbrev allItems28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제28조제3항. 인력의 육성 및 관리 중 각 호의 결합(모두). -/
abbrev allItems28p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제31조의2제5항. 국제농업협력사업 지원기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 해외농업ㆍ산림자원개발의 경합 중 ‘2인 이상’. -/
abbrev bound32 (people : Nat) : Prop :=
  people ≥ 2

/-- 제33조의2. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제36조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OverseasFarming
