import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌마을 주거환경 개선 및 리모델링 촉진을 위한 특별법 -/

namespace KoreanLaw.RuralHousing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralHousing :=
  ⟨"농어촌", "제2조제1호", "“농어촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«리모델링» : LegalTerm .ruralHousing :=
  ⟨"리모델링", "제2조제2호", "“리모델링”이란 건축물의 노후화 억제 또는 기능향상 등을 위하여 증축ㆍ개축 또는 대수선을 하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정비구역» : LegalTerm .ruralHousing :=
  ⟨"정비구역", "제2조제3호", "“정비구역”이란 농어촌마을을 정비하기 위하여 제6조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정비사업» : LegalTerm .ruralHousing :=
  ⟨"정비사업", "제2조제4호", "“정비사업”이란 이 법에서 정한 절차에 따라 정비구역에서 정비기반시설을 정비하고 농어촌주택(이에 부속되는 건축물 및 토지를 포함한다. 이하 같다), 주거환경 및 농어촌경관 등을 개량하거나 건설하는 다음 각 목의 사업을 말한다.\n가. 전면 재정비사업: 정비기반시설과 노후ㆍ불량 농어촌주택이 극히 열악한 기존 마을과 연접한 지역을 정비구역으로 지정하여 새롭게 마을을 전면 정비하는 사업\n나. 연계형 개발사업: 정비기반시설이 열악한 기존 마을과 연접한 지역을 정비구역으로 지정하여 기존 마을의 정비기반시설을 확충ㆍ재정비하고, 노후ㆍ불량 농어촌주택을 정비하여 연접한 지역을 새로운 마을로 개발하는 사업\n다. 유지보전형 개발사업: 「국토의 계획 및 이용에 관한 법률」 제2조제4호에 따른 도시ㆍ군관리계획을 변경하지 아니하고 기존 마을을 보전하면서 노후ㆍ불량 농어촌주택의 리모델링, 정비기반시설의 확충ㆍ재정비를 통하여 주거환경을 개선하는 사업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .ruralHousing :=
  ⟨"사업시행자", "제2조제5호", "“사업시행자”란 정비사업을 시행하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«노후ㆍ불량 농어촌주택» : LegalTerm .ruralHousing :=
  ⟨"노후ㆍ불량 농어촌주택", "제2조제6호", "“노후ㆍ불량 농어촌주택”이란 장기간 독립된 주거생활을 할 수 있는 구조로 된 농어촌주택으로서 다음 각 목의 주택을 말한다.\n가. 슬레이트가 사용된 농어촌주택\n나. 건축물이 훼손되거나 일부가 멸실되어 붕괴 및 그 밖의 안전사고의 우려가 있는 농어촌주택\n다. 건축물의 기능적 결함, 부실시공 또는 노후화로 인한 구조적 결함 등으로 철거가 불가피한 농어촌주택\n라. 시장, 군수, 광역시의 자치구 구청장(이하 “시장ㆍ군수ㆍ구청장”이라 한다)이 거주 또는 사용 여부를 확인한 날부터 1년 이상 아무도 거주하지 아니하거나 사용하지 아니하는 농어촌주택"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«정비기반시설» : LegalTerm .ruralHousing :=
  ⟨"정비기반시설", "제2조제7호", "“정비기반시설”이란 도로, 상수도ㆍ하수도 및 오수ㆍ폐수 정화시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공동이용시설» : LegalTerm .ruralHousing :=
  ⟨"공동이용시설", "제2조제8호", "“공동이용시설”이란 주민이 공동으로 사용하는 마을회관ㆍ공동작업장 및 그 밖에 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공동형 농어촌주택» : LegalTerm .ruralHousing :=
  ⟨"공동형 농어촌주택", "제2조제9호", "“공동형 농어촌주택”이란 독거노인, 소년ㆍ소녀가장 등 농어촌 취약계층의 복지증진을 위하여 기존의 경로당, 폐교, 제6호라목의 주택 등을 활용한 공동생활형 주택을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«대지» : LegalTerm .ruralHousing :=
  ⟨"대지", "제2조제10호", "“대지”란 정비사업에 의하여 조성된 토지를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«토지등소유자» : LegalTerm .ruralHousing :=
  ⟨"토지등소유자", "제2조제11호", "“토지등소유자”란 정비구역에 소재한 토지 또는 건축물의 소유자 또는 그 지상권자를 말한다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«농어촌주거환경지원센터» : Institution .ruralHousing :=
  ⟨"농어촌주거환경지원센터", "제38조제1항", .optional, "농림축산식품부장관 및 해양수산부장관은 정비사업에 필요한 업무를 지원하기 위하여 농어촌주거환경지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제44조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 농어촌마을 정비 종합계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 정비계획의 수립 및 정비구역의 지정 중 ‘30일 이상’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제6조제2항. 정비계획의 수립 및 정비구역의 지정 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제9조제1항. 정비구역 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제2호. 정비구역 해제 중 ‘3분의 2 이상’. -/
abbrev ratio9p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 정비구역 해제 중 ‘30일 이상’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제10조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 사업시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 농어촌마을 정비조합의 설립 및 추진위원회의 구성 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제3항. 농어촌마을 정비조합의 설립 및 추진위원회의 구성 중 ‘3분의 2 이상’. -/
abbrev ratio13p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제2항. 실시계획의 작성 등 중 ‘3분의 2 이상’. -/
abbrev ratio16p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제2항. 실시계획의 작성 등 중 ‘2분의 1 이하’. -/
abbrev ratio16p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제16조제4항. 실시계획의 작성 등 중 ‘14일 이상’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제19조제3항. 임시수용시설의 설치 등 중 ‘30일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 소유자의 확인이 곤란한 농어촌주택 등에 대한 처분 중 ‘2회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제26조제1항. 소유자의 확인이 곤란한 농어촌주택 등에 대한 처분 중 ‘30일 이상’. -/
abbrev bound26p1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제26조제4항. 소유자의 확인이 곤란한 농어촌주택 등에 대한 처분 중 ‘2인 이상’. -/
abbrev bound26p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조제2항. 건축물의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 건축물의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 국유재산ㆍ공유재산의 처분 등 중 ‘20일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조제6항. 국유재산ㆍ공유재산의 처분 등 중 ‘3년 이내’. -/
abbrev bound36p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제44조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound44p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RuralHousing
