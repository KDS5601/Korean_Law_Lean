import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국토의 계획 및 이용에 관한 법률 -/

namespace KoreanLaw.LandPlanning

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«광역도시계획» : LegalTerm .landPlanning :=
  ⟨"광역도시계획", "제2조제1호", "“광역도시계획”이란 제10조에 따라 지정된 광역계획권의 장기발전방향을 제시하는 계획을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시ㆍ군계획» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군계획", "제2조제2호", "“도시ㆍ군계획”이란 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도ㆍ시 또는 군(광역시의 관할 구역에 있는 군은 제외한다. 이하 같다)의 관할 구역에 대하여 수립하는 공간구조와 발전방향에 대한 계획으로서 도시ㆍ군기본계획과 도시ㆍ군관리계획으로 구분한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도시ㆍ군기본계획» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군기본계획", "제2조제3호", "“도시ㆍ군기본계획”이란 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도ㆍ시 또는 군의 관할 구역 및 생활권에 대하여 기본적인 공간구조와 장기발전방향을 제시하는 종합계획으로서 도시ㆍ군관리계획 수립의 지침이 되는 계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도시ㆍ군관리계획» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군관리계획", "제2조제4호", "“도시ㆍ군관리계획”이란 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도ㆍ시 또는 군의 개발ㆍ정비 및 보전을 위하여 수립하는 토지 이용, 교통, 환경, 경관, 안전, 산업, 정보통신, 보건, 복지, 안보, 문화 등에 관한 다음 각 목의 계획을 말한다.\n가. 용도지역ㆍ용도지구의 지정 또는 변경에 관한 계획\n나. 개발제한구역, 도시자연공원구역, 시가화조정구역(市街化調整區域), 수산자원보호구역의 지정 또는 변경에 관한 계획\n다. 기반시설의 설치ㆍ정비 또는 개량에 관한 계획\n라. 도시개발사업이나 정비사업에 관한 계획\n마. 지구단위계획구역의 지정 또는 변경에 관한 계획과 지구단위계획\n바. 삭제\n사. 도시혁신구역의 지정 또는 변경에 관한 계획과 도시혁신계획\n아. 복합용도구역의 지정 또는 변경에 관한 계획과 복합용도계획\n자. 도시ㆍ군계획시설입체복합구역의 지정 또는 변경에 관한 계획"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지구단위계획» : LegalTerm .landPlanning :=
  ⟨"지구단위계획", "제2조제5호", "“지구단위계획”이란 도시ㆍ군계획 수립 대상지역의 일부에 대하여 토지 이용을 합리화하고 그 기능을 증진시키며 미관을 개선하고 양호한 환경을 확보하며, 그 지역을 체계적ㆍ계획적으로 관리하기 위하여 수립하는 도시ㆍ군관리계획을 말한다."⟩

/-- 제2조제5호의3. 정의 선언. -/
def «정의».«성장관리계획» : LegalTerm .landPlanning :=
  ⟨"성장관리계획", "제2조제5호의3", "“성장관리계획”이란 성장관리계획구역에서의 난개발을 방지하고 계획적인 개발을 유도하기 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제5호의4. 정의 선언. -/
def «정의».«공간재구조화계획» : LegalTerm .landPlanning :=
  ⟨"공간재구조화계획", "제2조제5호의4", "“공간재구조화계획”이란 토지의 이용 및 건축물이나 그 밖의 시설의 용도ㆍ건폐율ㆍ용적률ㆍ높이 등을 완화하는 용도구역의 효율적이고 계획적인 관리를 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제5호의5. 정의 선언. -/
def «정의».«도시혁신계획» : LegalTerm .landPlanning :=
  ⟨"도시혁신계획", "제2조제5호의5", "“도시혁신계획”이란 창의적이고 혁신적인 도시공간의 개발을 목적으로 도시혁신구역에서의 토지의 이용 및 건축물의 용도ㆍ건폐율ㆍ용적률ㆍ높이 등의 제한에 관한 사항을 따로 정하기 위하여 공간재구조화계획으로 결정하는 도시ㆍ군관리계획을 말한다."⟩

/-- 제2조제5호의6. 정의 선언. -/
def «정의».«복합용도계획» : LegalTerm .landPlanning :=
  ⟨"복합용도계획", "제2조제5호의6", "“복합용도계획”이란 주거ㆍ상업ㆍ산업ㆍ교육ㆍ문화ㆍ의료 등 다양한 도시기능이 융복합된 공간의 조성을 목적으로 복합용도구역에서의 건축물의 용도별 구성비율 및 건폐율ㆍ용적률ㆍ높이 등의 제한에 관한 사항을 따로 정하기 위하여 공간재구조화계획으로 결정하는 도시ㆍ군관리계획을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .landPlanning :=
  ⟨"기반시설", "제2조제6호", "“기반시설”이란 다음 각 목의 시설로서 대통령령으로 정하는 시설을 말한다.\n가. 도로ㆍ철도ㆍ항만ㆍ공항ㆍ주차장 등 교통시설\n나. 광장ㆍ공원ㆍ녹지 등 공간시설\n다. 유통업무설비, 수도ㆍ전기ㆍ가스공급설비, 방송ㆍ통신시설, 공동구 등 유통ㆍ공급시설\n라. 학교ㆍ공공청사ㆍ문화시설 및 공공필요성이 인정되는 체육시설 등 공공ㆍ문화체육시설\n마. 하천ㆍ유수지(遊水池)ㆍ방화설비 등 방재시설\n바. 장사시설 등 보건위생시설\n사. 하수도, 폐기물처리 및 재활용시설, 빗물저장 및 이용시설 등 환경기초시설"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도시ㆍ군계획시설» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군계획시설", "제2조제7호", "“도시ㆍ군계획시설”이란 기반시설 중 도시ㆍ군관리계획으로 결정된 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«광역시설» : LegalTerm .landPlanning :=
  ⟨"광역시설", "제2조제8호", "“광역시설”이란 기반시설 중 광역적인 정비체계가 필요한 다음 각 목의 시설로서 대통령령으로 정하는 시설을 말한다.\n가. 둘 이상의 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도ㆍ시 또는 군의 관할 구역에 걸쳐 있는 시설\n나. 둘 이상의 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도ㆍ시 또는 군이 공동으로 이용하는 시설"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공동구» : LegalTerm .landPlanning :=
  ⟨"공동구", "제2조제9호", "“공동구”란 전기ㆍ가스ㆍ수도 등의 공급설비, 통신시설, 하수도시설 등 지하매설물을 공동 수용함으로써 미관의 개선, 도로구조의 보전 및 교통의 원활한 소통을 위하여 지하에 설치하는 시설물을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«도시ㆍ군계획시설사업» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군계획시설사업", "제2조제10호", "“도시ㆍ군계획시설사업”이란 도시ㆍ군계획시설을 설치ㆍ정비 또는 개량하는 사업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«도시ㆍ군계획사업» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군계획사업", "제2조제11호", "“도시ㆍ군계획사업”이란 도시ㆍ군관리계획을 시행하기 위한 다음 각 목의 사업을 말한다.\n가. 도시ㆍ군계획시설사업\n나. 「도시개발법」에 따른 도시개발사업\n다. 「도시 및 주거환경정비법」에 따른 정비사업"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«도시ㆍ군계획사업시행자» : LegalTerm .landPlanning :=
  ⟨"도시ㆍ군계획사업시행자", "제2조제12호", "“도시ㆍ군계획사업시행자”란 이 법 또는 다른 법률에 따라 도시ㆍ군계획사업을 하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«공공시설» : LegalTerm .landPlanning :=
  ⟨"공공시설", "제2조제13호", "“공공시설”이란 도로ㆍ공원ㆍ철도ㆍ수도, 그 밖에 대통령령으로 정하는 공공용 시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«국가계획» : LegalTerm .landPlanning :=
  ⟨"국가계획", "제2조제14호", "“국가계획”이란 중앙행정기관이 법률에 따라 수립하거나 국가의 정책적인 목적을 이루기 위하여 수립하는 계획 중 제19조제1항제1호부터 제9호까지에 규정된 사항이나 도시ㆍ군관리계획으로 결정하여야 할 사항이 포함된 계획을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«용도지역» : LegalTerm .landPlanning :=
  ⟨"용도지역", "제2조제15호", "“용도지역”이란 토지의 이용 및 건축물의 용도, 건폐율(「건축법」 제55조의 건폐율을 말한다. 이하 같다), 용적률(「건축법」 제56조의 용적률을 말한다. 이하 같다), 높이 등을 제한함으로써 토지를 경제적ㆍ효율적으로 이용하고 공공복리의 증진을 도모하기 위하여 서로 중복되지 아니하게 도시ㆍ군관리계획으로 결정하는 지역을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«용도지구» : LegalTerm .landPlanning :=
  ⟨"용도지구", "제2조제16호", "“용도지구”란 토지의 이용 및 건축물의 용도ㆍ건폐율ㆍ용적률ㆍ높이 등에 대한 용도지역의 제한을 강화하거나 완화하여 적용함으로써 용도지역의 기능을 증진시키고 경관ㆍ안전 등을 도모하기 위하여 도시ㆍ군관리계획으로 결정하는 지역을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«용도구역» : LegalTerm .landPlanning :=
  ⟨"용도구역", "제2조제17호", "“용도구역”이란 토지의 이용 및 건축물의 용도ㆍ건폐율ㆍ용적률ㆍ높이 등에 대한 용도지역 및 용도지구의 제한을 강화하거나 완화하여 따로 정함으로써 시가지의 무질서한 확산방지, 계획적이고 단계적인 토지이용의 도모, 혁신적이고 복합적인 토지활용의 촉진, 토지이용의 종합적 조정ㆍ관리 등을 위하여 도시ㆍ군관리계획으로 결정하는 지역을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«개발밀도관리구역» : LegalTerm .landPlanning :=
  ⟨"개발밀도관리구역", "제2조제18호", "“개발밀도관리구역”이란 개발로 인하여 기반시설이 부족할 것으로 예상되나 기반시설을 설치하기 곤란한 지역을 대상으로 건폐율이나 용적률을 강화하여 적용하기 위하여 제66조에 따라 지정하는 구역을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«기반시설부담구역» : LegalTerm .landPlanning :=
  ⟨"기반시설부담구역", "제2조제19호", "“기반시설부담구역”이란 개발밀도관리구역 외의 지역으로서 개발로 인하여 도로, 공원, 녹지 등 대통령령으로 정하는 기반시설의 설치가 필요한 지역을 대상으로 기반시설을 설치하거나 그에 필요한 용지를 확보하게 하기 위하여 제67조에 따라 지정ㆍ고시하는 구역을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«기반시설설치비용» : LegalTerm .landPlanning :=
  ⟨"기반시설설치비용", "제2조제20호", "“기반시설설치비용”이란 단독주택 및 숙박시설 등 대통령령으로 정하는 시설의 신ㆍ증축 행위로 인하여 유발되는 기반시설을 설치하거나 그에 필요한 용지를 확보하기 위하여 제69조에 따라 부과ㆍ징수하는 금액을 말한다."⟩

/-- 제44조의2제4항. 설치 선언. -/
def «설치».«공동구협의회» : Institution .landPlanning :=
  ⟨"공동구협의회", "제44조의2제4항", .optional, "공동구관리자는 공동구의 설치ㆍ관리에 관한 주요 사항의 심의 또는 자문을 하게 하기 위하여 공동구협의회를 둘 수 있다. 이 경우 공동구협의회의 구성ㆍ운영 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제106조. 설치 선언. -/
def «설치».«중앙도시계획위원회» : Institution .landPlanning :=
  ⟨"중앙도시계획위원회", "제106조", .required, "다음 각 호의 업무를 수행하기 위하여 국토교통부에 중앙도시계획위원회를 둔다.\n1. 광역도시계획ㆍ도시ㆍ군계획ㆍ토지거래계약허가구역 등 국토교통부장관의 권한에 속하는 사항의 심의\n2. 이 법 또는 다른 법률에서 중앙도시계획위원회의 심의를 거치도록 한 사항의 심의\n3. 도시ㆍ군계획에 관한 조사ㆍ연구"⟩

/-- 제110조제1항. 설치 선언. -/
def «설치».«분과위원회_제110조제1항» : Institution .landPlanning :=
  ⟨"분과위원회", "제110조제1항", .optional, "다음 각 호의 사항을 효율적으로 심의하기 위하여 중앙도시계획위원회에 분과위원회를 둘 수 있다.\n1. 제8조제2항에 따른 토지 이용에 관한 구역등의 지정ㆍ변경 및 제9조에 따른 용도지역 등의 변경계획에 관한 사항\n2. 제59조에 따른 심의에 관한 사항\n3. 삭제\n4. 중앙도시계획위원회에서 위임하는 사항"⟩

/-- 제113조제1항. 설치 선언. -/
def «설치».«시ㆍ도도시계획위원회» : Institution .landPlanning :=
  ⟨"시ㆍ도도시계획위원회", "제113조제1항", .required, "다음 각 호의 심의를 하게 하거나 자문에 응하게 하기 위하여 시ㆍ도에 시ㆍ도도시계획위원회를 둔다.\n1. 시ㆍ도지사가 결정하는 도시ㆍ군관리계획의 심의 등 시ㆍ도지사의 권한에 속하는 사항과 다른 법률에서 시ㆍ도도시계획위원회의 심의를 거치도록 한 사항의 심의\n2. 국토교통부장관의 권한에 속하는 사항 중 중앙도시계획위원회의 심의 대상에 해당하는 사항이 시ㆍ도지사에게 위임된 경우 그 위임된 사항의 심의\n3. 도시ㆍ군관리계획과 관련하여 시ㆍ도지사가 자문하는 사항에 대한 조언\n4. 그 밖에 대통령령으로 정하는 사항에 관한 심의 또는 조언"⟩

/-- 제113조제2항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구도시계획위원회» : Institution .landPlanning :=
  ⟨"시ㆍ군ㆍ구도시계획위원회", "제113조제2항", .required, "도시ㆍ군관리계획과 관련된 다음 각 호의 심의를 하게 하거나 자문에 응하게 하기 위하여 시ㆍ군(광역시의 관할 구역에 있는 군을 포함한다. 이하 이 조에서 같다) 또는 구에 각각 시ㆍ군ㆍ구도시계획위원회를 둔다.\n1. 시장 또는 군수가 결정하는 도시ㆍ군관리계획의 심의와 국토교통부장관이나 시ㆍ도지사의 권한에 속하는 사항 중 시ㆍ도도시계획위원회의 심의대상에 해당하는 사항이 시장ㆍ군수 또는 구청장에게 위임되거나 재위임된 경우 그 위임되거나 재위임된 사항의 심의\n2. 도시ㆍ군관리계획과 관련하여 시장ㆍ군수 또는 구청장이 자문하는 사항에 대한 조언\n3. 제59조에 따른 개발행위의 허가 등에 관한 심의\n4. 그 밖에 대통령령으로 정하는 사항에 관한 심의 또는 조언"⟩

/-- 제113조제3항. 설치 선언. -/
def «설치».«분과위원회_제113조제3항» : Institution .landPlanning :=
  ⟨"분과위원회", "제113조제3항", .optional, "시ㆍ도도시계획위원회나 시ㆍ군ㆍ구도시계획위원회의 심의 사항 중 대통령령으로 정하는 사항을 효율적으로 심의하기 위하여 시ㆍ도도시계획위원회나 시ㆍ군ㆍ구도시계획위원회에 분과위원회를 둘 수 있다."⟩

/-- 제116조. 설치 선언. -/
def «설치».«도시ㆍ군계획상임기획단» : Institution .landPlanning :=
  ⟨"도시ㆍ군계획상임기획단", "제116조", .required, "지방자치단체의 장이 입안한 광역도시계획ㆍ도시ㆍ군기본계획 또는 도시ㆍ군관리계획을 검토하거나 지방자치단체의 장이 의뢰하는 광역도시계획ㆍ도시ㆍ군기본계획 또는 도시ㆍ군관리계획에 관한 기획ㆍ지도 및 조사ㆍ연구를 위하여 해당 지방자치단체의 조례로 정하는 바에 따라 지방도시계획위원회에 제113조제5항에 따른 전문위원 등으로 구성되는 도시ㆍ군계획상임기획단을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조의2제2항. 공동구의 관리ㆍ운영 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제113조의4. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제4항. 다른 법률에 따른 토지 이용에 관한 구역 등의 지정 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제7항. 다른 법률에 따른 토지 이용에 관한 구역 등의 지정 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 광역도시계획의 수립을 위한 기초조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제5항. 광역도시계획의 수립을 위한 기초조사 중 ‘5년마다’. -/
abbrev cycle13p5 (years : Nat) : Prop :=
  years = 5

/-- 제15조제3항. 지방자치단체의 의견 청취 중 ‘30일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제3항. 광역도시계획의 승인 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제3항. 도시ㆍ군기본계획 수립을 위한 기초조사 및 공청회 중 ‘5년 이내’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제2항. 지방의회의 의견 청취 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도의 도시ㆍ군기본계획의 확정 중 ‘30일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 도시ㆍ군기본계획의 정비 중 ‘5년마다’. -/
abbrev cycle23p1 (years : Nat) : Prop :=
  years = 5

/-- 제24조제2항. 도시ㆍ군관리계획의 입안권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 도시ㆍ군관리계획의 입안권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제6항. 도시ㆍ군관리계획의 입안권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 주민과 지방의회의 의견 청취 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 도시ㆍ군관리계획의 결정 중 ‘30일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제1항. 도시ㆍ군관리계획의 정비 중 ‘5년마다’. -/
abbrev cycle34p1 (years : Nat) : Prop :=
  years = 5

/-- 제35조의4. 공간재구조화계획의 내용 등 중 각 호의 결합(모두). -/
abbrev allItems35s4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제35조의5제2항. 공간재구조화계획 수립을 위한 기초조사, 의견청취 등 중 ‘5년 이내’. -/
abbrev bound35s5p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 용도지역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 용도지구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제40조의3제1항. 도시혁신구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의4제1항. 복합용도구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의5제1항. 도시ㆍ군계획시설입체복합구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조의6제1항. 도시혁신구역, 복합용도구역, 입체복합구역에 대한 공공시설등의 설치비용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 다른 법률에 따라 지정된 지역의 용도지역 지정 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조의2제2항. 공동구의 관리ㆍ운영 등 중 ‘5년마다’. -/
abbrev cycle44s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제44조의2제3항. 공동구의 관리ㆍ운영 등 중 ‘1회 이상’. -/
abbrev bound44s2p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제47조제1항. 도시ㆍ군계획시설 부지의 매수 청구 중 ‘10년 이내’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제3항. 도시ㆍ군계획시설 부지의 매수 청구 중 ‘10년 이내’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제6항. 도시ㆍ군계획시설 부지의 매수 청구 중 ‘6개월 이내’. -/
abbrev bound47p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제6항. 도시ㆍ군계획시설 부지의 매수 청구 중 ‘2년 이내’. -/
abbrev bound47p6n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제7항. 도시ㆍ군계획시설 부지의 매수 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의2제1항. 도시ㆍ군계획시설결정의 해제 신청 등 중 ‘10년 이내’. -/
abbrev bound48s2p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제48조의2제2항. 도시ㆍ군계획시설결정의 해제 신청 등 중 ‘3개월 이내’. -/
abbrev bound48s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조의2제4항. 도시ㆍ군계획시설결정의 해제 신청 등 중 ‘2개월 이내’. -/
abbrev bound48s2p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제51조제1항. 지구단위계획구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10

/-- 제51조제2항. 지구단위계획구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제3항. 지구단위계획구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제3항제1호. 지구단위계획구역의 지정 등 중 ‘100분의 50 이상’. -/
abbrev ratio51p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제52조의2제2항제1호. 공공시설등의 설치비용 등 중 ‘10년 이내’. -/
abbrev bound52s2p2i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조의2제5항. 공공시설등의 설치비용 등 중 ‘100분의 10 이상’. -/
abbrev ratio52s2p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제53조제1항. 지구단위계획구역의 지정 및 지구단위계획에 관한 도시ㆍ군관리계획결정의 실효 등 중 ‘3년 이내’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조제2항. 지구단위계획구역의 지정 및 지구단위계획에 관한 도시ㆍ군관리계획결정의 실효 등 중 ‘5년 이내’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 개발행위의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제1항제5호. 개발행위의 허가 중 ‘1개월 이상’. -/
abbrev bound56p1i5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제56조제4항. 개발행위의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제4항. 개발행위의 허가 중 ‘1개월 이내’. -/
abbrev bound56p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제59조제2항. 개발행위에 대한 도시계획위원회의 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제61조제4항. 관련 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound61p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제63조제1항. 개발행위허가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조제1항. 개발행위허가의 제한 중 ‘3년 이내’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제1항. 개발행위허가의 제한 중 ‘2년 이내’. -/
abbrev bound63p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제1항. 기반시설부담구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제6항. 기반시설설치비용의 부과대상 및 산정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제2항. 기반시설설치비용의 납부 및 체납처분 중 ‘2개월 이내’. -/
abbrev bound69p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제75조의2제1항. 성장관리계획구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제75조의2제3항. 성장관리계획구역의 지정 등 중 ‘60일 이내’. -/
abbrev bound75s2p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제75조의2제4항. 성장관리계획구역의 지정 등 중 ‘30일 이내’. -/
abbrev bound75s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조의3제5항. 성장관리계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle75s3p5 (years : Nat) : Prop :=
  years = 5

/-- 제76조제5항. 용도지역 및 용도지구에서의 건축물의 건축 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p5 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제77조제3항. 용도지역의 건폐율 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제77조제4항. 용도지역의 건폐율 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제81조제2항. 시가화조정구역에서의 행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제3항. 시가화조정구역에서의 행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 단계별 집행계획의 수립 중 ‘3개월 이내’. -/
abbrev bound85p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조제1항. 단계별 집행계획의 수립 중 ‘2년 이내’. -/
abbrev bound85p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조제3항. 단계별 집행계획의 수립 중 ‘3년 이내’. -/
abbrev bound85p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제88조제7항. 실시계획의 작성 및 인가 등 중 ‘5년 이내’. -/
abbrev bound88p7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제88조제7항. 실시계획의 작성 및 인가 등 중 ‘7년 이내’. -/
abbrev bound88p7n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제88조제7항. 실시계획의 작성 및 인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio88p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제90조제1항. 서류의 열람 등 중 ‘14일 이상’. -/
abbrev bound90p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제104조제2항. 보조 또는 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조제1항. 조직 중 ‘25명 이상 30명 이하’. -/
abbrev bound107p1 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 30

/-- 제107조제4항. 조직 중 ‘10명 이상’. -/
abbrev bound107p4 (people : Nat) : Prop :=
  people ≥ 10

/-- 제109조제2항. 회의의 소집 및 의결 정족수 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes109p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제113조의3제1항. 위원의 제척ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem113s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제136조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem136 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제137조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제140조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem140 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제140조. 벌칙 중 ‘3년 이하’. -/
abbrev bound140 (years : Nat) : Prop :=
  years ≤ 3

/-- 제140조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount140 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제140조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound140s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제140조의2. 벌칙 중 ‘3배 이하’. -/
abbrev bound140s2n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제141조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem141 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제141조. 벌칙 중 ‘2년 이하’. -/
abbrev bound141 (years : Nat) : Prop :=
  years ≤ 2

/-- 제142조. 벌칙 중 ‘1년 이하’. -/
abbrev bound142 (years : Nat) : Prop :=
  years ≤ 1

/-- 제142조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount142 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제143조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare143 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제144조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem144p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제144조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount144p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제144조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem144p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제144조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount144p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LandPlanning
