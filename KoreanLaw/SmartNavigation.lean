import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지능형 해상교통정보서비스의 제공 및 이용 활성화에 관한 법률 -/

namespace KoreanLaw.SmartNavigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .smartNavigation :=
  ⟨"선박", "제2조제1호", "\"선박\"이란 「선박법」 제1조의2제1항에 따른 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해상교통정보» : LegalTerm .smartNavigation :=
  ⟨"해상교통정보", "제2조제2호", "\"해상교통정보\"란 해상교통의 관리에 필요한 다음 각 목의 정보로서 「국가정보화 기본법」 제3조제1호에 따른 정보를 말한다.\n가. 선박의 위치, 침로(針路), 속력 및 항로 등 선박운항에 관한 정보\n나. 해양의 수심, 지형, 지질 등 수로(水路) 및 해도(海圖)에 관한 정보\n다. 선박의 통항량, 해양사고 및 항행경보(航行警報) 등 선박교통에 관한 정보\n라. 조류(潮流), 조석(潮汐) 및 해양기상 등 해양관측에 관한 정보\n마. 가목부터 라목까지의 정보를 분석ㆍ가공하여 생산된 정보"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지능형 해상교통정보서비스» : LegalTerm .smartNavigation :=
  ⟨"지능형 해상교통정보서비스", "제2조제3호", "\"지능형 해상교통정보서비스\"란 해상교통의 관리를 과학화ㆍ고도화하기 위하여 해양수산부장관이 정보통신기술을 기반으로 해상무선통신망을 이용하여 선박에 해상교통정보를 제공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해상무선통신망» : LegalTerm .smartNavigation :=
  ⟨"해상무선통신망", "제2조제4호", "\"해상무선통신망\"이란 해양수산부장관이 지능형 해상교통정보서비스를 제공하기 위하여 구축ㆍ운영하는 무선통신망을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지능형 해상교통정보시스템» : LegalTerm .smartNavigation :=
  ⟨"지능형 해상교통정보시스템", "제2조제5호", "\"지능형 해상교통정보시스템\"이란 해양수산부장관이 해상교통정보를 수집ㆍ저장ㆍ검색ㆍ분석ㆍ가공ㆍ관리하고, 지능형 해상교통정보서비스를 효과적으로 제공하기 위하여 컴퓨터의 하드웨어, 소프트웨어 및 데이터베이스 등을 유기적으로 연계하여 구축ㆍ운영하는 정보시스템을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지능형 해상교통정보서비스 설비» : LegalTerm .smartNavigation :=
  ⟨"지능형 해상교통정보서비스 설비", "제2조제6호", "\"지능형 해상교통정보서비스 설비\"란 해상무선통신망 및 지능형 해상교통정보시스템을 구성하는 기계ㆍ기구ㆍ선로(線路) 및 그 밖의 설비를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제3항. 청구일부터 보상 협의ㆍ결정ㆍ서면 통지. -/
abbrev notice (claimReceived consulted amountDecided writtenNotice : Prop) (months : Nat) : Prop :=
  claimReceived → consulted ∧ amountDecided ∧ writtenNotice ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 지능형 해상교통정보서비스 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 지능형 해상교통정보서비스 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 연도별 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 시행계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 해상무선통신망의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제3항. 지능형 해상교통정보시스템의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 지능형 해상교통정보서비스 단말기의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 토지 등에의 출입 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 손실보상 중 ‘1년 이내’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항. 손실보상 중 ‘3년 이내’. -/
abbrev bound27p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제3항. 손실보상 중 ‘3개월 이내’. -/
abbrev bound27p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제31조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SmartNavigation
