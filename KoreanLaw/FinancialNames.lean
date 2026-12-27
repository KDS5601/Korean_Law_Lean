import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융실명거래 및 비밀보장에 관한 법률 -/

namespace KoreanLaw.FinancialNames

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .financialNames :=
  ⟨"금융회사등", "제2조제1호", "\"금융회사등\"이란 다음 각 목의 것을 말한다.\n가. 「은행법」에 따른 은행\n나. 「중소기업은행법」에 따른 중소기업은행\n다. 「한국산업은행법」에 따른 한국산업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「한국은행법」에 따른 한국은행\n바. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자ㆍ투자중개업자ㆍ집합투자업자ㆍ신탁업자ㆍ증권금융회사ㆍ종합금융회사 및 명의개서대행회사\n사. 「상호저축은행법」에 따른 상호저축은행 및 상호저축은행중앙회\n아. 「농업협동조합법」에 따른 조합과 그 중앙회 및 농협은행\n자. 「수산업협동조합법」에 따른 조합과 그 중앙회 및 수협은행\n차. 「신용협동조합법」에 따른 신용협동조합 및 신용협동조합중앙회\n카. 「새마을금고법」에 따른 금고 및 중앙회\n타. 「보험업법」에 따른 보험회사\n파. 「우체국예금ㆍ보험에 관한 법률」에 따른 체신관서\n하. 그 밖에 대통령령으로 정하는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융자산» : LegalTerm .financialNames :=
  ⟨"금융자산", "제2조제2호", "\"금융자산\"이란 금융회사등이 취급하는 예금ㆍ적금ㆍ부금(賦金)ㆍ계금(契金)ㆍ예탁금ㆍ출자금ㆍ신탁재산ㆍ주식ㆍ채권ㆍ수익증권ㆍ출자지분ㆍ어음ㆍ수표ㆍ채무증서 등 금전 및 유가증권과 그 밖에 이와 유사한 것으로서 총리령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융거래» : LegalTerm .financialNames :=
  ⟨"금융거래", "제2조제3호", "\"금융거래\"란 금융회사등이 금융자산을 수입(受入)ㆍ매매ㆍ환매ㆍ중개ㆍ할인ㆍ발행ㆍ상환ㆍ환급ㆍ수탁ㆍ등록ㆍ교환하거나 그 이자, 할인액 또는 배당을 지급하는 것과 이를 대행하는 것 또는 그 밖에 금융자산을 대상으로 하는 거래로서 총리령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«실지명의» : LegalTerm .financialNames :=
  ⟨"실지명의", "제2조제4호", "\"실지명의\"란 주민등록표상의 명의, 사업자등록증상의 명의, 그 밖에 대통령령으로 정하는 명의를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 금융실명거래 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제2항제1호. 금융실명거래 중 ‘100만원 이하’(원 단위). -/
abbrev amount3p2i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제4조제1항제2호. 금융거래의 비밀보장 중 ‘5천만원 이상’(원 단위). -/
abbrev amount4p1i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제4조제2항. 금융거래의 비밀보장 중 ‘1천만원 이상’(원 단위). -/
abbrev amount4p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제4조의2제1항. 거래정보등의 제공사실의 통보 중 ‘10일 이내’. -/
abbrev bound4s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제4조의2제2항. 거래정보등의 제공사실의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제2항. 거래정보등의 제공사실의 통보 중 ‘6개월 이상’. -/
abbrev bound4s2p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제4조의4. 금융위원회의 업무 중 ‘매년’의 주기. -/
abbrev annual4s4 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의2제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound5s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의2제2항제2호. 행정처분 중 ‘3회 이상’. -/
abbrev bound5s2p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제6조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제7조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제8조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare8 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.FinancialNames
