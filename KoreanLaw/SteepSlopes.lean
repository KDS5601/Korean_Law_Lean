import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 급경사지 재해예방에 관한 법률 -/

namespace KoreanLaw.SteepSlopes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«급경사지» : LegalTerm .steepSlopes :=
  ⟨"급경사지", "제2조제1호", "“급경사지(急傾斜地)”란 택지ㆍ도로ㆍ철도 및 공원시설 등에 부속된 자연 비탈면, 인공 비탈면(옹벽 및 축대 등을 포함한다. 이하 같다) 또는 이와 접한 산지로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«붕괴위험지역» : LegalTerm .steepSlopes :=
  ⟨"붕괴위험지역", "제2조제2호", "“붕괴위험지역”이란 붕괴ㆍ낙석 등으로 국민의 생명과 재산의 피해가 우려되는 급경사지와 그 주변토지로서 제6조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재해» : LegalTerm .steepSlopes :=
  ⟨"재해", "제2조제3호", "“재해”란 「재난 및 안전관리 기본법」 제3조제1호가목의 자연재난으로 급경사지에서 발생하는 피해를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재해위험도평가» : LegalTerm .steepSlopes :=
  ⟨"재해위험도평가", "제2조제4호", "“재해위험도평가”란 급경사지의 붕괴 등과 관련하여 사회적ㆍ지리적 여건, 붕괴위험요인 및 피해예상 규모, 재해발생 이력 등을 분석하기 위하여 경험과 기술을 갖춘 자가 육안 또는 기구 등으로 검사를 실시하고 정량(定量)ㆍ정성(定性)적으로 위험도를 분석ㆍ예측하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .steepSlopes :=
  ⟨"관리기관", "제2조제5호", "“관리기관”이란 급경사지를 소유하거나 관리하는 다음 각 목의 행정기관 및 공공기관을 말한다.\n가. 지방자치단체\n나. 지방산림청\n다. 「한국농어촌공사 및 농지관리기금법」에 따른 한국농어촌공사\n라. 「한국토지주택공사법」에 따른 한국토지주택공사\n마. 삭제\n바. 「국가철도공단법」에 따른 국가철도공단\n사. 「도시철도법」 에 따른 도시철도공사\n아. 「국립공원공단법」에 따른 국립공원공단\n자. 그 밖에 대통령령으로 정하는 행정기관 및 공공기관"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«계측업» : LegalTerm .steepSlopes :=
  ⟨"계측업", "제2조제6호", "“계측업”이란 이 법의 적용을 받는 급경사지 및 기타 대통령령으로 정하는 시설에 대한 상시계측을 업으로 하는 것을 말한다."⟩

/-- 제32조의2제1항. 설치 선언. -/
def «설치».«한국급경사지안전협회» : Institution .steepSlopes :=
  ⟨"한국급경사지안전협회", "제32조의2제1항", .optional, "급경사지에 관한 연구 및 정보교류의 활성화와 급경사지에 대한 안전관리 강화를 지원하기 위하여 한국급경사지안전협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조의2제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제36조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제34조 또는 제35조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 급경사지에 대한 안전점검 중 ‘2회 이상’. -/
abbrev bound5p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제5조제4항. 급경사지에 대한 안전점검 중 ‘1회 이상’. -/
abbrev bound5p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제1항. 붕괴위험지역에서의 행위 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제2항. 붕괴위험지역 정비 중기계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 붕괴위험지역의 정비사업 실시계획 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조. 계측업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제4항. 계측업자의 지위승계 중 ‘14일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제25조제1항. 계측업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 계측업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항제3호. 계측업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound25p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항제6호. 계측업의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound25p1i6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제28조. 성능검사대 행자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 성능검사대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 성능검사대행자의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항제3호. 성능검사대행자의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound29p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조의2제4항. 한국급경사지안전협회의 설립 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 벌칙 중 ‘2년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조. 벌칙 중 ‘1년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.SteepSlopes
