import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공간정보산업 진흥법 -/

namespace KoreanLaw.SpatialIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공간정보» : LegalTerm .spatialIndustry :=
  ⟨"공간정보", "제2조제1호", "“공간정보”란 지상ㆍ지하ㆍ수상ㆍ수중 등 공간상에 존재하는 자연 또는 인공적인 객체에 대한 위치정보 및 이와 관련된 공간적 인지와 의사결정에 필요한 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공간정보산업» : LegalTerm .spatialIndustry :=
  ⟨"공간정보산업", "제2조제2호", "“공간정보산업”이란 공간정보를 생산ㆍ관리ㆍ가공ㆍ유통하거나 다른 산업과 융ㆍ복합하여 시스템을 구축하거나 서비스 등을 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공간정보사업» : LegalTerm .spatialIndustry :=
  ⟨"공간정보사업", "제2조제3호", "“공간정보사업”이란 공간정보산업에 속하는 다음 각 목의 사업을 말한다.\n가. 「공간정보의 구축 및 관리 등에 관한 법률」 제44조에 따른 측량업 및 「해양조사와 해양정보 활용에 관한 법률」 제2조제13호에 따른 해양조사ㆍ정보업\n나. 위성영상을 공간정보로 활용하는 사업\n다. 위성측위 등 위치결정 관련 장비산업 및 위치기반 서비스업\n라. 공간정보의 생산ㆍ관리ㆍ가공ㆍ유통을 위한 소프트웨어의 개발ㆍ유지관리 및 용역업\n마. 공간정보시스템의 설치 및 활용업\n바. 공간정보 관련 교육 및 상담업\n사. 그 밖에 공간정보를 활용한 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공간정보사업자» : LegalTerm .spatialIndustry :=
  ⟨"공간정보사업자", "제2조제4호", "“공간정보사업자”란 공간정보사업을 영위하는 자를 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«공간정보기술자» : LegalTerm .spatialIndustry :=
  ⟨"공간정보기술자", "제2조제4호의2", "“공간정보기술자”란 「국가기술자격법」 등 관계 법률에 따라 공간정보사업에 관련된 분야의 자격ㆍ학력 또는 경력을 취득한 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«가공공간정보» : LegalTerm .spatialIndustry :=
  ⟨"가공공간정보", "제2조제5호", "“가공공간정보”란 공간정보를 가공하거나 이에 다른 정보를 추가하는 등의 방법으로 생산된 공간정보를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공간정보등» : LegalTerm .spatialIndustry :=
  ⟨"공간정보등", "제2조제6호", "“공간정보등”이란 공간정보 및 이를 기반으로 하는 가공공간정보, 소프트웨어, 기기, 서비스 등을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«융ㆍ복합 공간정보산업» : LegalTerm .spatialIndustry :=
  ⟨"융ㆍ복합 공간정보산업", "제2조제7호", "“융ㆍ복합 공간정보산업”이란 공간정보와 다른 정보ㆍ기술 등이 결합하여 새로운 자료ㆍ기기ㆍ소프트웨어ㆍ서비스 등을 생산하는 산업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공간정보오픈플랫폼» : LegalTerm .spatialIndustry :=
  ⟨"공간정보오픈플랫폼", "제2조제8호", "“공간정보오픈플랫폼”이란 국가에서 보유하고 있는 공개 가능한 공간정보를 국민이 자유롭게 활용할 수 있도록 다양한 방법을 제공하는 공간정보체계를 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«공간정보산업진흥원» : Institution .spatialIndustry :=
  ⟨"공간정보산업진흥원", "제23조제1항", .required, "국토교통부장관은 공간정보산업을 효율적으로 지원하기 위하여 공간정보산업진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«공간정보산업협회» : Institution .spatialIndustry :=
  ⟨"공간정보산업협회", "제24조제1항", .optional, "공간정보사업자와 공간정보기술자는 공간정보산업의 건전한 발전과 구성원의 공동이익을 도모하기 위하여 공간정보산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 제2항 지원 유통사업자의 국토교통부장관 요청 시 공간정보 유통현황 등 제공. -/
abbrev information (supported requested supplied : Prop) : Prop :=
  supported ∧ requested → supplied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 공간정보산업진흥 계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 공간정보산업진흥 계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조의2제2항. 공간정보사업자의 신고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의3제3항. 공간정보기술자의 신고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제4항. 공간정보산업협회의 설립 중 ‘300명 이상’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≥ 300

/-- 제24조제4항. 공간정보산업협회의 설립 중 ‘10분의 1 이상’. -/
abbrev ratio24p4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제24조제7항. 공간정보산업협회의 설립 중 각 호의 결합(모두). -/
abbrev allItems24p7 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제26조. 자산운용의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 자산운용의 방법 중 ‘100분의 50 이상’. -/
abbrev ratio26 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SpatialIndustry
