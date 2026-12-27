import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수도권매립지관리공사의 설립 및 운영 등에 관한 법률 -/

namespace KoreanLaw.LandfillCorporation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수도권매립지» : LegalTerm .landfillCorporation :=
  ⟨"수도권매립지", "제2조제1호", "“수도권매립지”란 인천광역시 서구 오류동ㆍ왕길동ㆍ백석동ㆍ경서동 및 검암동과 경기도 김포시 양촌면에 있는 광역폐기물처리시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수도권» : LegalTerm .landfillCorporation :=
  ⟨"수도권", "제2조제2호", "“수도권”이란 서울특별시, 인천광역시, 경기도의 관할구역으로서 수도권매립지에 「폐기물관리법」에 따른 폐기물(이하 “폐기물”이라 한다)을 반입(搬入)하는 지역을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«수도권매립지관리공사» : Institution .landfillCorporation :=
  ⟨"수도권매립지관리공사", "제7조제1항", .required, "수도권매립지를 환경상 안전하고 효율적으로 관리하기 위하여 수도권매립지관리공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .landfillCorporation :=
  ⟨"운영위원회", "제24조제1항", .required, "이사회의 의결에 앞서 제19조에 따른 사업에 관한 중요 사항을 심의하기 위하여 공사에 운영위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 수도권매립지 종합환경관리계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제10조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제11조. 공사 이외의 자가 수도권매립지관리공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제17조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공사의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 수도권매립지 종합환경관리계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 수도권매립지 종합환경관리계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제1항. 수도권매립지 환경관리계획 중 ‘2년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 2

/-- 제9조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제12조제1항. 임원 중 ‘3명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제15조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound29s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LandfillCorporation
