import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가유산영향진단법 -/

namespace KoreanLaw.HeritageImpact

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«지정유산» : LegalTerm .heritageImpact :=
  ⟨"지정유산", "제3조제1호", "“지정유산”이란 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항에 따른 지정문화유산 및 「자연유산의 보존 및 활용에 관한 법률」 제2조제5호에 따른 천연기념물등을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«국가지정유산» : LegalTerm .heritageImpact :=
  ⟨"국가지정유산", "제3조제2호", "“국가지정유산”이란 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항제1호에 따른 국가지정문화유산 및 「자연유산의 보존 및 활용에 관한 법률」 제2조제2호에 따른 천연기념물 및 같은 조 제3호에 따른 명승을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«역사문화환경» : LegalTerm .heritageImpact :=
  ⟨"역사문화환경", "제3조제3호", "“역사문화환경”이란 「문화유산 보존 및 활용에 관한 법률」 제2조제7항 및 「자연유산의 보존 및 활용에 관한 법률」 제2조제8호에 따른 역사문화환경을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«역사문화환경 보존지역» : LegalTerm .heritageImpact :=
  ⟨"역사문화환경 보존지역", "제3조제4호", "“역사문화환경 보존지역”이란 「문화유산의 보존 및 활용에 관한 법률」 제13조 및 「자연유산의 보존 및 활용에 관한 법률」 제10조에 따른 보존지역을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«매장유산» : LegalTerm .heritageImpact :=
  ⟨"매장유산", "제3조제5호", "“매장유산”이란 「매장유산 보호 및 조사에 관한 법률」 제2조에 따른 국가유산을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«매장유산 유존지역» : LegalTerm .heritageImpact :=
  ⟨"매장유산 유존지역", "제3조제6호", "“매장유산 유존지역”이란 「매장유산 보호 및 조사에 관한 법률」 제4조에 따른 지역을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«건설공사» : LegalTerm .heritageImpact :=
  ⟨"건설공사", "제3조제7호", "“건설공사”란 「문화유산의 보존 및 활용에 관한 법률」 제2조제8항에서 정하는 공사를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«사전영향협의» : LegalTerm .heritageImpact :=
  ⟨"사전영향협의", "제3조제8호", "“사전영향협의”란 제7조제2항에 따른 개발계획이 매장유산 또는 국가지정유산의 보존에 영향을 미칠 우려가 있는 행위인지 여부를 사전에 검토하여 협의하는 것을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«영향진단» : LegalTerm .heritageImpact :=
  ⟨"영향진단", "제3조제9호", "“영향진단”이란 제9조제1항에 따른 건설공사 시행이 매장유산 또는 국가지정유산의 보존에 영향을 미칠 우려가 있는 행위인지 여부를 진단하는 것을 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«약식영향진단» : LegalTerm .heritageImpact :=
  ⟨"약식영향진단", "제3조제10호", "“약식영향진단”이란 제17조제1항에 따른 건설공사 시행이 지정유산의 보존에 영향을 미칠 우려가 있는 행위인지 여부를 진단하는 것을 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«영향진단등» : LegalTerm .heritageImpact :=
  ⟨"영향진단등", "제3조제11호", "“영향진단등”이란 사전영향협의, 영향진단 및 약식영향진단을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제29조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 사전영향협의 대상 및 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 사전영향협의 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 영향진단의 대상 및 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 진단보고서의 제출 및 검토 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조제2항. 진단보고서의 보완 및 반려 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 전문인력 양성기관 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제3항. 전문인력 양성기관 지정 중 ‘6개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제3항제4호. 전문인력 양성기관 지정 중 ‘1년 이상’. -/
abbrev bound24p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HeritageImpact
