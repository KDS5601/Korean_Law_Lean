import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양교육 및 해양문화의 활성화에 관한 법률 -/

namespace KoreanLaw.OceanEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양교육» : LegalTerm .oceanEducation :=
  ⟨"해양교육", "제2조제1호", "\"해양교육\"이란 「해양수산발전 기본법」 제2조에 따른 기본이념과 같은 법 제3조 각 호에 따른 해양, 해양수산자원, 해양과학기술 및 해양수산업을 내용으로 학교 및 사회에서 실시하는 교육을 말하며, 다음 각 목과 같이 세분한다.\n가. 학교해양교육: 「영유아보육법」 제2조제3호에 따른 어린이집과 「초ㆍ중등교육법」 제2조에 따른 학교에서 교육과정의 일환으로 실시하는 해양교육\n나. 사회해양교육: 해양교육시설 및 해양교육단체와 제18조제3항의 각종 시설 및 단체 등에서 실시하는 해양교육"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양문화» : LegalTerm .oceanEducation :=
  ⟨"해양문화", "제2조제2호", "\"해양문화\"란 해양과 인간의 상호작용으로 나타난 정신적ㆍ물질적 산물의 총체로서 해양과 관련하여 지금까지 전승되어 온 전통과 유산 및 생활방식 등을 지속적으로 보존하고 계승하며 해양을 활용하여 보고, 즐기고, 체험할 수 있는 모든 인간 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교원» : LegalTerm .oceanEducation :=
  ⟨"교원", "제2조제3호", "\"교원\"이란 「초ㆍ중등교육법」 제21조에 따른 교원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양교육전문강사» : LegalTerm .oceanEducation :=
  ⟨"해양교육전문강사", "제2조제4호", "\"해양교육전문강사\"란 해양교육전문기관에서 해양교육 전문과정을 이수한 사람으로서 해양교육에 관한 기획ㆍ진행ㆍ분석ㆍ평가 및 교수 등의 업무를 수행하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양교육전문기관» : LegalTerm .oceanEducation :=
  ⟨"해양교육전문기관", "제2조제5호", "\"해양교육전문기관\"이란 사회해양교육을 효율적으로 실시하기 위하여 제13조제1항에 따라 지정된 기관 또는 단체 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양교육시설» : LegalTerm .oceanEducation :=
  ⟨"해양교육시설", "제2조제6호", "\"해양교육시설\"이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 「국립해양박물관 등의 설립 및 운영에 관한 법률」 제3조에 따라 설립된 국립해양박물관 및 국립인천해양박물관\n나. 「국립해양생물자원관의 설립 및 운영에 관한 법률」 제3조에 따라 설립된 국립해양생물자원관\n다. 「과학관의 설립ㆍ운영 및 육성에 관한 법률」 제2조제1호에 따른 과학관 중 해양과학기술자료를 수집ㆍ조사ㆍ연구하여 이를 보존ㆍ전시하며, 각종 해양과학기술교육프로그램을 개설하여 해양과학기술지식을 보급하는 시설\n라. 「박물관 및 미술관 진흥법」 제2조제1호에 따른 박물관 등 전시시설 중 해양과 관련한 역사ㆍ고고(考古)ㆍ인류ㆍ민속ㆍ예술ㆍ동물ㆍ식물ㆍ광물ㆍ과학ㆍ기술ㆍ산업 등에 관한 자료를 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시ㆍ교육하는 시설\n마. 「습지보전법」 제12조제1항에 따라 설치된 해양 습지보전ㆍ이용시설\n바. 「연안관리법」 제34조의4제2항에 따라 지정된 연안교육센터\n사. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조에 따라 설립된 해양수산 관련 연구기관\n아. 「한국해양소년단연맹 육성에 관한 법률」에 따른 한국해양소년단연맹\n자. 「해양생태계의 보전 및 관리에 관한 법률」 제40조에 따라 설치된 해양생물자원관\n차. 「해양환경관리법」 제96조에 따라 설립된 해양환경공단\n카. 「등대유산 보존 및 활용에 관한 법률」 제18조에 따라 설치된 국립등대박물관\n타. 그 밖에 대통령령으로 정하는 시설"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해양교육단체» : LegalTerm .oceanEducation :=
  ⟨"해양교육단체", "제2조제7호", "\"해양교육단체\"란 해양교육을 주된 기능의 하나로 실시하는 법인 또는 단체와 이에 준하는 법인 또는 단체로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«지역해양교육협의회» : Institution .oceanEducation :=
  ⟨"지역해양교육협의회", "제12조제1항", .optional, "시ㆍ도별 해양교육 지원을 협의하기 위하여 시ㆍ도에 관계 행정기관, 시ㆍ도 교육청, 학교, 해양교육시설 및 해양교육단체 등으로 지역해양교육협의회(이하 \"지역협의회\"라 한다)를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제26조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제24조제2항에 따라 위탁받은 업무에 종사하는 법인 또는 단체의 임원과 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제28조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제27조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제5항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p5 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 실태조사 및 정보체계의 구축ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 시정ㆍ운영정지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 해양교육센터 또는 지역센터 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항제2호. 해양교육센터 또는 지역센터 지정의 취소 등 중 ‘1년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제2항. 해양교육센터 또는 지역센터 지정의 취소 등 중 ‘2년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제3항. 지역해양교육협의회 중 ‘20명 이내’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제4항. 해양교육전문기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제5항. 해양교육전문기관의 지정 및 취소 등 중 ‘2년 이내’. -/
abbrev bound13p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제2항. 인증의 변경 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제29조제2항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.OceanEducation
