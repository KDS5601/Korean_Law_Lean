import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산종자산업육성법 -/

namespace KoreanLaw.FishSeeds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산종자» : LegalTerm .fishSeeds :=
  ⟨"수산종자", "제2조제1호", "“수산종자”란 수산동물종자와 수산식물종자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산동물종자» : LegalTerm .fishSeeds :=
  ⟨"수산동물종자", "제2조제2호", "“수산동물종자”란 수산동물의 정액, 알, 치어, 치패, 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산식물종자» : LegalTerm .fishSeeds :=
  ⟨"수산식물종자", "제2조제3호", "“수산식물종자”란 수산식물의 씨앗, 포자, 영양체인 잎ㆍ줄기ㆍ뿌리, 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수산종자산업» : LegalTerm .fishSeeds :=
  ⟨"수산종자산업", "제2조제4호", "“수산종자산업”이란 수산종자를 연구개발ㆍ보존ㆍ육종ㆍ증식ㆍ생산ㆍ유통ㆍ수출ㆍ수입을 하는 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수산종자사업자» : LegalTerm .fishSeeds :=
  ⟨"수산종자사업자", "제2조제5호", "“수산종자사업자”란 수산종자산업을 경영하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수산종자생산업» : LegalTerm .fishSeeds :=
  ⟨"수산종자생산업", "제2조제6호", "“수산종자생산업”이란 다음 각 목의 어느 하나에 해당하는 수면에서 시설물을 설치하여 수산종자를 생산ㆍ판매하거나 생산한 수산종자를 일정 기간 동안 중간육성하여 수산종자로 판매하는 사업을 말한다.\n가. 바다\n나. 바닷가\n다. 내수면\n라. 인공적으로 해수, 민물 또는 기수(바닷물과 민물이 섞인 물)로 조성한 육상의 수면"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수산종자생산업자» : LegalTerm .fishSeeds :=
  ⟨"수산종자생산업자", "제2조제7호", "“수산종자생산업자”란 수산종자생산업을 경영하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«친어» : LegalTerm .fishSeeds :=
  ⟨"친어", "제2조제8호", "“친어”(親魚)란 품종의 순수성을 갖추어 증식용으로 적합한 특징을 갖춘 어류를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«모패» : LegalTerm .fishSeeds :=
  ⟨"모패", "제2조제9호", "“모패”(母貝)란 품종의 순수성을 갖추어 증식용으로 적합한 특징을 갖춘 패류를 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«수산종자산업협회» : Institution .fishSeeds :=
  ⟨"수산종자산업협회", "제16조제1항", .optional, "수산종자사업자는 수산종자산업의 건전한 발전과 공동의 이익을 도모하기 위하여 해양수산부장관의 인가를 받아 수산종자산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제40조 또는 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제1항. 수산종자관측 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 전문인력의 양성 중 ‘3개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound8p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제4항. 수산종자산업진흥센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제4항. 수산종자산업진흥센터의 지정 등 중 ‘3개월 이내’. -/
abbrev bound14p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제4항제4호. 수산종자산업진흥센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound14p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제4항. 개량목표의 설정 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 친어 및 모패의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 친어등의 검정 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 허가를 받은 자의 지위 승계 중 ‘30일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 허가를 받은 자의 지위 승계 중 ‘90일 이내’. -/
abbrev bound22p2n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제25조제1항. 사업의 개시 및 휴업 신고 중 ‘1년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제2항. 사업의 개시 및 휴업 신고 중 ‘1년 이상’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제2항. 사업의 개시 및 휴업 신고 중 ‘2년 이상’. -/
abbrev bound25p2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조제3항. 사업의 개시 및 휴업 신고 중 ‘1년 이내’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 수산종자생산업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제26조제1항. 수산종자생산업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제4항. 분쟁대상 수산종자의 시험ㆍ분석 등 중 ‘7일 이내’. -/
abbrev bound34p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제5항. 수수료의 면제 및 반환 중 ‘3년 이내’. -/
abbrev bound38p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 ‘2년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제1항제1호. 과태료 중 ‘1년 이내’. -/
abbrev bound43p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제1항제2호. 과태료 중 ‘2년 이상’. -/
abbrev bound43p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제2항제1호. 과태료 중 ‘30일 이내’. -/
abbrev bound43p2i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제2항제1호. 과태료 중 ‘90일 이내’. -/
abbrev bound43p2i1n2 (days : Nat) : Prop :=
  days ≤ 90

end KoreanLaw.FishSeeds
