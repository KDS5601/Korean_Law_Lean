import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기상법 -/

namespace KoreanLaw.Meteorology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기상» : LegalTerm .meteorology :=
  ⟨"기상", "제2조제1호", "“기상”(氣象)이란 비ㆍ눈ㆍ구름ㆍ태풍 등 대기의 여러 현상을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지상» : LegalTerm .meteorology :=
  ⟨"지상", "제2조제2호", "“지상”(地象)이란 땅의 결빙ㆍ서리ㆍ이슬 등 지면 또는 지중에서 일어나는 기상과 밀접한 관련이 있는 여러 현상을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수상» : LegalTerm .meteorology :=
  ⟨"수상", "제2조제3호", "“수상”(水象)이란 물안개ㆍ하천 결빙 및 증발ㆍ유량ㆍ수위ㆍ풍랑ㆍ해일ㆍ너울ㆍ해무 등 육상의 하천, 호수 또는 해양에서 일어나는 기상 또는 지상과 밀접한 관련이 있는 여러 현상을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기상현상» : LegalTerm .meteorology :=
  ⟨"기상현상", "제2조제4호", "“기상현상”이란 다음 각 목의 현상을 말한다.\n가. 기상\n나. 지상\n다. 수상\n라. 대기권 밖의 여러 현상이 기상, 지상 및 수상에 미치는 현상"⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«해양기상» : LegalTerm .meteorology :=
  ⟨"해양기상", "제2조제4호의2", "“해양기상”이란 해양 위의 대기와 해양의 상호작용으로 나타나는 기상현상을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«항공기상» : LegalTerm .meteorology :=
  ⟨"항공기상", "제2조제4호의3", "“항공기상”이란 항공기의 운항에 영향을 미치는 기상현상을 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«수문기상» : LegalTerm .meteorology :=
  ⟨"수문기상", "제2조제4호의4", "“수문기상”(水文氣象)이란 대기와 지면 사이의 물의 순환에 관련된 기상현상을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기상관측» : LegalTerm .meteorology :=
  ⟨"기상관측", "제2조제5호", "“기상관측”이란 기상현상을 과학적 방법으로 관찰ㆍ측정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기후» : LegalTerm .meteorology :=
  ⟨"기후", "제2조제6호", "“기후”란 일정 기간 특정 지역에서의 기상현상의 평균상태를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기상업무» : LegalTerm .meteorology :=
  ⟨"기상업무", "제2조제8호", "“기상업무”란 다음 각 목의 업무를 말한다.\n가. 기상관측 및 예보\n나. 삭제\n다. 삭제\n라. 기상현상 및 기후에 관한 통계ㆍ정보의 교환, 조사, 분석, 연구 및 그 부대업무"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«예보» : LegalTerm .meteorology :=
  ⟨"예보", "제2조제9호", "“예보”란 기상관측 결과, 수치예측 결과, 기후정보 등을 기초로 한 예상을 발표하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«특보» : LegalTerm .meteorology :=
  ⟨"특보", "제2조제10호", "“특보”란 기상현상으로 인하여 중대한 재해가 발생될 것이 예상될 때 이에 대하여 주의를 환기하거나 경고를 하는 예보를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기상측기» : LegalTerm .meteorology :=
  ⟨"기상측기", "제2조제11호", "“기상측기”(氣象測器)란 기상관측에 사용되는 기계ㆍ기구 또는 장치를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«기상시설» : LegalTerm .meteorology :=
  ⟨"기상시설", "제2조제13호", "“기상시설”이란 기상업무 수행에 필요한 관측시설, 예보시설, 통신시설 및 이를 설치ㆍ운영하기 위한 건축물 등 그 부대시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«기상정보시스템» : LegalTerm .meteorology :=
  ⟨"기상정보시스템", "제2조제14호", "“기상정보시스템”이란 국내외의 기상업무에 관한 자료를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ표출ㆍ송수신 및 활용할 수 있도록 체계적으로 구성된 기기ㆍ프로그램 및 데이터베이스 등의 결합체를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«기상기후데이터» : LegalTerm .meteorology :=
  ⟨"기상기후데이터", "제2조제15호", "“기상기후데이터”란 기상정보시스템이나 「지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 법률」 제17조제2항에 따른 국가지진종합정보시스템을 통하여 수집ㆍ생산ㆍ관리하는 자료 또는 정보와 「기후ㆍ기후변화 감시 및 예측 등에 관한 법률」 제12조제1항에 따른 기후ㆍ기후변화 감시 및 예측 정보를 말한다."⟩

/-- 제17조의4제1항. 설치 선언. -/
def «설치».«국가기상센터» : Institution .meteorology :=
  ⟨"국가기상센터", "제17조의4제1항", .optional, "기상청장은 국민의 생명ㆍ신체 및 재산에 위험을 일으킬 수 있는 기상현상의 실황 및 그 변화를 상시적으로 감시하고 예보 및 특보를 효율적으로 생산ㆍ전달하기 위하여 기상청에 국가기상센터를 설치ㆍ운영할 수 있다."⟩

/-- 제17조의4제2항. 설치 선언. -/
def «설치».«지역기상센터» : Institution .meteorology :=
  ⟨"지역기상센터", "제17조의4제2항", .optional, "기상청장은 인구 분포, 지형, 도시ㆍ농촌 등 지역 특성, 교통 밀집도 등을 고려하여 기상현상의 실황 및 그 변화를 상시적으로 감시하고 예보 및 특보의 생산ㆍ전달이 효율적으로 이루어져야 할 필요가 있다고 인정하는 경우 해당 지역을 관할하는 지방기상청에 지역기상센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국가기상 기본계획 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제6조제2항. 계획수립 등을 위한 협조. 해당 협조요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제17조의5제2항. 개발원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제47조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제35조의3에 따른 교육기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제50조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제48조 또는 제49조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가기상 기본계획 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 국가기상 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 국가기상 기본계획 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 계획수립 등을 위한 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 특수 관측자료의 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제2항. 기상현상에 관한 긴급방송의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의3제1항. 예보관의 자격 및 업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제1항. 기상재난 방지를 위한 기관 간 협력 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation19s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제2항. 기상업무에 관한 연구개발사업의 추진 중 ‘매년’의 주기. -/
abbrev annual32p2 (years : Nat) : Prop :=
  years = 1

/-- 제35조제3항. 예보관 등 기상업무 종사자에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의3제3항. 교육기관의 지정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조의4제1항. 교육기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의4제1항. 교육기관의 지정 취소 등 중 ‘2개월 이내’. -/
abbrev bound35s4p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제35조의4제2항. 교육기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조의4제2항. 교육기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound35s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의4제2항제2호. 교육기관의 지정 취소 등 중 ‘3회 이상’. -/
abbrev bound35s4p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제39조. 기상시설의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제3항. 손실보상 중 ‘1개월 이내’. -/
abbrev bound42p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제48조. 벌칙 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조. 벌칙 중 ‘1년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Meteorology
