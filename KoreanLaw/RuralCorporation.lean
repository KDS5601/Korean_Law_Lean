import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국농어촌공사 및 농지관리기금법 -/

namespace KoreanLaw.RuralCorporation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업기반시설» : LegalTerm .ruralCorporation :=
  ⟨"농업기반시설", "제2조제1호", "“농업기반시설”이란 「농어촌정비법」 제2조제6호에 따른 농업생산기반시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공사관리지역» : LegalTerm .ruralCorporation :=
  ⟨"공사관리지역", "제2조제2호", "“공사관리지역”이란 한국농어촌공사가 관리하는 농업기반시설의 부지와 농업기반시설로부터 농업용수를 공급받는 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농지» : LegalTerm .ruralCorporation :=
  ⟨"농지", "제2조제3호", "“농지”란 「농지법」 제2조제1호에 따른 농지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .ruralCorporation :=
  ⟨"농업인", "제2조제4호", "“농업인”이란 「농지법」 제2조제2호에 따른 농업인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업법인» : LegalTerm .ruralCorporation :=
  ⟨"농업법인", "제2조제5호", "“농업법인”이란 「농지법」 제2조제3호에 따른 농업법인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전업농업인» : LegalTerm .ruralCorporation :=
  ⟨"전업농업인", "제2조제6호", "“전업농업인(專業農業人)”이란 농업발전에 중추적이고 선도적인 역할을 할 수 있는 농업인으로서 농림축산식품부령으로 정하는 규모 이상의 농지와 농업노동력을 보유한 농업인을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농업기반시설 관리권» : LegalTerm .ruralCorporation :=
  ⟨"농업기반시설 관리권", "제2조제7호", "“농업기반시설 관리권”이란 농업기반시설을 유지ㆍ관리하고, 그 시설을 이용하거나 그 시설로부터 용수를 공급받는 자에게 사용료를 징수하는 권리를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«장기채» : LegalTerm .ruralCorporation :=
  ⟨"장기채", "제2조제8호", "“장기채”란 「농어촌정비법」에 따른 농업생산기반정비사업 시행자가 농업생산기반정비사업을 위하여 정부 일반회계, 「공공자금관리기금법」에 따른 공공자금관리기금의 융자계정에서 지급된 자금을 금융기관으로부터 융자받아 생긴 채무와 국제금융기구(외국 정부 기금을 포함한다)로부터 차관을 받아 생긴 채무를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«해외농업개발» : LegalTerm .ruralCorporation :=
  ⟨"해외농업개발", "제2조제9호", "“해외농업개발”이란 국외에서 농ㆍ축산물을 「해외농업ㆍ산림자원 개발협력법」 제3조에 따른 방법으로 개발(개발을 위한 조사 및 개발에 따른 사업을 포함한다)하는 것을 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«한국농어촌공사» : Institution .ruralCorporation :=
  ⟨"한국농어촌공사", "제3조", .required, "제1조의 목적을 달성하기 위하여 한국농어촌공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«농지은행관리원» : Institution .ruralCorporation :=
  ⟨"농지은행관리원", "제5조의2제1항", .required, "공사는 다음 각 호의 업무를 효율적으로 수행하기 위하여 공사에 농지은행관리원(이하 “관리원”이라 한다)을 둔다.\n1. 영농규모의 적정화, 농지의 효율적 이용, 농업구조개선 및 농지시장과 농업인의 소득 안정 등을 위한 다음 각 목의 사업(이하 “농지은행사업”이라 한다)\n가. 농지의 매매ㆍ임대차ㆍ교환ㆍ분리ㆍ합병에 관한 사업\n나. 농지의 가격, 거래동향 등에 관한 정보의 제공\n다. 경영회생 지원을 위한 농지 매입사업\n라. 농지의 임대 등의 수탁사업\n마. 농지를 담보로 한 농업인의 노후생활안정 지원사업\n2. 「농지법」 제51조제2항에 따라 농림축산식품부장관이 위탁하는 업무\n3. 그 밖에 관리원의 목적달성을 위하여 필요하다고 농림축산식품부장관이 인정하는 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제50조의2. 공사 이외의 자가 한국농어촌공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제2항. 공사관리지역의 설정ㆍ관리 중 ‘20일 이상’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제16조제1항. 이의신청 중 ‘20일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제2항. 이의신청 중 ‘20일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제3항. 이의신청 중 ‘20일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제4항. 이의신청 중 ‘14일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제5항. 이의신청 중 ‘20일 이내’. -/
abbrev bound16p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제21조제1항. 직업을 전환한 농업인의 영농복귀 지원 중 ‘2년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조제2항. 직업을 전환한 농업인의 영농복귀 지원 중 ‘2년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제2항. 농지매매사업자금의 융자 등 중 ‘3년마다’. -/
abbrev cycle23p2 (years : Nat) : Prop :=
  years = 3

/-- 제28조제1항제2호. 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio28p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제28조제1항제3호. 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio28p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제51조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제51조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.RuralCorporation
