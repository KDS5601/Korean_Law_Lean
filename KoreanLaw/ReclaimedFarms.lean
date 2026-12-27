import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 간척지의 농어업적 이용 및 관리에 관한 법률 -/

namespace KoreanLaw.ReclaimedFarms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«간척지» : LegalTerm .reclaimedFarms :=
  ⟨"간척지", "제2조제1호", "“간척지”란 「한국농어촌공사 및 농지관리기금법」에 따른 농지관리기금(이하 “농지관리기금”이라 한다)으로 공유수면 또는 간석지(干潟地)[만조수위선(滿潮水位線)과 간조수위선(干潮水位線) 사이를 말한다]를 매립 또는 배수(排水)하여 새롭게 조성한 토지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어업» : LegalTerm .reclaimedFarms :=
  ⟨"농어업", "제2조제2호", "“농어업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업 및 같은 호 마목에 따른 양식업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«간척지활용사업» : LegalTerm .reclaimedFarms :=
  ⟨"간척지활용사업", "제2조제3호", "“간척지활용사업”이란 간척지의 농어업적 이용을 위하여 농산물ㆍ축산물ㆍ수산물ㆍ농림축산식품부령으로 정하는 임산물의 생산, 가공, 저장 및 유통시설 단지 등 대통령령으로 정하는 용도로 간척지를 개발하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«간척지활용사업구역» : LegalTerm .reclaimedFarms :=
  ⟨"간척지활용사업구역", "제2조제4호", "“간척지활용사업구역”이란 간척지활용사업을 위하여 설정된 구역으로서 제8조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농어업인» : LegalTerm .reclaimedFarms :=
  ⟨"농어업인", "제2조제5호", "“농어업인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농어업법인» : LegalTerm .reclaimedFarms :=
  ⟨"농어업법인", "제2조제6호", "“농어업법인”이란 「농어업경영체 육성 및 지원에 관한 법률」 제16조에 따른 영농조합법인 및 영어조합법인과 같은 법 제19조에 따른 농업회사법인 및 어업회사법인을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«간척지운영위원회» : Institution .reclaimedFarms :=
  ⟨"간척지운영위원회", "제7조제1항", .required, "간척지의 농어업적 이용 및 관리에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 간척지운영위원회를 둔다.\n1. 간척지의 농어업적 이용 및 관리에 관한 기본정책과 제도에 관한 사항\n2. 종합계획의 수립 및 변경수립에 관한 사항\n3. 그 밖에 간척지의 농어업적 이용 및 관리를 위하여 위원장이 회의에 부치는 사항\n4. 삭제\n5. 삭제\n6. 삭제\n7. 삭제"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제37조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제39조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제38조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제5항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제6항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 간척지의 농어업적 이용을 위한 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 간척지운영위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조. 주민의견청취 중 ‘30일 이상’. -/
abbrev bound9 (days : Nat) : Prop :=
  days ≥ 30

/-- 제11조제3항. 간척지활용사업시행자의 지정 및 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항제1호. 간척지활용사업시행자의 지정 및 변경 중 ‘2년 이내’. -/
abbrev bound11p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제2항. 실시계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제19조제2항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio19p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제19조제2항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio19p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제25조제1항. 임대차계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제2항. 영농편의 제공 중 ‘2년마다’. -/
abbrev cycle26p2 (years : Nat) : Prop :=
  years = 2

/-- 제28조제1항. 지원금의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 간척지의 운영 평가 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound34p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제1항제4호. 행정처분 중 ‘2년 이내’. -/
abbrev bound34p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제38조. 벌칙 중 ‘1년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ReclaimedFarms
