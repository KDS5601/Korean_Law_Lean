import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기ㆍ전자제품 및 자동차의 자원순환에 관한 법률 -/

namespace KoreanLaw.ElectronicRecycling

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기ㆍ전자제품» : LegalTerm .electronicRecycling :=
  ⟨"전기ㆍ전자제품", "제2조제1호", "“전기ㆍ전자제품”이란 전류와 전자기장을 생성, 이동, 전송 또는 측정하거나 전류 또는 전자기장에 의하여 작동하는 기계ㆍ기구(부분품ㆍ부속품을 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .electronicRecycling :=
  ⟨"자동차", "제2조제2호", "“자동차”란 「자동차관리법」 제2조제1호에 따른 자동차(부분품ㆍ부속품을 포함한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«폐전기ㆍ폐전자제품» : LegalTerm .electronicRecycling :=
  ⟨"폐전기ㆍ폐전자제품", "제2조제3호", "“폐전기ㆍ폐전자제품”이란 전기ㆍ전자제품이 「폐기물관리법」 제2조제1호에 따른 폐기물(이하 “폐기물”이라 한다)로 된 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«폐자동차» : LegalTerm .electronicRecycling :=
  ⟨"폐자동차", "제2조제4호", "“폐자동차”란 「자동차관리법」 제2조제5호에 따라 폐차되는 자동차를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«처리» : LegalTerm .electronicRecycling :=
  ⟨"처리", "제2조제5호", "“처리”란 「폐기물관리법」 제2조제5호의3에 따른 처리를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«재활용» : LegalTerm .electronicRecycling :=
  ⟨"재활용", "제2조제6호", "“재활용”이란 폐전기ㆍ폐전자제품이나 폐자동차를 재사용ㆍ재생이용하거나 재사용ㆍ재생이용할 수 있는 상태로 만드는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«에너지회수» : LegalTerm .electronicRecycling :=
  ⟨"에너지회수", "제2조제7호", "“에너지회수”란 기후에너지환경부령으로 정하는 기준에 따라 「에너지법」 제2조제1호에 따른 에너지를 회수하는 것을 말한다."⟩

/-- 제20조의4제1항. 설치 선언. -/
def «설치».«미래폐자원 거점수거센터» : Institution .electronicRecycling :=
  ⟨"미래폐자원 거점수거센터", "제20조의4제1항", .optional, "기후에너지환경부장관과 지방자치단체의 장은 신ㆍ재생에너지의 보급ㆍ확산 등 에너지 전환과 탄소중립 사회로의 이행에 따라 장래에 발생량이 증가할 것으로 예상되는 다음 각 호의 폐기물(이하 “미래폐자원”이라 한다)을 회수ㆍ보관ㆍ재활용하기 위하여 미래폐자원 거점수거센터(이하 이 조에서 “거점수거센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 「환경친화적 자동차의 개발 및 보급 촉진에 관한 법률」 제2조제3호ㆍ제5호ㆍ제6호에 따른 전기자동차, 하이브리드자동차 또는 수소전기자동차에 탑재된 구동축전지 및 연료전지로서 폐기물로 된 것\n2. 「건설기계관리법」 제2조제1항제1호에 따른 건설기계 또는 「농업기계화 촉진법」 제2조제1호에 따른 농업기계에 탑재된 구동축전지로서 폐기물로 된 것\n3. 제1호 및 제2호에 따른 구동축전지 또는 연료전지에 연결되어 있는 부품ㆍ장치로서 폐기물로 된 것 중 기후에너지환경부령으로 정하는 폐기물\n4. 태양광 패널 등 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지를 이용하여 전기를 생산하는 발전설비의 핵심 부품으로서 폐기물로 된 것 중 기후에너지환경부령으로 정하는 폐기물"⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .electronicRecycling :=
  ⟨"사업자단체", "제29조제1항", .optional, "제25조제1항 각 호의 자는 재활용비율의 달성을 위한 관련 업무를 원활하게 수행하기 위하여 사업자단체(이하 “사업자단체”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제3항. 공제조합의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제44조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제43조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제16조제1항. 재활용 목표관리 및 전기ㆍ전자제품 재활용의무생산자의 재활용의무량 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제1항. 재활용 목표관리 및 전기ㆍ전자제품 재활용의무생산자의 재활용의무량 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제4항. 재활용 목표관리 및 전기ㆍ전자제품 재활용의무생산자의 재활용의무량 중 ‘매년’의 주기. -/
abbrev annual16p4 (years : Nat) : Prop :=
  years = 1

/-- 제18조의3제1항. 전기ㆍ전자제품의 재활용부과금 및 전기ㆍ전자제품의 회수부과금 등의 처리 중 ‘10일 이내’. -/
abbrev bound18s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조의5제1항. 전기ㆍ전자제품의 재활용부과금 등의 징수유예ㆍ분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의5제4항. 전기ㆍ전자제품의 재활용부과금 등의 징수유예ㆍ분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의3. 인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 폐자동차 재활용비율의 준수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제1항. 폐자동차 재활용결과의 보고 등 중 ‘15일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제31조제1항. 폐자동차 재활용결과의 보고 등 중 ‘3일 이내’. -/
abbrev bound31p1n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제31조제2항. 폐자동차 재활용결과의 보고 등 중 ‘15일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제31조제3항. 폐자동차 재활용결과의 보고 등 중 ‘15일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제31조제4항. 폐자동차 재활용결과의 보고 등 중 ‘15일 이내’. -/
abbrev bound31p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제31조제5항. 폐자동차 재활용결과의 보고 등 중 ‘15일 이내’. -/
abbrev bound31p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조제4항. 폐자동차재활용업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의3제1항. 휴업ㆍ폐업 및 재개업의 신고 중 ‘30일 이상’. -/
abbrev bound33s3p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제33조의3제1항. 휴업ㆍ폐업 및 재개업의 신고 중 ‘30일 이상’. -/
abbrev bound33s3p1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제34조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound34p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제1항제2호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound34p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제1항제3호. 등록취소 등 중 ‘2년 이내’. -/
abbrev bound34p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항제3호. 등록취소 등 중 ‘2년 이상’. -/
abbrev bound34p1i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제34조의2제1항. 과징금의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의3제1항. 폐기물 처리명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제4항. 폐자동차재활용업자 및 폐가스류처리업자의 지위 승계 등 중 ‘1개월 이내’. -/
abbrev bound35p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제36조. 장부의 기록ㆍ보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제41조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조. 벌칙 중 ‘1년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item1s2 item1s3 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6

/-- 제45조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제45조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제45조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p4 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제45조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제45조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount45p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectronicRecycling
