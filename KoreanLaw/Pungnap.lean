import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 풍납토성 보존 및 관리에 관한 특별법 -/

namespace KoreanLaw.Pungnap

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«풍납토성» : LegalTerm .pungnap :=
  ⟨"풍납토성", "제2조제1호", "“풍납토성”이란 국가지정문화유산 사적인 서울 풍납동 토성을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보존구역» : LegalTerm .pungnap :=
  ⟨"보존구역", "제2조제2호", "“보존구역”이란 풍납토성의 보존ㆍ관리 및 활용을 위하여 제7조에 따라 국가유산청장이 지정하는 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관리구역» : LegalTerm .pungnap :=
  ⟨"관리구역", "제2조제3호", "“관리구역”이란 풍납토성의 역사문화적 가치 보존에 기여하는 보존구역 주변지역으로서 구역 내 역사문화경관과 주민의 주거ㆍ생활환경 향상 등을 도모하기 위하여 제7조에 따라 국가유산청장이 지정하는 구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보존ㆍ관리구역» : LegalTerm .pungnap :=
  ⟨"보존ㆍ관리구역", "제2조제4호", "“보존ㆍ관리구역”란 제2호 및 제3호의 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보존ㆍ관리사업» : LegalTerm .pungnap :=
  ⟨"보존ㆍ관리사업", "제2조제5호", "“보존ㆍ관리사업”이란 보존구역을 보존ㆍ관리 및 활용하기 위한 사업과 관리구역 내 역사문화경관을 관리ㆍ개선하거나 주민의 거주ㆍ생활환경의 향상 및 복리증진을 위한 주민지원사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 풍납토성 종합계획 수립 및 관계기관 사전 협의. -/
abbrev masterPlan (planAdopted priorCentralConsultation priorLocalConsultation : Prop) (years : Nat)
    : Prop :=
  (years = 5 ∧ planAdopted) ∧ (priorCentralConsultation ∧ priorLocalConsultation)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 풍납토성 보존ㆍ관리 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 풍납토성 보존ㆍ관리 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제2항. 보존ㆍ관리구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual12 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Pungnap
