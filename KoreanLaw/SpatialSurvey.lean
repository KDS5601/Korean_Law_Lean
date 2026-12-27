import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공간정보의 구축 및 관리 등에 관한 법률 -/

namespace KoreanLaw.SpatialSurvey

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공간정보» : LegalTerm .spatialSurvey :=
  ⟨"공간정보", "제2조제1호", "“공간정보”란 「국가공간정보 기본법」 제2조제1호에 따른 공간정보를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«측량» : LegalTerm .spatialSurvey :=
  ⟨"측량", "제2조제1호의2", "“측량”이란 공간상에 존재하는 일정한 점들의 위치를 측정하고 그 특성을 조사하여 도면 및 수치로 표현하거나 도면상의 위치를 현지(現地)에 재현하는 것을 말하며, 측량용 사진의 촬영, 지도의 제작 및 각종 건설사업에서 요구하는 도면작성 등을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기본측량» : LegalTerm .spatialSurvey :=
  ⟨"기본측량", "제2조제2호", "“기본측량”이란 모든 측량의 기초가 되는 공간정보를 제공하기 위하여 국토교통부장관이 실시하는 측량을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공측량» : LegalTerm .spatialSurvey :=
  ⟨"공공측량", "제2조제3호", "“공공측량”이란 다음 각 목의 측량을 말한다.\n가. 국가, 지방자치단체, 그 밖에 대통령령으로 정하는 기관이 관계 법령에 따른 사업 등을 시행하기 위하여 기본측량을 기초로 실시하는 측량\n나. 가목 외의 자가 시행하는 측량 중 공공의 이해 또는 안전과 밀접한 관련이 있는 측량으로서 대통령령으로 정하는 측량"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지적측량» : LegalTerm .spatialSurvey :=
  ⟨"지적측량", "제2조제4호", "“지적측량”이란 토지를 지적공부에 등록하거나 지적공부에 등록된 경계점을 지상에 복원하기 위하여 제21호에 따른 필지의 경계 또는 좌표와 면적을 정하는 측량을 말하며, 지적확정측량 및 지적재조사측량을 포함한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«지적확정측량» : LegalTerm .spatialSurvey :=
  ⟨"지적확정측량", "제2조제4호의2", "“지적확정측량”이란 제86조제1항에 따른 사업이 끝나 토지의 표시를 새로 정하기 위하여 실시하는 지적측량을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«지적재조사측량» : LegalTerm .spatialSurvey :=
  ⟨"지적재조사측량", "제2조제4호의3", "“지적재조사측량”이란 「지적재조사에 관한 특별법」에 따른 지적재조사사업에 따라 토지의 표시를 새로 정하기 위하여 실시하는 지적측량을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«일반측량» : LegalTerm .spatialSurvey :=
  ⟨"일반측량", "제2조제6호", "“일반측량”이란 기본측량, 공공측량 및 지적측량 외의 측량을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«측량기준점» : LegalTerm .spatialSurvey :=
  ⟨"측량기준점", "제2조제7호", "“측량기준점”이란 측량의 정확도를 확보하고 효율성을 높이기 위하여 특정 지점을 제6조에 따른 측량기준에 따라 측정하고 좌표 등으로 표시하여 측량 시에 기준으로 사용되는 점을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«측량성과» : LegalTerm .spatialSurvey :=
  ⟨"측량성과", "제2조제8호", "“측량성과”란 측량을 통하여 얻은 최종 결과를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«측량기록» : LegalTerm .spatialSurvey :=
  ⟨"측량기록", "제2조제9호", "“측량기록”이란 측량성과를 얻을 때까지의 측량에 관한 작업의 기록을 말한다."⟩

/-- 제2조제9호의2. 정의 선언. -/
def «정의».«지명» : LegalTerm .spatialSurvey :=
  ⟨"지명", "제2조제9호의2", "“지명(地名)”이란 산, 하천, 호수 등과 같이 자연적으로 형성된 지형(地形)이나 교량, 터널, 교차로 등 지물(地物)ㆍ지역(地域)에 부여된 이름을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«지도» : LegalTerm .spatialSurvey :=
  ⟨"지도", "제2조제10호", "“지도”란 측량 결과에 따라 공간상의 위치와 지형 및 지명 등 여러 공간정보를 일정한 축척에 따라 기호나 문자 등으로 표시한 것을 말하며, 정보처리시스템을 이용하여 분석, 편집 및 입력ㆍ출력할 수 있도록 제작된 수치지형도[항공기나 인공위성 등을 통하여 얻은 영상정보를 이용하여 제작하는 정사영상지도(正射映像地圖)를 포함한다]와 이를 이용하여 특정한 주제에 관하여 제작된 지하시설물도ㆍ토지이용현황도 등 대통령령으로 정하는 수치주제도(數値主題圖)를 포함한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«지적소관청» : LegalTerm .spatialSurvey :=
  ⟨"지적소관청", "제2조제18호", "“지적소관청”이란 지적공부를 관리하는 특별자치시장, 시장(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따른 행정시의 시장을 포함하며, 「지방자치법」 제3조제3항에 따라 자치구가 아닌 구를 두는 시의 시장은 제외한다)ㆍ군수 또는 구청장(자치구가 아닌 구의 구청장을 포함한다)을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«지적공부» : LegalTerm .spatialSurvey :=
  ⟨"지적공부", "제2조제19호", "“지적공부”란 토지대장, 임야대장, 공유지연명부, 대지권등록부, 지적도, 임야도 및 경계점좌표등록부 등 지적측량 등을 통하여 조사된 토지의 표시와 해당 토지의 소유자 등을 기록한 대장 및 도면(정보처리시스템을 통하여 기록ㆍ저장된 것을 포함한다)을 말한다."⟩

/-- 제2조제19호의2. 정의 선언. -/
def «정의».«연속지적도» : LegalTerm .spatialSurvey :=
  ⟨"연속지적도", "제2조제19호의2", "“연속지적도”란 지적측량을 하지 아니하고 전산화된 지적도 및 임야도 파일을 이용하여, 도면상 경계점들을 연결하여 작성한 도면으로서 측량에 활용할 수 없는 도면을 말한다."⟩

/-- 제2조제19호의3. 정의 선언. -/
def «정의».«부동산종합공부» : LegalTerm .spatialSurvey :=
  ⟨"부동산종합공부", "제2조제19호의3", "“부동산종합공부”란 토지의 표시와 소유자에 관한 사항, 건축물의 표시와 소유자에 관한 사항, 토지의 이용 및 규제에 관한 사항, 부동산의 가격에 관한 사항 등 부동산에 관한 종합정보를 정보관리체계를 통하여 기록ㆍ저장한 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«토지의 표시» : LegalTerm .spatialSurvey :=
  ⟨"토지의 표시", "제2조제20호", "“토지의 표시”란 지적공부에 토지의 소재ㆍ지번(地番)ㆍ지목(地目)ㆍ면적ㆍ경계 또는 좌표를 등록한 것을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«필지» : LegalTerm .spatialSurvey :=
  ⟨"필지", "제2조제21호", "“필지”란 대통령령으로 정하는 바에 따라 구획되는 토지의 등록단위를 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«지번» : LegalTerm .spatialSurvey :=
  ⟨"지번", "제2조제22호", "“지번”이란 필지에 부여하여 지적공부에 등록한 번호를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«지번부여지역» : LegalTerm .spatialSurvey :=
  ⟨"지번부여지역", "제2조제23호", "“지번부여지역”이란 지번을 부여하는 단위지역으로서 동ㆍ리 또는 이에 준하는 지역을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«지목» : LegalTerm .spatialSurvey :=
  ⟨"지목", "제2조제24호", "“지목”이란 토지의 주된 용도에 따라 토지의 종류를 구분하여 지적공부에 등록한 것을 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«경계점» : LegalTerm .spatialSurvey :=
  ⟨"경계점", "제2조제25호", "“경계점”이란 필지를 구획하는 선의 굴곡점으로서 지적도나 임야도에 도해(圖解) 형태로 등록하거나 경계점좌표등록부에 좌표 형태로 등록하는 점을 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«경계» : LegalTerm .spatialSurvey :=
  ⟨"경계", "제2조제26호", "“경계”란 필지별로 경계점들을 직선으로 연결하여 지적공부에 등록한 선을 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«면적» : LegalTerm .spatialSurvey :=
  ⟨"면적", "제2조제27호", "“면적”이란 지적공부에 등록한 필지의 수평면상 넓이를 말한다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«토지의 이동» : LegalTerm .spatialSurvey :=
  ⟨"토지의 이동", "제2조제28호", "“토지의 이동(異動)”이란 토지의 표시를 새로 정하거나 변경 또는 말소하는 것을 말한다."⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«신규등록» : LegalTerm .spatialSurvey :=
  ⟨"신규등록", "제2조제29호", "“신규등록”이란 새로 조성된 토지와 지적공부에 등록되어 있지 아니한 토지를 지적공부에 등록하는 것을 말한다."⟩

/-- 제2조제30호. 정의 선언. -/
def «정의».«등록전환» : LegalTerm .spatialSurvey :=
  ⟨"등록전환", "제2조제30호", "“등록전환”이란 임야대장 및 임야도에 등록된 토지를 토지대장 및 지적도에 옮겨 등록하는 것을 말한다."⟩

/-- 제2조제31호. 정의 선언. -/
def «정의».«분할» : LegalTerm .spatialSurvey :=
  ⟨"분할", "제2조제31호", "“분할”이란 지적공부에 등록된 1필지를 2필지 이상으로 나누어 등록하는 것을 말한다."⟩

/-- 제2조제32호. 정의 선언. -/
def «정의».«합병» : LegalTerm .spatialSurvey :=
  ⟨"합병", "제2조제32호", "“합병”이란 지적공부에 등록된 2필지 이상을 1필지로 합하여 등록하는 것을 말한다."⟩

/-- 제2조제33호. 정의 선언. -/
def «정의».«지목변경» : LegalTerm .spatialSurvey :=
  ⟨"지목변경", "제2조제33호", "“지목변경”이란 지적공부에 등록된 지목을 다른 지목으로 바꾸어 등록하는 것을 말한다."⟩

/-- 제2조제34호. 정의 선언. -/
def «정의».«축척변경» : LegalTerm .spatialSurvey :=
  ⟨"축척변경", "제2조제34호", "“축척변경”이란 지적도에 등록된 경계점의 정밀도를 높이기 위하여 작은 축척을 큰 축척으로 변경하여 등록하는 것을 말한다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«중앙지적위원회» : Institution .spatialSurvey :=
  ⟨"중앙지적위원회", "제28조제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 국토교통부에 중앙지적위원회를 둔다.\n1. 지적 관련 정책 개발 및 업무 개선 등에 관한 사항\n2. 지적측량기술의 연구ㆍ개발 및 보급에 관한 사항\n3. 제29조제6항에 따른 지적측량 적부심사(適否審査)에 대한 재심사(再審査)\n4. 제39조에 따른 측량기술자 중 지적분야 측량기술자(이하 “지적기술자”라 한다)의 양성에 관한 사항\n5. 제42조에 따른 지적기술자의 업무정지 처분 및 징계요구에 관한 사항"⟩

/-- 제28조제2항. 설치 선언. -/
def «설치».«지방지적위원회» : Institution .spatialSurvey :=
  ⟨"지방지적위원회", "제28조제2항", .required, "제29조에 따른 지적측량에 대한 적부심사 청구사항을 심의ㆍ의결하기 위하여 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)에 지방지적위원회를 둔다."⟩

/-- 제83조제1항. 설치 선언. -/
def «설치».«축척변경위원회» : Institution .spatialSurvey :=
  ⟨"축척변경위원회", "제83조제1항", .required, "축척변경에 관한 사항을 심의ㆍ의결하기 위하여 지적소관청에 축척변경위원회를 둔다."⟩

/-- 제91조제1항. 설치 선언. -/
def «설치».«국가지명위원회» : Institution .spatialSurvey :=
  ⟨"국가지명위원회", "제91조제1항", .required, "지명에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국토교통부에 국가지명위원회를 둔다.\n1. 지명의 제정ㆍ변경 및 폐지에 관한 사항\n2. 지명 관련 법령, 제도 및 정책의 개선에 관한 사항\n3. 그 밖에 지명에 관하여 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제91조제2항. 설치 선언. -/
def «설치».«시ㆍ도 지명위원회» : Institution .spatialSurvey :=
  ⟨"시ㆍ도 지명위원회", "제91조제2항", .required, "관할 지역의 지명의 제정ㆍ변경 및 폐지에 관한 사항과 그 밖에 지명에 관한 중요 사항을 심의ㆍ의결하기 위하여 시ㆍ도에 시ㆍ도 지명위원회를 두고, 시ㆍ군 또는 구(자치구를 말한다. 이하 같다)에 시ㆍ군ㆍ구 지명위원회를 둔다."⟩

/-- 제91조제2항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 지명위원회» : Institution .spatialSurvey :=
  ⟨"시ㆍ군ㆍ구 지명위원회", "제91조제2항", .required, "관할 지역의 지명의 제정ㆍ변경 및 폐지에 관한 사항과 그 밖에 지명에 관한 중요 사항을 심의ㆍ의결하기 위하여 시ㆍ도에 시ㆍ도 지명위원회를 두고, 시ㆍ군 또는 구(자치구를 말한다. 이하 같다)에 시ㆍ군ㆍ구 지명위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 측량기본계획 및 시행계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제93조제7항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
성능검사대행자와 그 검사업무를 담당하는 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제4조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제1항. 측량기본계획 및 시행계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제5항. 측량기준점표지의 설치 및 관리 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제3항. 측량업정보의 종합관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 기본측량성과의 보관 및 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제6항. 기본측량성과 등을 사용한 지도등의 간행 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제2항. 정밀도로지도에 대한 간행심사 등의 특례 중 ‘14일 이내’. -/
abbrev bound15s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제3항. 기본측량성과의 국외 반출 금지 중 ‘1인 이상’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조제2항. 일반측량의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 지적측량의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 지적측량 의뢰 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 지적측량의 적부심사 등 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제3항. 지적측량의 적부심사 등 중 ‘60일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조제3항. 지적측량의 적부심사 등 중 ‘30일 이내’. -/
abbrev bound29p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제5항. 지적측량의 적부심사 등 중 ‘7일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제29조제6항. 지적측량의 적부심사 등 중 ‘90일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 90

/-- 제39조제2항. 측량기술자 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 측량기술자의 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제6항. 측량업의 등록 중 ‘20일 이내’. -/
abbrev bound44p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제46조제1항. 측량업자의 지위 승계 중 ‘30일 이내’. -/
abbrev bound46p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조제3항. 측량업자의 지위 승계 중 ‘20일 이내’. -/
abbrev bound46p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제47조. 측량업등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조. 측량업의 휴업ㆍ폐업 등 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 측량업의 휴업ㆍ폐업 등 신고 중 ‘30일 이내’. -/
abbrev bound48 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제1항. 측량업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제52조제1항. 측량업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제1항제3호. 측량업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound52p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제1항제3호. 측량업의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound52p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제52조제1항제7호. 측량업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound52p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제4항. 측량업의 등록취소 등 중 ‘4천만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제52조의2제2항. 측량업자의 행정처분 효과의 승계 등 중 ‘6개월 이내’. -/
abbrev bound52s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제53조제4항. 등록취소 등의 처분 후 측량업자의 업무 수행 등 중 ‘30일 이내’. -/
abbrev bound53p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제69조제1항. 지적공부의 보존 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제3항. 지적전산자료의 이용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조. 신규등록 신청 중 ‘60일 이내’. -/
abbrev bound77 (days : Nat) : Prop :=
  days ≤ 60

/-- 제78조. 등록전환 신청 중 ‘60일 이내’. -/
abbrev bound78 (days : Nat) : Prop :=
  days ≤ 60

/-- 제79조제2항. 분할 신청 중 ‘60일 이내’. -/
abbrev bound79p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제80조제2항. 합병 신청 중 ‘60일 이내’. -/
abbrev bound80p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제80조제3항. 합병 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조. 지목변경 신청 중 ‘60일 이내’. -/
abbrev bound81 (days : Nat) : Prop :=
  days ≤ 60

/-- 제82조제2항. 바다로 된 토지의 등록말소 신청 중 ‘90일 이내’. -/
abbrev bound82p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제83조제2항. 축척변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제3항. 축척변경 중 ‘3분의 2 이상’. -/
abbrev ratio83p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제84조제3항. 등록사항의 정정 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조. 신청의 대위 중 각 호의 결합(어느 하나). -/
abbrev anyItem87 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제91조의3제1항. 결정된 지명에 대한 재심의 청구 중 ‘30일 이내’. -/
abbrev bound91s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제91조의3제2항. 결정된 지명에 대한 재심의 청구 중 ‘30일 이내’. -/
abbrev bound91s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제91조의3제4항. 결정된 지명에 대한 재심의 청구 중 ‘30일 이내’. -/
abbrev bound91s3p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제91조의4. 자료제출 등의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation91s4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제93조제4항. 성능검사대행자의 등록 등 중 ‘20일 이내’. -/
abbrev bound93p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제93조제6항. 성능검사대행자의 등록 등 중 ‘30일 이내’. -/
abbrev bound93p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제94조. 성능검사대행자 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제96조제1항. 성능검사대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item1s2 item2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제96조제1항. 성능검사대행자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound96p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제96조제3항. 성능검사대행자의 등록취소 등 중 ‘4천만원 이하’(원 단위). -/
abbrev amount96p3 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제99조제1항. 보고 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제100조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem100 (item2 item4 : Prop) : Prop :=
  item2 ∨ item4

/-- 제106조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item3 item4 item5 item6 item9 item10 item13 item14 item14s2 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item9 ∨ item10 ∨ item13 ∨ item14 ∨ item14s2 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제106조제3항. 수수료 등 중 ‘매년’의 주기. -/
abbrev annual106p3 (years : Nat) : Prop :=
  years = 1

/-- 제107조. 벌칙 중 ‘3년 이하’. -/
abbrev bound107 (years : Nat) : Prop :=
  years ≤ 3

/-- 제107조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount107 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제108조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem108 (item1 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제108조. 벌칙 중 ‘2년 이하’. -/
abbrev bound108 (years : Nat) : Prop :=
  years ≤ 2

/-- 제108조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount108 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제109조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제109조. 벌칙 중 ‘1년 이하’. -/
abbrev bound109 (years : Nat) : Prop :=
  years ≤ 1

/-- 제109조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount109 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제110조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare110 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제111조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount111p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제111조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제111조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount111p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제111조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제111조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount111p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SpatialSurvey
