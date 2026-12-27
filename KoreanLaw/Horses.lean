import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 말산업 육성법 -/

namespace KoreanLaw.Horses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«말산업» : LegalTerm .horses :=
  ⟨"말산업", "제2조제1호", "“말산업”이란 말의 생산ㆍ사육ㆍ조련ㆍ유통ㆍ이용 등에 관한 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«말사업자» : LegalTerm .horses :=
  ⟨"말사업자", "제2조제2호", "“말사업자”란 말산업을 경영하는 자로서 대통령령으로 정하는 기준에 해당하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«말조련사» : LegalTerm .horses :=
  ⟨"말조련사", "제2조제3호", "“말조련사”란 말의 용도별 조련, 말의 능력 향상 등 말 조련에 관한 업무(경마장에서 경주마를 조련하는 행위는 제외한다)를 수행하는 사람으로서 제12조에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«장제사» : LegalTerm .horses :=
  ⟨"장제사", "제2조제4호", "“장제사”란 말발굽 깎기, 편자의 제작 등 말에 편자를 대는 업무를 수행하는 사람으로서 제12조에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재활승마지도사» : LegalTerm .horses :=
  ⟨"재활승마지도사", "제2조제5호", "“재활승마지도사”란 승마를 통하여 신체적ㆍ정신적 장애를 치료하도록 지도하는 업무를 수행하는 사람으로서 제12조에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«말이용업» : LegalTerm .horses :=
  ⟨"말이용업", "제2조제6호", "“말이용업”이란 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 승마장이 아닌 장소에서 승용말 임대, 말트레킹, 승마체험 등 말을 이용한 용역을 제공하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농어촌형 승마시설» : LegalTerm .horses :=
  ⟨"농어촌형 승마시설", "제2조제7호", "“농어촌형 승마시설”(이하 “승마시설”이라 한다)이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌 지역과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌 지역에서 말의 위탁관리, 승용말의 생산ㆍ육성 등의 사업과 말이용업을 겸영(兼營)하는 시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제28조에 따라 위탁받은 업무에 종사하는 전담기관, 축산 관련 기관ㆍ법인 또는 단체 등의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제3항. 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 전문인력 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 전문인력 양성 등 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 결격사유 및 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 결격사유 및 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 결격사유 및 자격취소 중 ‘3년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 승마시설의 신고 등 중 ‘10일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제2항. 승마시설의 신고 등 중 ‘7일 이내’. -/
abbrev bound15p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제6항. 승마시설의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제6항. 승마시설의 신고 등 중 ‘6개월 이내’. -/
abbrev bound15p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제6항제1호. 승마시설의 신고 등 중 ‘6개월 이상’. -/
abbrev bound15p6i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제20조제1항. 말산업특구의 지정 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제27조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Horses
