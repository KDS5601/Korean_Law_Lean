import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교통안전법 -/

namespace KoreanLaw.TrafficSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교통수단» : LegalTerm .trafficSafety :=
  ⟨"교통수단", "제2조제1호", "“교통수단”이라 함은 사람이 이동하거나 화물을 운송하는데 이용되는 것으로서 다음 각 목의 어느 하나에 해당하는 운송수단을 말한다.\n가. 「도로교통법」에 의한 차마 또는 노면전차, 「철도산업발전 기본법」에 의한 철도차량(도시철도를 포함한다) 또는 「궤도운송법」에 따른 궤도에 의하여 교통용으로 사용되는 용구 등 육상교통용으로 사용되는 모든 운송수단(이하 “차량”이라 한다)\n나. 「해사안전기본법」에 의한 선박 등 수상 또는 수중의 항행에 사용되는 모든 운송수단(이하 “선박”이라 한다)\n다. 「항공안전법」에 의한 항공기 등 항공교통에 사용되는 모든 운송수단(이하 “항공기”라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교통시설» : LegalTerm .trafficSafety :=
  ⟨"교통시설", "제2조제2호", "“교통시설”이라 함은 도로ㆍ철도ㆍ궤도ㆍ항만ㆍ어항ㆍ수로ㆍ공항ㆍ비행장 등 교통수단의 운행ㆍ운항 또는 항행에 필요한 시설과 그 시설에 부속되어 사람의 이동 또는 교통수단의 원활하고 안전한 운행ㆍ운항 또는 항행을 보조하는 교통안전표지ㆍ교통관제시설ㆍ항행안전시설 등의 시설 또는 공작물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교통체계» : LegalTerm .trafficSafety :=
  ⟨"교통체계", "제2조제3호", "“교통체계”라 함은 사람 또는 화물의 이동ㆍ운송과 관련된 활동을 수행하기 위하여 개별적으로 또는 서로 유기적으로 연계되어 있는 교통수단 및 교통시설의 이용ㆍ관리ㆍ운영체계 또는 이와 관련된 산업 및 제도 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교통사업자» : LegalTerm .trafficSafety :=
  ⟨"교통사업자", "제2조제4호", "“교통사업자”라 함은 교통수단ㆍ교통시설 또는 교통체계를 운행ㆍ운항ㆍ설치ㆍ관리 또는 운영 등을 하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 여객자동차운수사업자, 화물자동차운수사업자, 철도사업자, 항공운송사업자, 해운업자 등 교통수단을 이용하여 운송 관련 사업을 영위하는 자(이하 “교통수단운영자”라 한다)\n나. 교통시설을 설치ㆍ관리 또는 운영하는 자(이하 “교통시설설치ㆍ관리자”라 한다)\n다. 교통수단운영자 및 교통시설설치ㆍ관리자 외에 교통수단 제조사업자, 교통관련 교육ㆍ연구ㆍ조사기관 등 교통수단ㆍ교통시설 또는 교통체계와 관련된 영리적ㆍ비영리적 활동을 수행하는 자"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지정행정기관» : LegalTerm .trafficSafety :=
  ⟨"지정행정기관", "제2조제5호", "“지정행정기관”이라 함은 교통수단ㆍ교통시설 또는 교통체계의 운행ㆍ운항ㆍ설치 또는 운영 등에 관하여 지도ㆍ감독을 행하거나 관련 법령ㆍ제도를 관장하는 「정부조직법」에 의한 중앙행정기관으로서 대통령령으로 정하는 행정기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교통행정기관» : LegalTerm .trafficSafety :=
  ⟨"교통행정기관", "제2조제6호", "“교통행정기관”이라 함은 법령에 의하여 교통수단ㆍ교통시설 또는 교통체계의 운행ㆍ운항ㆍ설치 또는 운영 등에 관하여 교통사업자에 대한 지도ㆍ감독을 행하는 지정행정기관의 장, 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«교통사고» : LegalTerm .trafficSafety :=
  ⟨"교통사고", "제2조제7호", "“교통사고”라 함은 교통수단의 운행ㆍ항행ㆍ운항과 관련된 사람의 사상 또는 물건의 손괴를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«교통수단안전점검» : LegalTerm .trafficSafety :=
  ⟨"교통수단안전점검", "제2조제8호", "“교통수단안전점검”이란 교통행정기관이 이 법 또는 관계법령에 따라 소관 교통수단에 대하여 교통안전에 관한 위험요인을 조사ㆍ점검 및 평가하는 모든 활동을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«교통시설안전진단» : LegalTerm .trafficSafety :=
  ⟨"교통시설안전진단", "제2조제9호", "“교통시설안전진단”이란 육상교통ㆍ해상교통 또는 항공교통의 안전(이하 “교통안전”이라 한다)과 관련된 조사ㆍ측정ㆍ평가업무를 전문적으로 수행하는 교통안전진단기관이 교통시설에 대하여 교통안전에 관한 위험요인을 조사ㆍ측정 및 평가하는 모든 활동을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«단지내도로» : LegalTerm .trafficSafety :=
  ⟨"단지내도로", "제2조제10호", "“단지내도로”란 「공동주택관리법」 제2조제1항제3호에 따른 공동주택단지, 「고등교육법」 제2조에 따른 학교 등에 설치되는 통행로로서 「도로교통법」 제2조제1호에 따른 도로가 아닌 것을 말하며, 그 종류와 범위는 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제2항. 재정 및 금융조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual10 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 국가교통안전기본계획 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제16조제1항. 국가교통안전시행계획 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 지역교통안전시행계획 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조의2제3항. 교통안전 우수사업자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 교통시설안전진단 결과의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제40조제2항. 변경사항의 신고 등 중 ‘6개월 이상’. -/
abbrev bound40p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제41조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제43조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제1항제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound43p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제2항. 교통시설안전진단 실시결과의 평가 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation45p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제3항. 교통사고의 조사 등 중 ‘30일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제49조제5항. 교통사고의 조사 등 중 ‘30일 이내’. -/
abbrev bound49p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제53조제3항. 교통안전관리자 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제4항. 교통안전관리자 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 교통안전관리자 자격의 취소 등 중 ‘1년 이내’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조의2제1항. 교통안전담당자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 운행기록장치의 장착 및 운행기록의 활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의3제1항. 운행기록장치 등의 장착 여부에 관한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의3제1항. 교통안전 전문교육의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 비밀유지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조. 벌칙 중 ‘2년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare64 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제65조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item2 item3 item3s2 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제65조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item10s2 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13

/-- 제65조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TrafficSafety
