import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시철도법 -/

namespace KoreanLaw.UrbanRailways

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도시교통권역» : LegalTerm .urbanRailways :=
  ⟨"도시교통권역", "제2조제1호", "“도시교통권역”이란 「도시교통정비 촉진법」 제4조에 따라 지정ㆍ고시된 교통권역(交通圈域)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시철도» : LegalTerm .urbanRailways :=
  ⟨"도시철도", "제2조제2호", "“도시철도”란 도시교통의 원활한 소통을 위하여 도시교통권역에서 건설ㆍ운영하는 철도ㆍ모노레일ㆍ노면전차(路面電車)ㆍ선형유도전동기(線形誘導電動機)ㆍ자기부상열차(磁氣浮上列車) 등 궤도(軌道)에 의한 교통시설 및 교통수단을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도시철도시설» : LegalTerm .urbanRailways :=
  ⟨"도시철도시설", "제2조제3호", "“도시철도시설”이란 다음 각 목의 어느 하나에 해당하는 시설(부지를 포함한다)을 말한다.\n가. 도시철도의 선로(線路), 역사(驛舍) 및 역 시설(물류시설, 환승시설 및 역사와 같은 건물에 있는 판매시설ㆍ업무시설ㆍ근린생활시설ㆍ숙박시설ㆍ문화 및 집회시설 등을 포함한다)\n나. 선로 및 도시철도차량을 보수ㆍ정비하기 위한 선로보수기지, 차량정비기지, 차량유치시설, 창고시설 및 기지시설\n다. 도시철도의 전철전력설비, 정보통신설비, 신호 및 열차제어설비\n라. 도시철도 기술의 개발ㆍ시험 및 연구를 위한 시설\n마. 도시철도 경영연수 및 철도전문인력을 양성하기 위한 교육훈련시설\n바. 그 밖에 도시철도의 건설, 유지보수 및 운영을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도시철도사업» : LegalTerm .urbanRailways :=
  ⟨"도시철도사업", "제2조제4호", "“도시철도사업”이란 도시철도건설사업, 도시철도운송사업 및 도시철도부대사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도시철도건설사업» : LegalTerm .urbanRailways :=
  ⟨"도시철도건설사업", "제2조제5호", "“도시철도건설사업”이란 새로운 도시철도시설의 건설, 기존 도시철도시설의 성능 및 기능 향상을 위한 개량, 도시철도시설의 증설 및 도시철도시설의 건설 시 수반되는 용역 업무 등에 해당하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«도시철도운송사업» : LegalTerm .urbanRailways :=
  ⟨"도시철도운송사업", "제2조제6호", "“도시철도운송사업”이란 도시철도와 관련된 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 도시철도시설을 이용한 여객 및 화물 운송\n나. 도시철도차량의 정비 및 열차의 운행 관리\n다. 삭제"⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«도시철도부대사업» : LegalTerm .urbanRailways :=
  ⟨"도시철도부대사업", "제2조제6호의2", "“도시철도부대사업”이란 도시철도시설ㆍ도시철도차량ㆍ도시철도부지 등을 활용한 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 도시철도와 다른 교통수단의 연계운송사업\n나. 도시철도 차량ㆍ장비와 도시철도용품의 제작ㆍ판매ㆍ정비 및 임대사업\n다. 도시철도시설의 유지ㆍ보수 등 국가ㆍ지방자치단체 또는 공공법인 등으로부터 위탁받은 사업\n라. 역세권 및 도시철도시설ㆍ부지를 활용한 개발ㆍ운영 사업으로서 대통령령으로 정하는 사업\n마. 「국가통합교통체계효율화법」에 따른 복합환승센터 개발사업으로서 대통령령으로 정하는 사업\n바. 「물류정책기본법」에 따른 물류사업으로서 대통령령으로 정하는 사업\n사. 「관광진흥법」에 따른 관광사업으로서 대통령령으로 정하는 사업\n아. 「옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률」에 따른 옥외광고사업으로서 대통령령으로 정하는 사업\n자. 가목부터 아목까지의 사업과 관련한 조사ㆍ연구, 정보화, 기술 개발 및 인력 양성에 관한 사업\n차. 가목부터 자목까지의 사업에 딸린 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도시철도건설자» : LegalTerm .urbanRailways :=
  ⟨"도시철도건설자", "제2조제7호", "“도시철도건설자”란 도시철도건설사업을 하는 자로서 제7조제1항에 따라 도시철도사업계획의 승인을 받은 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«도시철도운영자» : LegalTerm .urbanRailways :=
  ⟨"도시철도운영자", "제2조제8호", "“도시철도운영자”란 도시철도운송사업을 하는 자로서 국가, 지방자치단체 및 제26조에 따라 도시철도운송사업 면허를 받은 자(제11호에 따른 민자도시철도운영자를 포함한다)를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«도시철도종사자» : LegalTerm .urbanRailways :=
  ⟨"도시철도종사자", "제2조제9호", "“도시철도종사자”란 도시철도차량의 운전ㆍ운행관리 및 정비 업무, 도시철도 이용자를 상대로 하는 승무 및 역무서비스 업무, 도시철도시설의 유지보수 업무, 그 밖에 도시철도차량의 안전운행 또는 질서유지에 관한 업무에 종사하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«민자도시철도» : LegalTerm .urbanRailways :=
  ⟨"민자도시철도", "제2조제10호", "“민자도시철도”란 「사회기반시설에 대한 민간투자법」 제2조제6호에 따른 민간투자사업으로 건설하는 도시철도를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«민자도시철도운영자» : LegalTerm .urbanRailways :=
  ⟨"민자도시철도운영자", "제2조제11호", "“민자도시철도운영자”란 민자도시철도에 대하여 「사회기반시설에 대한 민간투자법」 제26조제1항에 따라 관리운영권을 설정받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제2항. 취소 법인에 적용되는 2년간의 면허 제한. 단서에 해당하는 취소는 제외한다. -/
abbrev disqualified (cancelled twoYearsElapsed proviso : Prop) : Prop :=
  cancelled ∧ ¬twoYearsElapsed ∧ ¬proviso

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 도시철도망구축계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제6항. 도시철도망구축계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p6 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 노선별 도시철도기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제2항. 사업계획의 승인 등 중 ‘20일 이상’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제28조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제37조제1항. 면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제1항제3호. 면허의 취소 등 중 ‘3개월 이내’. -/
abbrev bound37p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조제1항. 과징금의 부과 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제4항. 폐쇄회로 텔레비전의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제49조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제49조제4항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.UrbanRailways
