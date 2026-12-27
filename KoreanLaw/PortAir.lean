import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만지역등 대기질 개선에 관한 특별법 -/

namespace KoreanLaw.PortAir

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항만지역등» : LegalTerm .portAir :=
  ⟨"항만지역등", "제2조제1호", "“항만지역등”이란 다음 각 목의 어느 하나에 해당하는 지역을 말한다.\n가. 「항만법」 제2조제4호에 따른 항만구역\n나. 「어촌ㆍ어항법」 제2조제4호에 따른 어항구역\n다. 「영해 및 접속수역법」에 따른 내수, 영해 및 접속수역"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항만대기질관리구역» : LegalTerm .portAir :=
  ⟨"항만대기질관리구역", "제2조제2호", "“항만대기질관리구역”이란 다음 각 목의 지역 중에서 대통령령으로 정하는 지역을 말한다.\n가. 항만지역등 중 대기오염이 심하다고 인정되는 지역\n나. 항만지역등 중 해당 지역에서 배출되는 대기오염물질이 항만지역등의 대기오염에 크게 영향을 미친다고 인정되는 지역"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선박» : LegalTerm .portAir :=
  ⟨"선박", "제2조제3호", "“선박”이란 「해양환경관리법」 제2조제16호에 따른 선박을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«하역장비» : LegalTerm .portAir :=
  ⟨"하역장비", "제2조제4호", "“하역장비”란 「항만운송사업법」 제3조제1호의 항만하역사업에 사용되는 장비(선박과 뗏목은 제외한다)로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .portAir :=
  ⟨"자동차", "제2조제5호", "“자동차”란 「대기환경보전법」 제2조제13호에 따른 자동차를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«항만배출원» : LegalTerm .portAir :=
  ⟨"항만배출원", "제2조제6호", "“항만배출원”이란 항만지역등에서 대기오염물질을 배출하는 선박, 하역장비, 자동차 등으로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«항만사업자» : LegalTerm .portAir :=
  ⟨"항만사업자", "제2조제7호", "“항만사업자”란 「항만법」, 「해운법」 및 「항만운송사업법」 등 관계 법령에 따른 면허ㆍ허가를 받거나 등록을 하고 항만지역등에서 사업을 영위하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항만관리청» : LegalTerm .portAir :=
  ⟨"항만관리청", "제2조제8호", "“항만관리청”이란 「해양환경관리법」 제2조제19호에 따른 항만관리청을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«환경친화적 선박» : LegalTerm .portAir :=
  ⟨"환경친화적 선박", "제2조제9호", "“환경친화적 선박”이란 「환경친화적 선박의 개발 및 보급 촉진에 관한 법률」 제2조제3호에 따른 환경친화적 선박을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제22조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제5항. 종합계획의 수립 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제2항. 하역장비의 배출가스허용기준 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 환경친화적 하역장비로의 전환 촉진 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 자동차의 출입제한 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제24조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제24조. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PortAir
