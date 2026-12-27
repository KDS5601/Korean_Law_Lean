import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 김산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.Laver

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«김» : LegalTerm .laver :=
  ⟨"김", "제2조제1호", "“김”이란 바다에 서식하는 해양수산생물 중 광합성을 하면서 포자로 번식하는 홍조식물 김파래목 김파래과 김속 또는 돌김속에 속하는 해조를 총칭하는 다세포 식물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«김산업» : LegalTerm .laver :=
  ⟨"김산업", "제2조제2호", "“김산업”이란 김 종자의 배양ㆍ생산과 김의 생산ㆍ양식ㆍ가공(단순 건조를 포함한다. 이하 같다)ㆍ제조ㆍ조리ㆍ포장ㆍ보관ㆍ수송ㆍ유통ㆍ수출ㆍ판매 등에 관한 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«김가공품» : LegalTerm .laver :=
  ⟨"김가공품", "제2조제3호", "“김가공품”이란 김을 주원료 또는 주재료로 한 식품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«김산업 종사자» : LegalTerm .laver :=
  ⟨"김산업 종사자", "제2조제4호", "“김산업 종사자”란 김산업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«김산업진흥구역» : LegalTerm .laver :=
  ⟨"김산업진흥구역", "제2조제5호", "“김산업진흥구역”이란 김산업의 활성화를 위하여 조성된 지역으로서 제20조에 따라 지정된 지역을 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .laver :=
  ⟨"사업자단체", "제16조제1항", .optional, "김산업 종사자는 김산업의 진흥을 위하여 해양수산부장관의 인가를 받아 사업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제27조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
해양수산부장관이 제26조제2항에 따라 위탁한 업무에 종사하는 생산자단체 및 수산식품과 관련된 법인ㆍ단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8

/-- 제4조제3항. 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항. 교육훈련 중 ‘6개월 이내’. -/
abbrev bound7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제4항제4호. 교육훈련 중 ‘1년 이상’. -/
abbrev bound7p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound8p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제4항. 김산업 전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 김산업 전문기관 중 ‘6개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 김산업진흥구역의 지정 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Laver
