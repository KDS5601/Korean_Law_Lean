import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업재산 정보의 관리 및 활용 촉진에 관한 법률 -/

namespace KoreanLaw.IndustrialPropertyData

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업재산» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산", "제2조제1호", "“산업재산”이란 「발명진흥법」 제2조제4호에 따른 산업재산권의 발생ㆍ변경 및 소멸 과정에서 수집되거나 생성되는 지식재산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업재산 정보» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산 정보", "제2조제2호", "“산업재산 정보”란 산업재산의 창출ㆍ보호 및 활용 단계에서 지식재산처장이 수집ㆍ생성하거나 이를 조사ㆍ분석ㆍ가공ㆍ연계하는 등의 방법으로 처리한 모든 종류의 지식 또는 자료를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산업재산 정보화» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산 정보화", "제2조제3호", "“산업재산 정보화”란 공공 및 민간 연구개발의 효율성을 높이거나 기술ㆍ산업 관련 전략의 수립ㆍ추진 및 평가 등이 효과적으로 이루어질 수 있도록 산업재산 정보를 체계적으로 생산ㆍ관리ㆍ제공 및 활용하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산업재산 정보 데이터베이스» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산 정보 데이터베이스", "제2조제4호", "“산업재산 정보 데이터베이스”란 산업재산 정보를 체계적으로 정리하여 사용자가 검색하고 활용할 수 있도록 가공한 정보의 집합체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산업재산 정보 시스템» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산 정보 시스템", "제2조제5호", "“산업재산 정보 시스템”이란 산업재산 정보의 수집ㆍ생성ㆍ가공ㆍ저장ㆍ관리ㆍ검색ㆍ송신ㆍ수신 및 그 활용과 관련되는 기기와 소프트웨어의 조직화된 체계를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산업재산진단» : LegalTerm .industrialPropertyData :=
  ⟨"산업재산진단", "제2조제6호", "“산업재산진단”이란 산업재산 및 산업재산 정보를 종합적으로 조사ㆍ분석하여 체계적인 연구개발 및 사업화 전략을 제시하는 것을 말한다. 다만, 「발명진흥법」 제28조에 따른 평가는 제외한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제17조제4항. 진단기관 이외의 자가 산업재산진단기관 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제24조제3항. 정보원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
문서전자화기관의 임직원 및 제26조에 따라 지식재산처장이 위탁한 업무에 종사하는 기관ㆍ법인 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 산업재산 정보 데이터베이스의 구축ㆍ관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 산업재산 정보 시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 통계ㆍ지표의 조사ㆍ분석 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 산업재산 정보의 이용 및 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 산업재산진단기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 산업재산진단기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound17p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조. 비밀유지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IndustrialPropertyData
