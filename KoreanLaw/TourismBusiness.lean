import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 관광진흥법 -/

namespace KoreanLaw.TourismBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«관광사업» : LegalTerm .tourismBusiness :=
  ⟨"관광사업", "제2조제1호", "“관광사업”이란 관광객을 위하여 운송ㆍ숙박ㆍ음식ㆍ운동ㆍ오락ㆍ휴양 또는 용역을 제공하거나 그 밖에 관광에 딸린 시설을 갖추어 이를 이용하게 하는 업(業)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관광사업자» : LegalTerm .tourismBusiness :=
  ⟨"관광사업자", "제2조제2호", "“관광사업자”란 관광사업을 경영하기 위하여 등록ㆍ허가 또는 지정(이하 “등록등”이라 한다)을 받거나 신고를 한 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기획여행» : LegalTerm .tourismBusiness :=
  ⟨"기획여행", "제2조제3호", "“기획여행”이란 여행업을 경영하는 자가 국외여행을 하려는 여행자를 위하여 여행의 목적지ㆍ일정, 여행자가 제공받을 운송 또는 숙박 등의 서비스 내용과 그 요금 등에 관한 사항을 미리 정하고 이에 참가하는 여행자를 모집하여 실시하는 여행을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«회원» : LegalTerm .tourismBusiness :=
  ⟨"회원", "제2조제4호", "“회원”이란 관광사업의 시설을 일반 이용자보다 우선적으로 이용하거나 유리한 조건으로 이용하기로 해당 관광사업자(제15조제1항 및 제2항에 따른 사업계획의 승인을 받은 자를 포함한다)와 약정한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소유자등» : LegalTerm .tourismBusiness :=
  ⟨"소유자등", "제2조제5호", "“소유자등”이란 단독 소유나 공유(共有)의 형식으로 관광사업의 일부 시설을 관광사업자(제15조제1항 및 제2항에 따른 사업계획의 승인을 받은 자를 포함한다)로부터 분양받은 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관광지» : LegalTerm .tourismBusiness :=
  ⟨"관광지", "제2조제6호", "“관광지”란 자연적 또는 문화적 관광자원을 갖추고 관광객을 위한 기본적인 편의시설을 설치하는 지역으로서 이 법에 따라 지정된 곳을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관광단지» : LegalTerm .tourismBusiness :=
  ⟨"관광단지", "제2조제7호", "“관광단지”란 관광객의 다양한 관광 및 휴양을 위하여 각종 관광시설을 종합적으로 개발하는 관광 거점 지역으로서 이 법에 따라 지정된 곳을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«민간개발자» : LegalTerm .tourismBusiness :=
  ⟨"민간개발자", "제2조제8호", "“민간개발자”란 관광단지를 개발하려는 개인이나 「상법」 또는 「민법」에 따라 설립된 법인을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«조성계획» : LegalTerm .tourismBusiness :=
  ⟨"조성계획", "제2조제9호", "“조성계획”이란 관광지나 관광단지의 보호 및 이용을 증진하기 위하여 필요한 관광시설의 조성과 관리에 관한 계획을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«지원시설» : LegalTerm .tourismBusiness :=
  ⟨"지원시설", "제2조제10호", "“지원시설”이란 관광지나 관광단지의 관리ㆍ운영 및 기능 활성화에 필요한 관광지 및 관광단지 안팎의 시설을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«관광특구» : LegalTerm .tourismBusiness :=
  ⟨"관광특구", "제2조제11호", "“관광특구”란 외국인 관광객의 유치 촉진 등을 위하여 관광 활동과 관련된 관계 법령의 적용이 배제되거나 완화되고, 관광 활동과 관련된 서비스ㆍ안내 체계 및 홍보 등 관광 여건을 집중적으로 조성할 필요가 있는 지역으로 이 법에 따라 지정된 곳을 말한다."⟩

/-- 제2조제11호의2. 정의 선언. -/
def «정의».«여행이용권» : LegalTerm .tourismBusiness :=
  ⟨"여행이용권", "제2조제11호의2", "“여행이용권”이란 관광취약계층이 관광 활동을 영위할 수 있도록 금액이나 수량이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)된 증표를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«문화관광해설사» : LegalTerm .tourismBusiness :=
  ⟨"문화관광해설사", "제2조제12호", "“문화관광해설사”란 관광객의 이해와 감상, 체험 기회를 제고하기 위하여 역사ㆍ문화ㆍ예술ㆍ자연 등 관광자원 전반에 대한 전문적인 해설을 제공하는 사람을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«무장애 관광» : LegalTerm .tourismBusiness :=
  ⟨"무장애 관광", "제2조제13호", "“무장애 관광”이란 관광 활동에 어려움이 있는 사람들이 물리적ㆍ사회적 장벽 없이 접근 가능한 관광을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«등록심의위원회» : Institution .tourismBusiness :=
  ⟨"등록심의위원회", "제17조제1항", .required, "제4조제1항에 따른 관광숙박업 및 대통령령으로 정하는 관광객 이용시설업이나 국제회의업의 등록(등록 사항의 변경을 포함한다. 이하 이 조에서 같다)에 관한 사항을 심의하기 위하여 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장(권한이 위임된 경우에는 그 위임을 받은 기관을 말한다. 이하 이 조 및 제18조에서 같다) 소속으로 관광숙박업 및 관광객 이용시설업 등록심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«한국관광협회중앙회» : Institution .tourismBusiness :=
  ⟨"한국관광협회중앙회", "제41조제1항", .optional, "제45조에 따른 지역별 관광협회 및 업종별 관광협회는 관광사업의 건전한 발전을 위하여 관광업계를 대표하는 한국관광협회중앙회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«관광협회» : Institution .tourismBusiness :=
  ⟨"관광협회", "제45조제1항", .optional, "관광사업자는 지역별 또는 업종별로 그 분야의 관광사업의 건전한 발전을 위하여 대통령령으로 정하는 바에 따라 지역별 또는 업종별 관광협회를 설립할 수 있다."⟩

/-- 제48조의9제1항. 설치 선언. -/
def «설치».«지역관광협의회» : Institution .tourismBusiness :=
  ⟨"지역관광협의회", "제48조의9제1항", .optional, "관광사업자, 관광 관련 사업자, 관광 관련 단체, 주민 등은 공동으로 지역의 관광진흥을 위하여 광역 및 기초 지방자치단체 단위의 지역관광협의회(이하 “협의회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의2제2항. 여행업자의 제1항 해당 시 등록취소 기한과 법인 임원 교체 예외. -/
abbrev cancellation (cause corporateOfficer replacedInTime cancelledInTime : Prop) : Prop :=
  cause ∧ ¬(corporateOfficer ∧ replacedInTime) → cancelledInTime

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound7p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 관광사업의 양수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 관광사업의 양수 등 중 ‘1개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제8조제8항. 관광사업의 양수 등 중 ‘1개월 이상’. -/
abbrev bound8p8 (months : Nat) : Prop :=
  months ≥ 1

/-- 제8조제8항. 관광사업의 양수 등 중 ‘1개월 미만’. -/
abbrev bound8p8n2 (months : Nat) : Prop :=
  months < 1

/-- 제11조의2제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound11s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조의2제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound11s2p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조의3제3항. 전담여행사 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의3제4항. 전담여행사 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조의3제4항. 전담여행사 지정 등 중 ‘6개월 이내’. -/
abbrev bound12s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 관광숙박업 등의 등록심의위원회 중 ‘10명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제17조제5항. 관광숙박업 등의 등록심의위원회 중 ‘3분의 2 이상’. -/
abbrev ratio17p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제5항. 관광숙박업 등의 등록심의위원회 중 ‘3분의 2 이상’. -/
abbrev ratio17p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제20조제2항. 분양 및 회원 모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 허가 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조제1항. 카지노사업자 등의 준수 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제28조제1항제9호. 카지노사업자 등의 준수 사항 중 ‘60일 이상’. -/
abbrev bound28p1i9 (days : Nat) : Prop :=
  days ≥ 60

/-- 제28조제2항. 카지노사업자 등의 준수 사항 중 각 호의 결합(모두). -/
abbrev allItems28p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제30조제2항. 기금 납부 중 ‘10일 이상’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제30조의2제1항. 납부금 부과 처분 등에 대한 이의신청 특례 중 ‘15일 이내’. -/
abbrev bound30s2p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제33조의3제1항. 사고기록대장의 작성 등 중 ‘매년’의 주기. -/
abbrev annual33s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조의2제3항. 테마파크시설안전정보시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제2항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제4항. 등록취소 등 중 ‘5년 이내’. -/
abbrev bound35p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제3항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 과징금의 부과 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제9항. 관광종사원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조. 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제40조. 자격취소 등 중 ‘6개월 이내’. -/
abbrev bound40 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조의9제3항. 디지털 관광 주민증의 발급 및 활용 중 ‘매년’의 주기. -/
abbrev annual47s9p3 (years : Nat) : Prop :=
  years = 1

/-- 제48조의3제2항. 지속가능한 관광활성화 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의3제7항. 지속가능한 관광활성화 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48s3p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조의8제2항. 문화관광해설사의 선발 및 활용 중 ‘3개월 이상’. -/
abbrev bound48s8p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제48조의10제5항. 한국관광 품질인증 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s10p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조의11. 한국관광 품질인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 권역계획 중 ‘30일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제3항. 관광지의 지정 등 중 ‘30일 이내’. -/
abbrev bound52p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제3항. 조성계획의 수립 등 중 ‘30일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제5항. 조성계획의 수립 등 중 ‘3분의 2 이상’. -/
abbrev ratio54p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조제7항. 조성계획의 수립 등 중 ‘3분의 2 이상’. -/
abbrev ratio54p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제56조제1항. 관광지등 지정 등의 실효 및 취소 등 중 ‘2년 이내’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제1항. 관광지등 지정 등의 실효 및 취소 등 중 ‘2년 이내’. -/
abbrev bound56p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제2항. 관광지등 지정 등의 실효 및 취소 등 중 ‘2년 이내’. -/
abbrev bound56p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제4항. 관광지등 지정 등의 실효 및 취소 등 중 ‘1년 이내’. -/
abbrev bound56p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제1항. 관광특구의 지정 중 각 호의 결합(모두). -/
abbrev allItems70p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제70조제2항. 관광특구의 지정 중 각 호의 결합(모두). -/
abbrev allItems70p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제73조제3항. 관광특구에 대한 평가 등 중 ‘3년마다’. -/
abbrev cycle73p3 (years : Nat) : Prop :=
  years = 3

/-- 제74조제2항. 다른 법률에 대한 특례 중 ‘180일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제76조의3제4항. 보조금지원사업에 대한 성과관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제79조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item16

/-- 제80조제5항. 권한의 위임ㆍ위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조제5항. 권한의 위임ㆍ위탁 등 중 ‘6개월 이내’. -/
abbrev bound80p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제81조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound81p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제81조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount81p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제81조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound81p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제81조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount81p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제82조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제82조. 벌칙 중 ‘3년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 3

/-- 제82조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제83조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제83조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound83p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제83조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제83조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound83p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제83조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount83p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item4s2 item5 item5s2 item5s3 item5s4 item5s5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item6

/-- 제84조. 벌칙 중 ‘1년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 1

/-- 제84조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare85 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제86조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제86조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item2 item4 item4s2 item4s3 item4s5 item6 : Prop) : Prop :=
  item2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s5 ∨ item6

/-- 제86조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.TourismBusiness
