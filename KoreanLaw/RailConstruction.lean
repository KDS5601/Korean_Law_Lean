import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도의 건설 및 철도시설 유지관리에 관한 법률 -/

namespace KoreanLaw.RailConstruction

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .railConstruction :=
  ⟨"철도", "제2조제1호", "“철도”란 여객 또는 화물을 운송하는 데 필요한 철도시설과 철도차량 및 이와 관련된 운영ㆍ지원체계가 유기적으로 구성된 운송체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«고속철도» : LegalTerm .railConstruction :=
  ⟨"고속철도", "제2조제2호", "“고속철도”란 열차가 주요 구간을 시속 200킬로미터 이상으로 주행하는 철도로서 국토교통부장관이 그 노선을 지정ㆍ고시하는 철도를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«광역철도» : LegalTerm .railConstruction :=
  ⟨"광역철도", "제2조제3호", "“광역철도”란 「대도시권 광역교통관리에 관한 특별법」 제2조제2호나목에 따른 철도를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«일반철도» : LegalTerm .railConstruction :=
  ⟨"일반철도", "제2조제4호", "“일반철도”란 고속철도와 「도시철도법」에 따른 도시철도를 제외한 철도를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«철도망» : LegalTerm .railConstruction :=
  ⟨"철도망", "제2조제5호", "“철도망”이란 철도시설이 서로 유기적인 기능을 발휘할 수 있도록 체계적으로 구성한 철도 교통망을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«철도시설» : LegalTerm .railConstruction :=
  ⟨"철도시설", "제2조제6호", "“철도시설”이란 다음 각 목의 어느 하나에 해당하는 시설(부지를 포함한다)을 말한다.\n가. 철도의 선로(선로에 딸리는 시설을 포함한다), 역 시설(물류시설, 환승 시설 및 역사(驛舍)와 같은 건물에 있는 판매시설ㆍ업무시설ㆍ근린생활시설ㆍ숙박시설ㆍ문화 및 집회시설 등을 포함한다) 및 철도 운영을 위한 건축물ㆍ건축설비\n나. 선로 및 철도차량을 보수ㆍ정비하기 위한 선로 보수기지, 차량 정비기지 및 차량 유치시설\n다. 철도의 전철전력설비, 정보통신설비, 신호 및 열차 제어설비\n라. 철도노선 간 또는 다른 교통수단과의 연계 운영에 필요한 시설\n마. 철도기술의 개발ㆍ시험 및 연구를 위한 시설\n바. 철도경영연수 및 철도전문인력의 교육훈련을 위한 시설\n사. 그 밖에 철도의 건설ㆍ유지보수 및 운영을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«철도건설사업» : LegalTerm .railConstruction :=
  ⟨"철도건설사업", "제2조제7호", "“철도건설사업”이란 새로운 철도의 건설, 기존 철도노선의 직선화ㆍ전철화 및 복선화, 철도차량기지의 건설과 철도역 시설의 신설ㆍ개량 등을 위한 다음 각 목의 사업을 말한다.\n가. 제6호 각 목의 시설 건설사업\n나. 제6호 각 목에 따른 건설사업으로 인하여 주거지를 상실하는 자를 위한 주거시설 등 생활편익시설의 기반조성사업\n다. 제15조제1항에 따라 설치하는 공공시설ㆍ군사시설 또는 공용 건축물(철도시설은 제외한다)의 건설사업\n라. 건설된 철도시설의 토지등(「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제2조제1호에 따른 토지등을 말한다)을 취득하거나 그 사용권원(使用權原)을 확보하는 사업"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«철도시설관리자» : LegalTerm .railConstruction :=
  ⟨"철도시설관리자", "제2조제8호", "“철도시설관리자”란 「철도안전법」 제2조제9호에 따른 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«정기점검» : LegalTerm .railConstruction :=
  ⟨"정기점검", "제2조제9호", "“정기점검”이란 철도시설의 유지관리를 위하여 경험과 기술을 갖춘 자가 육안이나 점검기구(센서 등 원격으로 점검하는 방식을 포함한다) 등을 사용하여 철도시설의 안전성과 성능을 조사하는 일상적인 활동을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«긴급점검» : LegalTerm .railConstruction :=
  ⟨"긴급점검", "제2조제10호", "“긴급점검”이란 철도시설의 붕괴ㆍ전도ㆍ장애 등으로 인한 재난 또는 재해가 발생할 우려가 있는 경우에 철도시설의 물리적ㆍ기능적 결함을 신속하게 발견하기 위하여 실시하는 활동을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«정밀진단» : LegalTerm .railConstruction :=
  ⟨"정밀진단", "제2조제11호", "“정밀진단”이란 철도시설의 물리적ㆍ기능적 결함을 발견하고 그에 대한 신속하고 적절한 조치를 하기 위하여 물리적 안전성과 성능저하의 원인 등을 조사ㆍ측정ㆍ평가하여 보수ㆍ보강 등의 방법을 제시하는 활동을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«성능평가» : LegalTerm .railConstruction :=
  ⟨"성능평가", "제2조제12호", "“성능평가”란 철도시설의 안전과 기능을 유지하기 위하여 요구되는 철도시설의 안전성, 내구성, 사용성 등의 성능을 종합적으로 평가하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .railConstruction :=
  ⟨"유지관리", "제2조제13호", "“유지관리”란 철도시설의 기능을 보전하고 철도시설 이용자의 편의와 안전을 높이기 위하여 철도시설을 일상적으로 점검ㆍ정비하고 손상된 부분을 원상복구하며 경과시간에 따라 요구되는 철도시설의 보수ㆍ보강 등에 필요한 활동을 하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«도급» : LegalTerm .railConstruction :=
  ⟨"도급", "제2조제14호", "“도급(都給)”이란 원도급ㆍ하도급ㆍ위탁, 그 밖에 명칭 여하를 불문하고 제44조에 따른 정기점검등을 완료하기로 약정하고, 상대방이 그 일의 결과에 대하여 대가를 지급하기로 한 계약을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .railConstruction :=
  ⟨"하도급", "제2조제15호", "“하도급”이란 도급받은 제44조에 따른 정기점검등에 대한 용역의 전부 또는 일부를 도급하기 위하여 수급인(受給人)이 제3자와 체결하는 계약을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조의2제1항. 정기점검등 전문기관의 하도급 허용 사유와 총 도급액 비율·분야별 횟수. -/
abbrev subcontract (subcontracting prescribedCase : Prop) (totalWon subcontractWon timesInField :
    Nat) : Prop :=
  subcontracting → prescribedCase ∧ totalWon > 0 ∧ 2 * subcontractWon ≤ totalWon ∧
    timesInField = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 국가철도망구축계획의 수립 및 변경 중 ‘5년마다’. -/
abbrev cycle4p4 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 철도망계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조. 철도건설에 관한 사항의 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 철도건설사업별 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제9조제9항. 철도건설사업별 실시계획의 승인 중 ‘5년 이내’. -/
abbrev bound9p9 (years : Nat) : Prop :=
  years ≤ 5

/-- 제11조제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제3항. 국공유재산의 대부 등 중 ‘90일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조제1항. 철도건설사업의 촉진 및 품질향상 등을 위한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 철도시설의 유지관리 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle24p1 (years : Nat) : Prop :=
  years = 5

/-- 제24조제2항. 철도시설의 유지관리 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제25조제1항. 시ㆍ도 철도시설 유지관리계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle25p1 (years : Nat) : Prop :=
  years = 5

/-- 제25조제4항. 시ㆍ도 철도시설 유지관리계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제1항. 철도시설 유지관리 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조제4항. 철도시설 유지관리 시행계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제3항. 철도시설정보관리체계의 구축ㆍ운영 등 중 ‘매년’의 주기. -/
abbrev annual28p3 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 정밀진단의 실시 중 ‘10년 이상’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제33조의2제2항. 정밀진단ㆍ성능평가 결과보고서의 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제1항. 철도역사의 안전 및 이용편의 수준평가 등 중 ‘5년마다’. -/
abbrev cycle34p1 (years : Nat) : Prop :=
  years = 5

/-- 제34조제6항. 철도역사의 안전 및 이용편의 수준평가 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 업무의 정지 중 ‘6개월 이내’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제2항. 철도시설의 유지관리 실태점검 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의2제1항. 하도급 제한 등 중 ‘100분의 50 이하’. -/
abbrev ratio44s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제44조의3제3항. 철도시설 안전진단전문기관의 등록 등 중 ‘30일 이내’. -/
abbrev bound44s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조의3제5항. 철도시설 안전진단전문기관의 등록 등 중 ‘1년 이상’. -/
abbrev bound44s3p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조의4. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조의6. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제44조의6. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound44s6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조의6제2호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound44s6i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제44조의6제8호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound44s6i8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조의6제10호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound44s6i10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제44조의7제2항. 행정처분 후의 업무수행 중 ‘30일 이내’. -/
abbrev bound44s7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제45조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제45조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.RailConstruction
