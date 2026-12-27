import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민간인 통제선 이북지역의 산지관리에 관한 특별법 -/

namespace KoreanLaw.BorderForests

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민간인 통제선 이북지역» : LegalTerm .borderForests :=
  ⟨"민간인 통제선 이북지역", "제2조제1호", "“민간인 통제선 이북지역”(이하 “민북지역”이라 한다)이란 「군사기지 및 군사시설 보호법」 제5조제2항에 따라 지정된 민간인 통제선으로부터 남방한계선까지의 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산지» : LegalTerm .borderForests :=
  ⟨"산지", "제2조제2호", "“산지”란 「산지관리법」 제2조제1호의 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생태적 산지전용» : LegalTerm .borderForests :=
  ⟨"생태적 산지전용", "제2조제3호", "“생태적 산지전용”이란 산지의 지형ㆍ토양ㆍ식생과 경관의 다양성 및 온전성(이하 “산지생태”라 한다)에 미치는 영향을 최소화하는 방법으로 산지를 전용하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 민북지역 산지관리계획의 수립 등. 10년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp ∧ implemented

/-- 제31조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
산림청장 또는 지방자치단체의 장으로부터 제24조제2항에 따라 위탁받은 업무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 민북지역 산지관리계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 10

/-- 제7조제2항. 민북지역 산지관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 민북지역 산지관리계획의 수립 등 중 ‘30일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 생태적 산지전용지구의 지정ㆍ지정변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항제2호. 생태적 산지전용지구의 지정ㆍ지정변경 등 중 ‘3년 이내’. -/
abbrev bound11p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조. 생태적 산지전용지구 지정의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제17조. 실시계획 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항. 보전산지에서의 행위제한에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제23조제1항. 산지복구에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.BorderForests
