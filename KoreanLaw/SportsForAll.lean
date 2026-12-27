import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생활체육진흥법 -/

namespace KoreanLaw.SportsForAll

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생활체육» : LegalTerm .sportsForAll :=
  ⟨"생활체육", "제2조제1호", "\"생활체육\"이란 「국민체육진흥법」 제2조제3호에 따른 생활체육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활체육지도자» : LegalTerm .sportsForAll :=
  ⟨"생활체육지도자", "제2조제2호", "\"생활체육지도자\"란 「국민체육진흥법」 제2조제6호에 따른 체육지도자 중 생활체육 활동을 지도하기 위하여 배치된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생활체육종목단체» : LegalTerm .sportsForAll :=
  ⟨"생활체육종목단체", "제2조제3호", "\"생활체육종목단체\"란 특정 종목에 관한 활동과 사업을 목적으로 설립되고 국민생활체육회에 회원으로 가입한 법인 또는 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«체육동호인조직» : LegalTerm .sportsForAll :=
  ⟨"체육동호인조직", "제2조제4호", "\"체육동호인조직\"이란 「국민체육진흥법」 제2조제7호에 따른 체육동호인조직을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국민생활체육회» : Institution .sportsForAll :=
  ⟨"국민생활체육회", "제7조제1항", .required, "생활체육 진흥에 관한 다음 각 호의 사업과 활동을 수행하게 하기 위하여 문화체육관광부장관의 인가를 받아 국민생활체육회(이하 \"생활체육회\"라 한다)를 설립한다.\n1. 범국민 생활체육 운동 전개를 통한 삶의 질 향상\n2. 생활체육 프로그램 개발 및 보급\n3. 스포츠클럽 및 체육동호인조직 활동의 지원\n4. 생활체육종목단체와 지역생활체육회의 사업과 활동에 대한 지도와 지원\n5. 생활체육대회의 개최와 국제교류\n6. 국민의 생활체육 활동에 관한 조사 및 연구\n7. 그 밖에 생활체육 진흥을 위하여 필요한 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 문화체육관광부장관의 생활체육 기본계획 수립ㆍ시행 주기. -/
abbrev basicPlan (years : Nat) (adopted implemented : Prop) : Prop :=
  years = 5 ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 생활체육 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 생활체육 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제16조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SportsForAll
