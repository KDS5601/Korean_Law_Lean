import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화예술후원 활성화에 관한 법률 -/

namespace KoreanLaw.ArtsPatronage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«문화예술» : LegalTerm .artsPatronage :=
  ⟨"문화예술", "제2조제1호", "“문화예술”이란 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술 및 「국가유산기본법」 제3조에 따른 국가유산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«문화예술후원» : LegalTerm .artsPatronage :=
  ⟨"문화예술후원", "제2조제2호", "“문화예술후원”이란 문화예술 발전을 위하여 자발적으로 물적ㆍ인적 요소를 이전ㆍ사용ㆍ제공하거나 그 밖에 도움을 주는 모든 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문화예술후원자» : LegalTerm .artsPatronage :=
  ⟨"문화예술후원자", "제2조제3호", "“문화예술후원자”란 문화예술후원을 행하는 개인, 법인 또는 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«문화예술후원매개단체» : LegalTerm .artsPatronage :=
  ⟨"문화예술후원매개단체", "제2조제4호", "“문화예술후원매개단체”란 문화예술후원을 매개하거나 지원하는 등 문화예술후원 관련 업무를 수행하는 비영리법인 또는 단체로 제5조제1항에 따라 문화체육관광부장관의 인증을 받은 단체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 정관등 변경일부터 변경 내용 보고. -/
abbrev report (articlesChanged ministerNotified : Prop) (days : Nat) : Prop :=
  articlesChanged → ministerNotified ∧ days ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 정관 등 중 ‘14일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ArtsPatronage
