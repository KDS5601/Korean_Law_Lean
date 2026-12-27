import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력안전법 -/

namespace KoreanLaw.NuclearSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«원자력» : LegalTerm .nuclearSafety :=
  ⟨"원자력", "제2조제1호", "“원자력”이란 원자핵 변화의 과정에 있어서 원자핵으로부터 방출되는 모든 종류의 에너지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«핵물질» : LegalTerm .nuclearSafety :=
  ⟨"핵물질", "제2조제2호", "“핵물질”이란 핵연료물질 및 핵원료물질을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«핵연료물질» : LegalTerm .nuclearSafety :=
  ⟨"핵연료물질", "제2조제3호", "“핵연료물질”이란 우라늄ㆍ토륨 등 원자력을 발생할 수 있는 물질로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«핵원료물질» : LegalTerm .nuclearSafety :=
  ⟨"핵원료물질", "제2조제4호", "“핵원료물질”이란 우라늄광ㆍ토륨광과 그 밖의 핵연료물질의 원료가 되는 물질로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«방사성물질» : LegalTerm .nuclearSafety :=
  ⟨"방사성물질", "제2조제5호", "“방사성물질”이란 핵연료물질ㆍ사용후핵연료ㆍ방사성동위원소 및 원자핵분열생성물(原子核分裂生成物)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«방사성동위원소» : LegalTerm .nuclearSafety :=
  ⟨"방사성동위원소", "제2조제6호", "“방사성동위원소”란 방사선을 방출하는 동위원소와 그 화합물 중 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«방사선» : LegalTerm .nuclearSafety :=
  ⟨"방사선", "제2조제7호", "“방사선”이란 전자파 또는 입자선 중 직접 또는 간접으로 공기를 전리(電離)하는 능력을 가진 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«원자로» : LegalTerm .nuclearSafety :=
  ⟨"원자로", "제2조제8호", "“원자로”란 핵연료물질을 연료로 사용하는 장치를 말한다. 다만, 대통령령으로 정하는 것은 제외한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«방사선발생장치» : LegalTerm .nuclearSafety :=
  ⟨"방사선발생장치", "제2조제9호", "“방사선발생장치”란 하전입자(荷電粒子)를 가속시켜 방사선을 발생시키는 장치로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«관계시설» : LegalTerm .nuclearSafety :=
  ⟨"관계시설", "제2조제10호", "“관계시설”이란 원자로의 안전에 관계되는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«정련» : LegalTerm .nuclearSafety :=
  ⟨"정련", "제2조제11호", "“정련”(精鍊)이란 핵원료물질에 포함된 우라늄 또는 토륨의 비율을 높이기 위하여 물리적ㆍ화학적 방법으로 핵원료물질을 처리하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«변환» : LegalTerm .nuclearSafety :=
  ⟨"변환", "제2조제12호", "“변환”이란 핵연료물질을 화학적 방법으로 처리하여 가공에 적합한 형태로 만드는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«가공» : LegalTerm .nuclearSafety :=
  ⟨"가공", "제2조제13호", "“가공”이란 핵연료물질을 물리적ㆍ화학적 방법으로 처리하여 원자로의 연료로서 사용할 수 있는 형태로 만드는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«사용후핵연료처리» : LegalTerm .nuclearSafety :=
  ⟨"사용후핵연료처리", "제2조제14호", "“사용후핵연료처리”란 원자로의 연료로서 사용된 핵연료물질 또는 그 밖의 방법으로 원자핵분열을 시킨 핵연료물질을 연구 또는 시험을 목적으로 취급하거나, 물리적ㆍ화학적 방법으로 처리하여 핵연료물질과 그 밖의 물질로 분리하는 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«핵연료주기시설» : LegalTerm .nuclearSafety :=
  ⟨"핵연료주기시설", "제2조제15호", "“핵연료주기시설”이란 정련ㆍ변환ㆍ가공 또는 사용후핵연료처리를 위한 시설을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«방사선관리구역» : LegalTerm .nuclearSafety :=
  ⟨"방사선관리구역", "제2조제16호", "“방사선관리구역”이란 외부의 방사선량율(放射線量率), 공기 중의 방사성물질의 농도 또는 방사성물질에 따라 오염된 물질의 표면의 오염도가 원자력안전위원회규칙으로 정하는 값을 초과할 우려가 있는 곳으로서 방사선의 안전관리를 위하여 사람의 출입을 관리하고 출입자에 대하여 방사선의 장해(障害)를 방지하기 위한 조치가 필요한 구역을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«국제규제물자» : LegalTerm .nuclearSafety :=
  ⟨"국제규제물자", "제2조제17호", "“국제규제물자”란 원자력의 연구ㆍ개발 및 이용에 관한 조약과 그 밖의 국제약속(이하 “국제약속”이라 한다)에 따라 보장조치의 적용대상이 되는 물자로서 총리령으로 정하는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«방사성폐기물» : LegalTerm .nuclearSafety :=
  ⟨"방사성폐기물", "제2조제18호", "“방사성폐기물”이란 방사성물질 또는 그에 따라 오염된 물질(이하 “방사성물질등”이라 한다)로서 폐기의 대상이 되는 물질(제36조의2에 따라 폐기하기로 결정한 사용후핵연료를 포함한다)을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«피폭방사선량» : LegalTerm .nuclearSafety :=
  ⟨"피폭방사선량", "제2조제19호", "“피폭방사선량”(被曝放射線量)이란 사람의 신체의 외부 또는 내부에 피폭하는 방사선량을 말한다. 다만, 진료를 위하여 피폭하는 방사선량과 인위적으로 증가시키지 아니하는 자연방사선량은 제외한다. 이 경우 방사선량의 종류 및 적용기준은 원자력안전위원회가 정하여 고시한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«원자력이용시설» : LegalTerm .nuclearSafety :=
  ⟨"원자력이용시설", "제2조제20호", "“원자력이용시설”이란 원자력의 연구ㆍ개발ㆍ생산ㆍ이용(이하 “원자력이용”이라 한다)과 관련된 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«방사선작업종사자» : LegalTerm .nuclearSafety :=
  ⟨"방사선작업종사자", "제2조제21호", "“방사선작업종사자”란 원자력이용시설의 운전ㆍ이용 또는 보전이나 방사성물질등의 사용ㆍ취급ㆍ저장ㆍ보관ㆍ처리ㆍ배출ㆍ처분ㆍ운반과 그 밖의 관리 또는 오염제거 등 방사선에 피폭하거나 그 염려가 있는 업무에 종사하는 자를 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«안전관련설비» : LegalTerm .nuclearSafety :=
  ⟨"안전관련설비", "제2조제22호", "“안전관련설비”란 원자로 및 관계시설 중에서 원자력안전위원회규칙으로 정하는 안전에 중요한 구조물ㆍ계통 및 기기로서 원자력안전위원회규칙으로 정하는 바에 따라 안전등급이 부여된 설비를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«방사선투과검사» : LegalTerm .nuclearSafety :=
  ⟨"방사선투과검사", "제2조제23호", "“방사선투과검사”란 「비파괴검사기술의 진흥 및 관리에 관한 법률」 제2조에 따른 비파괴검사 중 방사선을 이용한 비파괴검사를 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«해체» : LegalTerm .nuclearSafety :=
  ⟨"해체", "제2조제24호", "“해체”란 다음 각 목의 허가를 받은 자가 허가받은 시설의 운영을 영구적으로 정지(이하 “영구정지”라 한다)한 후 해당 시설과 부지를 철거하거나 방사성오염을 제거함으로써 이 법의 적용대상에서 배제하기 위한 모든 활동을 말한다.\n가. 제20조제1항에 따른 발전용원자로 및 관계시설의 운영허가\n나. 제30조의2제1항에 따른 연구용 또는 교육용 원자로 및 관계시설의 운영허가\n다. 제39조의4제1항에 따른 핵연료주기시설의 운영허가\n라. 제63조제1항에 따른 방사성폐기물관리시설등(처분시설 및 그 부속시설은 제외한다)의 건설ㆍ운영 허가"⟩

/-- 제2조제24호의2. 정의 선언. -/
def «정의».«폐쇄» : LegalTerm .nuclearSafety :=
  ⟨"폐쇄", "제2조제24호의2", "“폐쇄”란 제63조에 따라 방사성폐기물 처분시설 및 그 부속시설의 건설ㆍ운영 허가를 받은 자가 방사성폐기물을 처분하는 활동을 완결하고 장기 안전성을 확보하기 위하여 실시하는 관리적ㆍ기술적 조치(방사성폐기물 처분시설 지하 공간의 뒷채움, 덮개 설치 등을 포함한다)를 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«사고관리» : LegalTerm .nuclearSafety :=
  ⟨"사고관리", "제2조제25호", "“사고관리”란 원자로시설에 사고가 발생하였을 때 사고가 확대되는 것을 방지하고 사고의 영향을 완화하며 안전한 상태로 회복하기 위하여 취하는 제반조치를 말하며, 원자력안전위원회에서 정하는 설계기준을 초과하여 노심의 현저한 손상을 초래하는 사고(이하 “중대사고”라 한다)에 대한 관리를 포함한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«원자력안전전문기관» : Institution .nuclearSafety :=
  ⟨"원자력안전전문기관", "제5조제1항", .optional, "위원회의 감독하에 원자력안전관리에 관한 사항을 전문적으로 수행하기 위하여 원자력안전전문기관을 둘 수 있다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«한국원자력통제기술원» : Institution .nuclearSafety :=
  ⟨"한국원자력통제기술원", "제6조제1항", .required, "원자력 관련 시설 및 핵물질 등에 관한 안전조치와 수출입통제 등(이하 “원자력통제”라 한다)의 업무를 효율적으로 추진하기 위하여 한국원자력통제기술원(이하 “통제기술원”이라 한다)을 설립한다."⟩

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«한국원자력안전재단» : Institution .nuclearSafety :=
  ⟨"한국원자력안전재단", "제7조의2제1항", .required, "원자력 및 방사선 안전기반 조성 활동을 효율적으로 지원하기 위하여 한국원자력안전재단(이하 “안전재단”이라 한다)을 설립한다."⟩

/-- 제105조제2항. 설치 선언. -/
def «설치».«지방방사능측정소» : Institution .nuclearSafety :=
  ⟨"지방방사능측정소", "제105조제2항", .optional, "위원회는 제1항에 따른 업무를 체계적으로 수행하기 위하여 중앙방사능측정소 및 지방방사능측정소를 설치ㆍ운영할 수 있다."⟩

/-- 제105조제2항. 설치 선언. -/
def «설치».«중앙방사능측정소» : Institution .nuclearSafety :=
  ⟨"중앙방사능측정소", "제105조제2항", .optional, "위원회는 제1항에 따른 업무를 체계적으로 수행하기 위하여 중앙방사능측정소 및 지방방사능측정소를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제46조의2제4항. 제3항 해임 후 1년 미만인 사람의 핵연료물질안전관리자 선임 금지. -/
abbrev appointment (dismissed appointed : Prop) (monthsFromDismissal : Nat) : Prop :=
  dismissed ∧ monthsFromDismissal < 12 → ¬appointed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 원자력안전종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 원자력안전종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조제1항. 종합계획의 시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제5항. 한국원자력통제기술원의 설립 중 ‘11명 이내’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≤ 11

/-- 제7조의2제7항. 한국원자력안전재단의 설립 중 ‘11명 이내’. -/
abbrev bound7s2p7 (people : Nat) : Prop :=
  people ≤ 11

/-- 제9조제1항. 원자력안전연구개발사업의 추진 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조. 표준설계인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제4호. 표준설계인가의 취소 중 ‘3개월 이내’. -/
abbrev bound13i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2. 안전관련설비 계약 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2. 안전관련설비 계약 신고 중 ‘30일 이내’. -/
abbrev bound15s2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의3. 부적합사항 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의4제3항. 성능검증관리기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 건설허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제1항. 건설허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제2호. 건설허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound17p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제1항제5호. 건설허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound17p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제2항. 건설허가의 취소 등 중 ‘50억원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제19조제2항. 승계 및 신고 중 ‘3개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제3항. 승계 및 신고 중 ‘30일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 허가기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 운영허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제24조제1항. 운영허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항제2호. 운영허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound24p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제1항제4호. 운영허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound24p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조제3항. 운영에 관한 안전조치 등 중 ‘1명 이상’. -/
abbrev bound26p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제26조제4항. 운영에 관한 안전조치 등 중 ‘1명 이상’. -/
abbrev bound26p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제26조제5항. 운영에 관한 안전조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제6항. 운영에 관한 안전조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 외국원자력선의 입항ㆍ출항 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 건설허가ㆍ운영허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제32조제1항. 건설허가ㆍ운영허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항제2호. 건설허가ㆍ운영허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound32p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제1항제4호. 건설허가ㆍ운영허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound32p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제1항. 사업의 중단ㆍ폐지 등의 신고 중 ‘30일 이내’. -/
abbrev bound33p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 핵연료주기시설 건설허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제38조제1항. 핵연료주기시설 건설허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제1항제2호. 핵연료주기시설 건설허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound38p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제38조제1항제4호. 핵연료주기시설 건설허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound38p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제39조의2. 건설 중단ㆍ폐지 등의 신고 중 ‘30일 이내’. -/
abbrev bound39s2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조의5제2항. 허가기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의6제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조의7제1항. 핵연료주기시설 운영허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제39조의7제1항. 핵연료주기시설 운영허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound39s7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조의7제1항제2호. 핵연료주기시설 운영허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound39s7p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조의7제1항제4호. 핵연료주기시설 운영허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound39s7p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조제3항. 운영에 관한 안전조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 운영 개시 등의 신고 중 ‘30일 이내’. -/
abbrev bound43p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제45조제1항. 핵연료물질의 사용 등 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조의2제3항. 핵연료물질안전관리자 중 ‘30일 이내’. -/
abbrev bound46s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조의2제6항. 핵연료물질안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 사용 또는 소지 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제48조제1항. 사용 또는 소지 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제1항제1호의2. 사용 또는 소지 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound48p1i1s2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조제1항제3호. 사용 또는 소지 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound48p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조제2항. 사용 또는 소지 허가의 취소 등 중 ‘5억원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제52조제1항. 핵원료물질의 사용신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제6항. 핵원료물질의 사용신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제6항. 핵원료물질의 사용신고 등 중 ‘1년 이내’. -/
abbrev bound52p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제6항제3호. 핵원료물질의 사용신고 등 중 ‘3개월 이내’. -/
abbrev bound52p6i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제53조의3제3항. 방사선안전관리자 중 ‘30일 이내’. -/
abbrev bound53s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제53조의3제6항. 방사선안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s3p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제1항. 업무대행자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제56조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 생산ㆍ판매ㆍ사용 또는 이동사용 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제57조제1항. 생산ㆍ판매ㆍ사용 또는 이동사용 허가 등의 취소 등 중 ‘1년 이내’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조제1항제2호. 생산ㆍ판매ㆍ사용 또는 이동사용 허가 등의 취소 등 중 ‘1년 이상’. -/
abbrev bound57p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제57조제1항제4호. 생산ㆍ판매ㆍ사용 또는 이동사용 허가 등의 취소 등 중 ‘3개월 이내’. -/
abbrev bound57p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조제2항. 생산ㆍ판매ㆍ사용 또는 이동사용 허가 등의 취소 등 중 ‘5억원 이하’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제59조의2제3항. 발주자의 안전조치 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 방사선발생장치 등의 설계승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조제3항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항제5호. 허가기준 중 ‘300년 이하’. -/
abbrev bound64p1i5 (years : Nat) : Prop :=
  years ≤ 300

/-- 제64조제2항. 허가기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제2항. 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 방사성폐기물관리시설등의 건설ㆍ운영 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제66조제1항. 방사성폐기물관리시설등의 건설ㆍ운영 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제1항제2호. 방사성폐기물관리시설등의 건설ㆍ운영 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound66p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제66조제1항제4호. 방사성폐기물관리시설등의 건설ㆍ운영 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound66p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제68조제3항. 운영에 관한 안전조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제1항. 판독업무자 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제81조제1항. 판독업무자 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound81p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제81조제1항제2호. 판독업무자 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound81p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제81조제1항제5호. 판독업무자 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound81p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제86조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조제1항. 면허의 취소 등 중 ‘3년 이내’. -/
abbrev bound86p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제88조의2제3항. 원자로조종면허의 유효기간 및 갱신 중 각 호의 결합(모두). -/
abbrev allItems88s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제88조의2제3항제1호. 원자로조종면허의 유효기간 및 갱신 중 ‘3년 이상’. -/
abbrev bound88s2p3i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제88조의2제3항제2호. 원자로조종면허의 유효기간 및 갱신 중 ‘2회 이상’. -/
abbrev bound88s2p3i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제88조의2제5항. 원자로조종면허의 유효기간 및 갱신 중 ‘3년 이내’. -/
abbrev bound88s2p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제92조제1항. 장해방어조치 및 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조. 방사성물질등 또는 방사선발생장치의 소지 및 양도ㆍ양수 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제95조제1항. 허가의 취소 또는 사업폐지 등에 따른 조치 중 ‘30일 이내’. -/
abbrev bound95p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제96조. 원자력이용시설의 취급제한 중 ‘18세 미만’. -/
abbrev bound96 (age : Nat) : Prop :=
  age < 18

/-- 제101조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제102조. 종업원에 대한 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem102 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제103조제1항. 주민의 의견수렴 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조제1항. 환경보전 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제104조제1항. 환경보전 중 ‘30일 이내’. -/
abbrev bound104p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제104조제2항. 환경보전 중 ‘1회 이상’. -/
abbrev bound104p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제105조의2제2항. 방사선 건강영향조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation105s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제111조의3제1항. 강제징수 중 ‘7일 이내’. -/
abbrev bound111s3p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제111조의3제3항. 강제징수 중 ‘10일 이상 60일 이내’. -/
abbrev bound111s3p3 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 60

/-- 제111조의4제2항. 원자력기금 내 원자력안전규제계정의 재원 및 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem111s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제113조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound113p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제113조제4항. 벌칙 중 ‘3년 이상’. -/
abbrev bound113p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제114조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound114p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제114조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound114p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제115조. 벌칙 중 ‘10년 이하’. -/
abbrev bound115 (years : Nat) : Prop :=
  years ≤ 10

/-- 제116조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem116 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제116조. 벌칙 중 ‘3년 이하’. -/
abbrev bound116 (years : Nat) : Prop :=
  years ≤ 3

/-- 제116조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount116 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제117조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem117 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제117조. 벌칙 중 ‘1년 이하’. -/
abbrev bound117 (years : Nat) : Prop :=
  years ≤ 1

/-- 제117조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount117 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제118조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem118 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제118조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount118 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제119조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount119p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제119조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount119p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제119조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제119조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제119조제4항. 과태료 중 ‘900만원 이하’(원 단위). -/
abbrev amount119p4 (won : Nat) : Prop :=
  won ≤ 9000000

/-- 제119조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제119조제5항. 과태료 중 ‘600만원 이하’(원 단위). -/
abbrev amount119p5 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제120조제1항. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount120p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제120조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare120p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제120조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare120p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제121조. 벌칙적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem121 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.NuclearSafety
