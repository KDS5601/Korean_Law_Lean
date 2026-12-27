import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 크루즈산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.Cruise

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«크루즈선» : LegalTerm .cruise :=
  ⟨"크루즈선", "제2조제1호", "“크루즈선”이란 국적 크루즈선과 외국적 크루즈선을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국적 크루즈선» : LegalTerm .cruise :=
  ⟨"국적 크루즈선", "제2조제2호", "“국적 크루즈선”이란 「해운법」 제3조제5호에 따른 순항(巡航) 여객운송사업에 사용하는 선박 및 같은 조 제6호에 따른 복합 해상여객운송사업에 사용하는 선박으로서 대통령령으로 정하는 선박을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국적 크루즈선» : LegalTerm .cruise :=
  ⟨"외국적 크루즈선", "제2조제3호", "“외국적 크루즈선”이란 국적 크루즈선에 상응하는 외국선박으로 외국정부로부터 관련 사업의 승인이나 면허 등을 받은 자가 해당 사업에 사용하는 선박을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국제순항 크루즈선» : LegalTerm .cruise :=
  ⟨"국제순항 크루즈선", "제2조제4호", "“국제순항 크루즈선”이란 국적 크루즈선 중 국내항과 외국항 사이 또는 외국항과 외국항 사이를 주된 사업구역으로 운항하는 크루즈선을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«크루즈산업» : LegalTerm .cruise :=
  ⟨"크루즈산업", "제2조제5호", "“크루즈산업”이란 크루즈선 및 승객과 관련된 재화와 서비스를 통하여 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«크루즈 시설» : LegalTerm .cruise :=
  ⟨"크루즈 시설", "제2조제6호", "“크루즈 시설”이란 크루즈선의 접안(接岸)과 승객의 이용에 필요한 「항만법」 제2조제5호에 따른 항만시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국적 크루즈사업자» : LegalTerm .cruise :=
  ⟨"국적 크루즈사업자", "제2조제7호", "“국적 크루즈사업자”란 「해운법」 제4조에 따라 순항 여객운송사업면허를 받은 자 및 복합 해상여객운송사업면허를 받은 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기항» : LegalTerm .cruise :=
  ⟨"기항", "제2조제8호", "“기항”이란 크루즈선이 관광 등의 목적으로 특정 항만에 잠시 들르는 것을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«한국크루즈산업협회» : Institution .cruise :=
  ⟨"한국크루즈산업협회", "제15조제1항", .optional, "국적 크루즈사업자, 크루즈산업 관련 연구기관 및 교육기관, 그 밖에 해양수산부령으로 정하는 자는 크루즈산업의 건전한 발전을 위하여 해양수산부장관의 인가를 받아 한국크루즈산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 크루즈산업 육성 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 크루즈산업 육성 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 크루즈산업 육성 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조. 관계 기관 등의 협조 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 「관광진흥법」의 카지노업 허가 등의 특례 중 각 호의 결합(모두). -/
abbrev allItems11p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제4항. 「관광진흥법」의 카지노업 허가 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제4항. 크루즈산업 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제4항. 크루즈산업 전문인력의 양성 등 중 ‘6개월 이내’. -/
abbrev bound13p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제4항제4호. 크루즈산업 전문인력의 양성 등 중 ‘1년 이상’. -/
abbrev bound13p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Cruise
