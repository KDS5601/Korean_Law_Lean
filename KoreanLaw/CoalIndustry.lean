import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석탄산업법 -/

namespace KoreanLaw.CoalIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석탄산업» : LegalTerm .coalIndustry :=
  ⟨"석탄산업", "제2조제1호", "“석탄산업”이란 석탄광업 및 석탄가공업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석탄광업» : LegalTerm .coalIndustry :=
  ⟨"석탄광업", "제2조제2호", "“석탄광업”이란 석탄의 탐사 및 채굴과 이에 부수되는 선탄(選炭) 등의 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«석탄광업자» : LegalTerm .coalIndustry :=
  ⟨"석탄광업자", "제2조제3호", "“석탄광업자”란 석탄광업을 영위하는 광업권자 및 조광권자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«석탄가공업» : LegalTerm .coalIndustry :=
  ⟨"석탄가공업", "제2조제4호", "“석탄가공업”이란 석탄가공제품을 제조하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«석탄가공업자» : LegalTerm .coalIndustry :=
  ⟨"석탄가공업자", "제2조제5호", "“석탄가공업자”란 석탄가공업을 영위하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«광업권» : LegalTerm .coalIndustry :=
  ⟨"광업권", "제2조제6호", "“광업권”(鑛業權) 또는 “조광권”(租鑛權)이란 각각 대상 광물의 종류가 석탄인 「광업법」상의 광업권 또는 조광권을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«조광권» : LegalTerm .coalIndustry :=
  ⟨"조광권", "제2조제6호", "“광업권”(鑛業權) 또는 “조광권”(租鑛權)이란 각각 대상 광물의 종류가 석탄인 「광업법」상의 광업권 또는 조광권을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«석탄가공제품» : LegalTerm .coalIndustry :=
  ⟨"석탄가공제품", "제2조제7호", "“석탄가공제품”이란 석탄을 주 원료로 하여 가공된 제품으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«광해» : LegalTerm .coalIndustry :=
  ⟨"광해", "제2조제8호", "“광해”(鑛害)란 석탄산업을 영위하면서 발생하는 토지의 굴착, 갱내수(坑內水)나 폐수의 유출, 폐석의 유실(流失)이나 석탄가루의 날림 등으로 인한 피해를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«탄광지역» : LegalTerm .coalIndustry :=
  ⟨"탄광지역", "제2조제9호", "“탄광지역”이란 탄광이 있는 지역 또는 탄광에 인접한 지역으로서 석탄산업이 지역경제에 크게 영향을 주는 시 또는 군 단위 행정구역을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조의2. 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제46조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제43조 또는 제44조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 석탄산업장기계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제3조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 인접광구의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항제2호. 인접광구의 사용 중 ‘3개월 이내’. -/
abbrev bound6p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조. 석탄가공업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제1항. 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제3항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제4항. 등록의 취소 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제22조. 석탄가공업의 휴업ㆍ폐업 신고 등 중 ‘6개월 이상’. -/
abbrev bound22 (months : Nat) : Prop :=
  months ≥ 6

/-- 제24조의2제5항. 석탄 및 석탄가공제품 판매가격의 최고액 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제6항. 석탄 및 석탄가공제품 판매가격의 최고액 지정 등 중 ‘5년 이내’. -/
abbrev bound24s2p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 보고 및 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의9제3항. 탄광지역진흥사업계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s9p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의11. 예산에의 계상 중 ‘매년’의 주기. -/
abbrev annual39s11 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제45조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CoalIndustry
