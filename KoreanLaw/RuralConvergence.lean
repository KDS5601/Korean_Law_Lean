import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농촌융복합산업 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.RuralConvergence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농촌» : LegalTerm .ruralConvergence :=
  ⟨"농촌", "제2조제1호", "“농촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업인등» : LegalTerm .ruralConvergence :=
  ⟨"농업인등", "제2조제2호", "“농업인등”이란 다음 각 목에 해당하는 자를 말한다.\n가. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호의 농업인\n나. 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호의 농 업법인 중 대통령령으로 정하는 농업법인\n다. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제4호에 따른 생산자단체\n라. 「소상공인기본법」 제2조에 따른 소상공인 중 대통령령으로 정하는 농업 관련 소상공인\n마. 「사회적기업 육성법」 제2조제1호의 사회적기업 중 대통령령으로 정하는 농업 관련 사회적기업\n바. 「협동조합 기본법」 제2조제1호 및 제3호에 따른 협동조합 및 사회적협동조합 중 대통령령으로 정하는 농업 관련 협동조합 및 사회적협동조합\n사. 「중소기업기본법」 제2조에 따른 중소기업자 중 대통령령으로 정하는 농업 관련 중소기업\n아. 「1인 창조기업 육성에 관한 법률」 제2조의 1인 창조기업 중 대통령령으로 정하는 1인 창조기업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농촌융복합산업» : LegalTerm .ruralConvergence :=
  ⟨"농촌융복합산업", "제2조제3호", "“농촌융복합산업”이란 농업인 또는 농촌지역에 거주하는 자가 농촌지역의 농산물ㆍ자연ㆍ문화 등 유형ㆍ무형의 자원을 이용하여 식품가공 등 제조업, 유통ㆍ관광 등 서비스업 및 이와 관련된 재화 또는 용역을 복합적으로 결합하여 제공함으로써 부가가치를 창출하거나 높이는 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농촌융복합산업 사업자» : LegalTerm .ruralConvergence :=
  ⟨"농촌융복합산업 사업자", "제2조제4호", "“농촌융복합산업 사업자”란 농촌융복합산업을 경영하고자 제8조에 따라 인증을 받은 자를 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«농촌융복합시설» : LegalTerm .ruralConvergence :=
  ⟨"농촌융복합시설", "제2조제4호의2", "“농촌융복합시설”이란 농촌융복합산업을 경영하기 위하여 운영하는 단일 또는 다수의 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농촌융복합산업지구» : LegalTerm .ruralConvergence :=
  ⟨"농촌융복합산업지구", "제2조제5호", "“농촌융복합산업지구”란 특정 지역의 농식품 관련 자원 또는 생산물 등을 집적화하거나 농촌융복합산업 사업자 간의 연계를 통하여 특화된 농촌융복합산업을 육성할 필요가 있다고 인정되는 지역으로서 제31조에 따라 지정ㆍ고시된 곳을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제3항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 농촌융복합산업 사업자의 인증 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조의4제1항. 원상회복 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의4제1항제1호. 원상회복 중 ‘1년 이상’. -/
abbrev bound8s4p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 인증의 승계 등 중 ‘1개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제3항. 인증의 승계 등 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항제2호. 인증의 취소 중 ‘3개월 이내’. -/
abbrev bound14p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제1항제3호. 인증의 취소 중 ‘1년 이상’. -/
abbrev bound14p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제5항. 농촌융복합산업 지원 전문기관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제5항. 농촌융복합산업 지원 전문기관 등 중 ‘6개월 이내’. -/
abbrev bound17p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제5항제2호. 농촌융복합산업 지원 전문기관 등 중 ‘1년 이상’. -/
abbrev bound17p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항제2호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound19p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의2. 소규모 농촌융복합산업 사업자 등 우대 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 농촌융복합산업지구 지정의 신청 등 중 각 호의 결합(모두). -/
abbrev allItems30p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제33조제1항. 지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제1항제1호. 지구의 지정 해제 중 ‘1년 이내’. -/
abbrev bound33p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제3항. 지구 육성센터의 지정ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual35p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조의2제1항. 사업장 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의2제1항. 사업장 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound38s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.RuralConvergence
