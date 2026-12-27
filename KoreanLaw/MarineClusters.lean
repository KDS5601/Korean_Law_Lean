import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양산업클러스터의 지정 및 육성 등에 관한 특별법 -/

namespace KoreanLaw.MarineClusters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양산업클러스터» : LegalTerm .marineClusters :=
  ⟨"해양산업클러스터", "제2조제1호", "“해양산업클러스터”란 해양산업과 해양연관산업의 집적 및 융복합을 촉진하기 위하여 유휴항만시설을 중심으로 조성된 지역으로서 제9조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유휴항만시설» : LegalTerm .marineClusters :=
  ⟨"유휴항만시설", "제2조제2호", "“유휴항만시설”이란 「항만법」 제2조제5호에 따른 항만시설로서 신규항만시설 조성 등으로 화물처리 기능이 현저히 축소된 항만시설로 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양산업» : LegalTerm .marineClusters :=
  ⟨"해양산업", "제2조제3호", "“해양산업”이란 「해양수산발전 기본법」 제3조제3호에 따른 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양연관산업» : LegalTerm .marineClusters :=
  ⟨"해양연관산업", "제2조제4호", "“해양연관산업”이란 해양산업과 전ㆍ후방산업 연관효과가 크거나 융복합화를 통한 고도화의 가능성이 높은 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«핵심산업» : LegalTerm .marineClusters :=
  ⟨"핵심산업", "제2조제5호", "“핵심산업”이란 제9조에 따라 지정된 해양산업클러스터에서 중점적으로 육성하려는 해양산업과 해양연관산업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .marineClusters :=
  ⟨"외국인", "제2조제6호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해양산업클러스터 개발사업» : LegalTerm .marineClusters :=
  ⟨"해양산업클러스터 개발사업", "제2조제7호", "“해양산업클러스터 개발사업”이란 해양산업클러스터를 조성하기 위하여 시행하는 다음 각 목의 사업을 말한다.\n가. 해양산업 및 해양연관산업 집적 및 융복합을 촉진하기 위한 시설의 용지조성사업 및 건축사업\n나. 해양산업 및 해양연관산업 발전을 위한 교육ㆍ연구시설의 용지조성사업 및 건축사업\n다. 해양산업클러스터의 효율 증진을 위한 업무시설ㆍ정보처리시설ㆍ지원시설ㆍ전시시설ㆍ유통시설 등의 용지조성사업 및 건축사업\n라. 해양산업클러스터의 기능 향상을 위한 주거시설ㆍ문화시설ㆍ의료복지시설ㆍ체육시설ㆍ교육시설ㆍ관광휴양시설 등의 용지조성사업 및 건축사업과 공원조성사업\n마. 공업용수와 생활용수의 공급시설사업\n바. 도로ㆍ철도ㆍ항만ㆍ궤도ㆍ운하ㆍ유수지(遊水池) 및 저수지 건설사업\n사. 전기ㆍ통신ㆍ가스ㆍ유류ㆍ증기 및 원료 등의 수급시설사업\n아. 하수도ㆍ폐기물처리시설, 그 밖의 환경오염방지시설 사업\n자. 그 밖에 가목부터 아목까지의 사업에 부대되는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제38조. 개발사업시행자의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제41조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제40조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제6항. 해양산업클러스터기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제8항. 해양산업클러스터의 개발계획 수립과 지정 등 중 ‘14일 이상’. -/
abbrev bound9p8 (days : Nat) : Prop :=
  days ≥ 14

/-- 제11조. 개발계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems11 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제14조제1항. 해양산업클러스터의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 국유ㆍ공유 재산의 사용 등의 특례 중 ‘50년 이내’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 50

/-- 제22조제2항. 전문인력의 양성 등 중 각 호의 결합(모두). -/
abbrev allItems22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조제1항. 개발사업시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항. 개발사업시행자의 지정 취소 및 대체 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 실시계획의 승인 등 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제3항. 실시계획의 승인 등 중 ‘6개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제6항. 실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound28p6 (days : Nat) : Prop :=
  days ≥ 14

/-- 제30조제1항. 개발사업의 시작 중 ‘1년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제3항. 토지수용 중 ‘3분의 2 이상’. -/
abbrev ratio31p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제31조제3항. 토지수용 중 ‘2분의 1 이상’. -/
abbrev ratio31p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제40조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제40조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MarineClusters
