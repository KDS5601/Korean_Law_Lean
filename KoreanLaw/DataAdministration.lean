import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인공지능 및 데이터 기반 행정 활성화에 관한 법률 -/

namespace KoreanLaw.DataAdministration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인공지능» : LegalTerm .dataAdministration :=
  ⟨"인공지능", "제2조제1호", "\"인공지능\"이란 「인공지능 발전과 신뢰 기반 조성 등에 관한 기본법」 제2조제1호에 따른 인공지능을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«데이터» : LegalTerm .dataAdministration :=
  ⟨"데이터", "제2조제2호", "\"데이터\"란 정보처리능력을 갖춘 장치를 통하여 생성 또는 처리되어 기계에 의한 판독이 가능한 형태로 존재하는 정형 또는 비정형의 정보를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인공지능기반행정» : LegalTerm .dataAdministration :=
  ⟨"인공지능기반행정", "제2조제3호", "\"인공지능기반행정\"이란 공공기관이 인공지능을 활용하는 방법으로 정책수립 및 의사결정을 효율적이고 과학적으로 수행하는 행정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«데이터기반행정» : LegalTerm .dataAdministration :=
  ⟨"데이터기반행정", "제2조제4호", "\"데이터기반행정\"이란 공공기관이 생성하거나 다른 공공기관 및 법인ㆍ단체 등으로부터 취득하여 관리하고 있는 데이터를 수집ㆍ저장ㆍ가공ㆍ분석ㆍ표현하는 등(이하 \"분석등\"이라 한다)의 방법으로 정책 수립 및 의사결정에 활용함으로써 객관적이고 과학적으로 수행하는 행정을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .dataAdministration :=
  ⟨"공공기관", "제2조제5호", "\"공공기관\"이란 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다. 이하 같다) 및 그 소속 기관, 지방자치단체와 다음 각 목의 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n나. 「지방공기업법」에 따른 지방공사 및 지방공단\n다. 그 밖에 대통령령으로 정하는 법인ㆍ기관 및 단체"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«학습용데이터» : LegalTerm .dataAdministration :=
  ⟨"학습용데이터", "제2조제6호", "\"학습용데이터\"란 「인공지능 발전과 신뢰 기반 조성 등에 관한 기본법」 제15조제1항에 따라 인공지능의 개발ㆍ활용 등에 사용되는 데이터를 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«인공지능데이터분석센터» : Institution .dataAdministration :=
  ⟨"인공지능데이터분석센터", "제20조제1항", .optional, "공공기관의 장은 인공지능 및 데이터 기반 행정의 수행에 필요한 인공지능 활용 및 데이터 분석등을 통하여 정책 수립 및 의사결정에 활용하기 위하여 인공지능데이터분석센터(이하 \"분석센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제20조제2항. 설치 선언. -/
def «설치».«정부통합인공지능데이터분석센터» : Institution .dataAdministration :=
  ⟨"정부통합인공지능데이터분석센터", "제20조제2항", .optional, "행정안전부장관은 다음 각 호의 어느 하나에 해당하는 사항에 관한 분석등을 통하여 정책 수립 및 의사결정을 지원하기 위하여 정부통합인공지능데이터분석센터(이하 \"통합분석센터\"라 한다)를 설치ㆍ운영할 수 있다.\n1. 여러 기관과 관련된 주요 현안의 해결 및 국정과제의 추진을 위하여 국가적 차원의 인공지능 활용 및 데이터 분석등이 필요하다고 전략위원회가 인정하는 사항\n2. 공공기관 간 인공지능 활용 및 데이터 분석등의 협업이 필요하여 통합분석센터에 지원을 요청한 사항\n3. 공공기관이 소관 분야 인공지능 활용 및 데이터 분석등을 위하여 통합분석센터에 지원을 요청한 사항\n4. 그 밖에 정책 수립 및 의사결정에 있어서 인공지능 활용 및 데이터 분석등이 필요하다고 전략위원회가 인정하는 사항"⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«공공 인공지능ㆍ데이터협회» : Institution .dataAdministration :=
  ⟨"공공 인공지능ㆍ데이터협회", "제26조제1항", .optional, "인공지능 및 데이터와 관련한 연구 등을 수행하는 자는 공공기관의 인공지능 및 데이터 활용 촉진 등을 위하여 행정안전부장관의 인가를 받아 공공 인공지능ㆍ데이터협회(이하 \"협회\"라 한다)를 설립할 수 있다. 이 경우 행정안전부장관은 인가한 사항을 행정안전부령으로 정하는 바에 따라 공개하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 공공기관이 제공받은 데이터가 불필요해졌을 때 지체 없는 파기 및 복구ㆍ재생 방지. -/
abbrev disposal (noLongerNeeded destroyedPromptly recoveryPrevented reproductionPrevented : Prop) :
    Prop :=
  noLongerNeeded → destroyedPromptly ∧ recoveryPrevented ∧ reproductionPrevented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 데이터기반행정 활성화 기본계획 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제3항. 데이터기반행정 활성화 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제1항. 인공지능 및 데이터 기반 행정 활성화 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 인공지능 및 데이터 기반 행정 활성화 시행계획 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제20조제2항. 인공지능데이터분석센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 인공지능 및 데이터 기반 행정 전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 인공지능 및 데이터 기반 행정 전문기관 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제2항. 공공 인공지능ㆍ데이터협회의 설립 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 인공지능 활용 서비스 목록 관리 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.DataAdministration
