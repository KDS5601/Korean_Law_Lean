import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 발전소주변지역 지원에 관한 법률 -/

namespace KoreanLaw.PlantNeighbors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .plantNeighbors :=
  ⟨"주변지역", "제2조", "이 법에서 “주변지역”이란 「전기사업법」 제2조제4호에 따른 발전사업자(이하 “발전사업자”라 한다)가 가동ㆍ건설 중이거나 건설할 예정인 발전소{「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」에 따른 다목적댐 발전소와 발전원(發電源)의 종류별로 대통령령으로 정하는 시설용량 이하의 발전소는 제외한다. 이하 같다}의 발전기가 설치되어 있거나 설치될 지점으로부터 반지름 5킬로미터 이내의 육지 및 섬지역이 속하는 읍ㆍ면ㆍ동의 지역을 말한다. 다만, 수력발전소, 조력발전소 또는 해상풍력발전소의 경우에는 발전(發電)과 관련이 있는 수계(水系)나 저수지 또는 바다의 인근지역으로서 대통령령으로 정하는 범위의 지역을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«주변지역지원사업심의위원회» : Institution .plantNeighbors :=
  ⟨"주변지역지원사업심의위원회", "제3조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 기후에너지환경부에 주변지역지원사업심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 제10조에 따른 지원사업(이하 “지원사업”이라 한다)에 관한 중요 사항\n2. 다른 법령에서 위원회의 심의를 거치도록 한 사항"⟩

/-- 제3조제2항. 설치 선언. -/
def «설치».«주변지역지원사업심의지역위원회» : Institution .plantNeighbors :=
  ⟨"주변지역지원사업심의지역위원회", "제3조제2항", .qualified, "발전소별 지원사업에 관한 중요 사항을 심의하기 위하여 발전소별로 주변지역지원사업심의지역위원회(이하 “지역위원회”라 한다)를 둘 수 있다. 다만, 대통령령으로 정하는 규모 이상의 발전소의 경우에는 지역위원회를 두어야 한다."⟩

/-- 제3조제2항. 설치 선언. -/
def «설치».«지역위원회» : Institution .plantNeighbors :=
  ⟨"지역위원회", "제3조제2항", .qualified, "발전소별 지원사업에 관한 중요 사항을 심의하기 위하여 발전소별로 주변지역지원사업심의지역위원회(이하 “지역위원회”라 한다)를 둘 수 있다. 다만, 대통령령으로 정하는 규모 이상의 발전소의 경우에는 지역위원회를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 시행자의 연례 결산보고서 제출. 다음 해 유효한 월일 기준. -/
abbrev annualReport (prepared submittedToMinister : Prop) (month day : Nat) : Prop :=
  prepared ∧ submittedToMinister ∧ (month < 2 ∨ (month = 2 ∧ day ≤ 10))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 지원사업계획의 수립 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 지원사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 재원과 지원금의 결정 중 ‘5년마다’. -/
abbrev cycle13p2 (years : Nat) : Prop :=
  years = 5

/-- 제15조제2항. 사업의 우선 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 지원금의 조기 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3. 지원사업의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제2항. 지원금의 회수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 결산 보고 중 ‘매년’의 주기. -/
abbrev annual18 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PlantNeighbors
