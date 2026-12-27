import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화유산의 보존 및 활용에 관한 법률 -/

namespace KoreanLaw.CulturalHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«문화유산» : LegalTerm .culturalHeritage :=
  ⟨"문화유산", "제2조제1항", "이 법에서 “문화유산”이란 「국가유산기본법」 제3조제2호에 해당하는 다음 각 호의 것을 말한다.\n1. 유형문화유산: 건조물, 전적(典籍: 글과 그림을 기록하여 묶은 책), 서적(書跡), 고문서, 회화, 조각, 공예품 등 유형의 문화적 소산으로서 역사적ㆍ예술적 또는 학술적 가치가 큰 것과 이에 준하는 고고자료(考古資料)\n2. 삭제\n3. 기념물: 절터, 옛무덤, 조개무덤, 성터, 궁터, 가마터, 유물포함층 등의 사적지(史蹟地)와 특별히 기념이 될 만한 시설물로서 역사적ㆍ학술적 가치가 큰 것\n가. 삭제\n나. 삭제\n다. 삭제\n4. 민속문화유산: 의식주, 생업, 신앙, 연중행사 등에 관한 풍속이나 관습에 사용되는 의복, 기구, 가옥 등으로서 국민생활의 변화를 이해하는 데 반드시 필요한 것"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«문화유산교육» : LegalTerm .culturalHeritage :=
  ⟨"문화유산교육", "제2조제2항", "이 법에서 “문화유산교육”이란 문화유산의 역사적ㆍ예술적ㆍ학술적ㆍ경관적 가치 습득을 통하여 문화유산 애호의식을 함양하고 민족 정체성을 확립하는 등에 기여하는 교육을 말하며, 문화유산교육의 구체적 범위와 유형은 대통령령으로 정한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«지정문화유산» : LegalTerm .culturalHeritage :=
  ⟨"지정문화유산", "제2조제3항", "이 법에서 “지정문화유산”이란 다음 각 호의 것을 말한다.\n1. 국가지정문화유산: 국가유산청장이 제23조부터 제26조까지의 규정에 따라 지정한 문화유산\n2. 시ㆍ도지정문화유산: 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)가 제70조제1항에 따라 지정한 문화유산\n3. 문화유산자료: 제1호나 제2호에 따라 지정되지 아니한 문화유산 중 시ㆍ도지사가 제70조제2항에 따라 지정한 문화유산"⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«보호구역» : LegalTerm .culturalHeritage :=
  ⟨"보호구역", "제2조제5항", "이 법에서 “보호구역”이란 지상에 고정되어 있는 유형물이나 일정한 지역이 문화유산으로 지정된 경우에 해당 지정문화유산의 점유 면적을 제외한 지역으로서 그 지정문화유산을 보존ㆍ관리하거나 정비하기 위하여 지정된 구역을 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«보호물» : LegalTerm .culturalHeritage :=
  ⟨"보호물", "제2조제6항", "이 법에서 “보호물”이란 문화유산을 보호하기 위하여 지정한 건물이나 시설물을 말한다."⟩

/-- 제2조제7항. 정의 선언. -/
def «정의».«역사문화환경» : LegalTerm .culturalHeritage :=
  ⟨"역사문화환경", "제2조제7항", "이 법에서 “역사문화환경”이란 문화유산 주변의 자연경관이나 역사적ㆍ문화적인 가치가 뛰어난 공간으로서 문화유산과 함께 보호할 필요성이 있는 주변 환경을 말한다."⟩

/-- 제2조제8항. 정의 선언. -/
def «정의».«건설공사» : LegalTerm .culturalHeritage :=
  ⟨"건설공사", "제2조제8항", "이 법에서 “건설공사”란 토목공사, 건축공사, 조경공사 또는 토지나 해저의 원형변경이 수반되는 공사로서 대통령령으로 정하는 공사를 말한다."⟩

/-- 제2조제9항. 정의 선언. -/
def «정의».«국외소재문화유산» : LegalTerm .culturalHeritage :=
  ⟨"국외소재문화유산", "제2조제9항", "이 법에서 “국외소재문화유산”이란 외국에 소재하는 「국가유산기본법」 제3조제2호에 따른 문화유산(제39조제1항 단서 또는 제60조제1항 단서에 따라 반출된 문화유산은 제외한다)으로서 대한민국과 역사적ㆍ문화적으로 직접적 관련이 있는 것을 말한다."⟩

/-- 제2조제10항. 정의 선언. -/
def «정의».«문화유산지능정보화» : LegalTerm .culturalHeritage :=
  ⟨"문화유산지능정보화", "제2조제10항", "이 법에서 “문화유산지능정보화”란 문화유산데이터의 생산ㆍ수집ㆍ분석ㆍ유통ㆍ활용 등에 문화유산지능정보기술을 적용ㆍ융합하여 문화유산의 보존ㆍ관리 및 활용을 효율화ㆍ고도화하는 것을 말한다."⟩

/-- 제2조제11항. 정의 선언. -/
def «정의».«문화유산데이터» : LegalTerm .culturalHeritage :=
  ⟨"문화유산데이터", "제2조제11항", "이 법에서 “문화유산데이터”란 문화유산지능정보화를 위하여 정보처리능력을 갖춘 장치를 통하여 생성 또는 처리되어 기계에 의한 판독이 가능한 형태로 존재하는 정형 또는 비정형의 정보를 말한다."⟩

/-- 제2조제12항. 정의 선언. -/
def «정의».«문화유산지능정보기술» : LegalTerm .culturalHeritage :=
  ⟨"문화유산지능정보기술", "제2조제12항", "이 법에서 “문화유산지능정보기술”이란 「지능정보화 기본법」 제2조제4호에 따른 지능정보기술 중 문화유산의 보존ㆍ관리 및 활용을 위한 기술 또는 그 결합 및 활용 기술을 말한다."⟩

/-- 제2조제13항. 정의 선언. -/
def «정의».«문화유산디지털콘텐츠» : LegalTerm .culturalHeritage :=
  ⟨"문화유산디지털콘텐츠", "제2조제13항", "이 법에서 “문화유산디지털콘텐츠”란 문화유산 보존ㆍ관리 및 활용의 효용을 높이기 위하여 문화유산 기록 및 지식ㆍ정보ㆍ기술 등을 이용한 창작물로서 「문화산업진흥 기본법」 제2조제5호에 따른 디지털콘텐츠 및 같은 조 제7호에 따른 멀티미디어콘텐츠를 말한다."⟩

/-- 제22조의8제3항. 설치 선언. -/
def «설치».«문화유산수증심의위원회» : Institution .culturalHeritage :=
  ⟨"문화유산수증심의위원회", "제22조의8제3항", .required, "지정문화유산 및 등록문화유산의 소유자가 기증하는 문화유산의 수증 여부를 결정하기 위하여 국가유산청에 문화유산수증심의위원회를 두며, 문화유산수증심의위원회의 구성 및 운영 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제69조의3제1항. 설치 선언. -/
def «설치».«국외소재문화유산재단» : Institution .culturalHeritage :=
  ⟨"국외소재문화유산재단", "제69조의3제1항", .required, "국외소재문화유산의 현황 및 반출 경위 등에 대한 조사ㆍ연구, 국외소재문화유산 환수ㆍ활용과 관련한 각종 전략ㆍ정책 연구 등 국외소재문화유산과 관련한 각종 사업을 종합적ㆍ체계적으로 수행하기 위하여 국가유산청 산하에 국외소재문화유산재단(이하 “국외문화유산재단”이라 한다)을 설립한다."⟩

/-- 제80조의4제1항. 설치 선언. -/
def «설치».«중앙문화유산돌봄센터» : Institution .culturalHeritage :=
  ⟨"중앙문화유산돌봄센터", "제80조의4제1항", .required, "국가유산청장은 문화유산돌봄사업에 관한 다음 각 호의 업무를 종합적이고 효율적으로 수행하기 위하여 중앙문화유산돌봄센터를 설치ㆍ운영한다.\n1. 문화유산돌봄사업의 관리 및 지원\n2. 문화유산돌봄사업을 위한 연구 및 조사\n3. 문화유산돌봄사업을 위한 정보관리시스템 구축 및 운영\n4. 지역문화유산돌봄센터 평가의 지원\n5. 지역문화유산돌봄센터 종사자에 대한 전문교육의 관리ㆍ지원\n6. 지역문화유산돌봄센터 상호 간의 연계ㆍ협력 지원\n7. 그 밖에 중앙문화유산돌봄센터의 설치목적 달성에 필요한 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 문화유산기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 문화유산기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 문화유산 보존 시행계획 수립 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제2항. 문화유산 보존 시행계획 수립 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 문화유산 정보화의 촉진 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조의3제3항. 화재등 방지 시설 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의5. 관계 기관 협조 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의5. 관계 기관 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14s5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의4제3항. 문화유산교육지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의7. 문화유산교육 프로그램 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제6항. 지정의 해제 중 ‘30일 이내’. -/
abbrev bound31p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조제3항. 임시지정 중 ‘6개월 이내’. -/
abbrev bound32p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 허가사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제4항. 허가사항 중 ‘7일 이내’. -/
abbrev bound35p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제37조제1항. 허가사항의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 수출 등의 금지 중 ‘2년 이내’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 신고 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제46조제1항. 손실의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제6항. 국가지정문화유산의 공개 등 중 ‘30일 이내’. -/
abbrev bound48p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조제1항제1호. 일반동산문화유산 수출 등의 금지 중 ‘10년 이내’. -/
abbrev bound60p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제61조의2제3항. 건조물 등에 포장되어 있는 일반동산문화유산의 발견신고 등 중 ‘90일 이내’. -/
abbrev bound61s2p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제66조의2제2항. 국유재산에 대한 특례 중 ‘10년 이내’. -/
abbrev bound66s2p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제73조제1항. 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제75조제4항. 매매 등 영업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제76조제1항. 자격 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조제1항제1호. 자격 요건 중 ‘2년 이상’. -/
abbrev bound76p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제76조제1항제4호. 자격 요건 중 ‘3년 이상’. -/
abbrev bound76p1i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제76조제1항제5호. 자격 요건 중 ‘1명 이상’. -/
abbrev bound76p1i5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제77조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제78조의2제1항. 국가기관 등의 문화유산 구입 사실 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의2제2항. 국가기관 등의 문화유산 구입 사실 통지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation78s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제79조. 폐업신고의 의무 중 ‘3개월 이내’. -/
abbrev bound79 (months : Nat) : Prop :=
  months ≤ 3

/-- 제80조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제80조제1항. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound80p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제80조제1항제4호. 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound80p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제80조의3제1항. 문화유산돌봄사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조의3제3항. 문화유산돌봄사업 중 ‘매년’의 주기. -/
abbrev annual80s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제80조의5제2항. 지역문화유산돌봄센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제85조제1항. 문화유산 방재의 날 중 ‘매년’의 주기. -/
abbrev annual85p1 (years : Nat) : Prop :=
  years = 1

/-- 제87조제1항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제5항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제88조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제89조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1s2 item1s3 item3 item4 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item3 ∨ item4

/-- 제90조제1항. 무허가수출 등의 죄 중 ‘5년 이상’. -/
abbrev bound90p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제90조제2항. 무허가수출 등의 죄 중 ‘3년 이상’. -/
abbrev bound90p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제90조제3항. 무허가수출 등의 죄 중 ‘3년 이상’. -/
abbrev bound90p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제91조. 허위 지정 등 유도죄 중 ‘5년 이상’. -/
abbrev bound91 (years : Nat) : Prop :=
  years ≥ 5

/-- 제92조제1항. 손상 또는 은닉 등의 죄 중 ‘3년 이상’. -/
abbrev bound92p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제92조제2항. 손상 또는 은닉 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제92조제2항. 손상 또는 은닉 등의 죄 중 ‘2년 이상’. -/
abbrev bound92p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제92조제3항. 손상 또는 은닉 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p3 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제92조제3항. 손상 또는 은닉 등의 죄 중 ‘2년 이상’. -/
abbrev bound92p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제92조제3항. 손상 또는 은닉 등의 죄 중 ‘2천만원 이상’(원 단위). -/
abbrev amount92p3 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제93조제2항. 가중죄 중 ‘5년 이상’. -/
abbrev bound93p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제93조제2항. 가중죄 중 ‘5년 이상’. -/
abbrev bound93p2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제95조. 사적에의 일수죄 중 ‘2년 이상 10년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제96조. 그 밖의 일수죄 중 ‘10년 이하’. -/
abbrev bound96 (years : Nat) : Prop :=
  years ≤ 10

/-- 제96조. 그 밖의 일수죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제97조제2항. 미수범 등 중 ‘2년 이하’. -/
abbrev bound97p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제97조제3항. 미수범 등 중 ‘2년 이하’. -/
abbrev bound97p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제97조제3항. 미수범 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount97p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제98조제1항. 과실범 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제98조제2항. 과실범 중 ‘3년 이하’. -/
abbrev bound98p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제98조제2항. 과실범 중 ‘3천만원 이하’(원 단위). -/
abbrev amount98p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제99조제1항. 무허가 행위 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제99조제1항. 무허가 행위 등의 죄 중 ‘5년 이하’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조제1항. 무허가 행위 등의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제99조제2항. 무허가 행위 등의 죄 중 ‘2년 이하’. -/
abbrev bound99p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제99조제2항. 무허가 행위 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount99p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제100조. 행정명령 위반 등의 죄 중 ‘3년 이하’. -/
abbrev bound100 (years : Nat) : Prop :=
  years ≤ 3

/-- 제100조. 행정명령 위반 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount100 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제101조. 관리행위 방해 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제101조. 관리행위 방해 등의 죄 중 ‘2년 이하’. -/
abbrev bound101 (years : Nat) : Prop :=
  years ≤ 2

/-- 제101조. 관리행위 방해 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount101 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제101조의2. 명의 대여 등의 죄 중 ‘1년 이하’. -/
abbrev bound101s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제101조의2. 명의 대여 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount101s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제102조. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount102 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제102조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare102 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제103조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount103p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제103조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount103p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제103조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p4 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제103조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount103p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제103조제5항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount103p5 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.CulturalHeritage
