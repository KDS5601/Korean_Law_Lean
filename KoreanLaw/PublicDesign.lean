import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공디자인의 진흥에 관한 법률 -/

namespace KoreanLaw.PublicDesign

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공디자인» : LegalTerm .publicDesign :=
  ⟨"공공디자인", "제2조제1호", "“공공디자인”이란 일반 공중을 위하여 국가, 지방자치단체, 「지방공기업법」에 따른 지방공기업, 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관(이하 “국가기관등”이라 한다)이 조성ㆍ제작ㆍ설치ㆍ운영 또는 관리하는 공공시설물등에 대하여 공공성과 심미성 향상을 위하여 디자인하는 행위 및 그 결과물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공디자인사업» : LegalTerm .publicDesign :=
  ⟨"공공디자인사업", "제2조제2호", "“공공디자인사업”이란 국가기관등이 공공시설물등의 공공디자인을 구현하는 과정에서 시행하는 사업으로 공공디자인 관련 기획ㆍ조사ㆍ분석ㆍ자문ㆍ설계 및 제작ㆍ설치ㆍ관리 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공시설물등» : LegalTerm .publicDesign :=
  ⟨"공공시설물등", "제2조제3호", "“공공시설물등”이란 일반 공중을 위하여 국가기관등이 조성ㆍ제작ㆍ설치ㆍ운영 또는 관리하는 다음 각 목의 시설물과 용품, 시각 이미지 등을 말한다.\n가. 대중교통 정류소, 자전거 보관대 등 대중교통시설물\n나. 차량 진입 방지용 말뚝, 울타리 등 보행안전시설물\n다. 벤치, 가로 판매대, 퍼걸러(pergola: 서양식 정자) 등 편의시설물\n라. 맨홀, 소화전, 신호등 제어함 등 공급시설물\n마. 가로수 보호대, 가로 화분대, 분수대 등 녹지시설물\n바. 안내표지판, 현수막 게시대, 지정벽보판 등 안내시설물\n사. 그 밖에 가목부터 바목까지의 시설물에 준하는 시설물"⟩

/-- 제7조. 설치 선언. -/
def «설치».«공공디자인위원회» : Institution .publicDesign :=
  ⟨"공공디자인위원회", "제7조", .optional, "공공디자인의 진흥에 관한 다음 각 호의 사항을 심의 및 조정하기 위하여 문화체육관광부장관 소속으로 공공디자인위원회(이하 “위원회”라 한다)를 둘 수 있다.\n1. 제5조제1항에 따른 종합계획의 수립에 관한 사항\n2. 제15조제2항에 따른 추진협의체에 대한 자문에 관한 사항\n3. 공공디자인 진흥 및 통합관리를 위한 정책에 관한 사항\n4. 공공디자인의 진흥을 위한 사업과 활동 지원에 관한 사항\n5. 공공디자인 관련 법률ㆍ제도의 개선에 관한 사항\n6. 그 밖에 위원회가 공공디자인의 진흥을 위하여 필요하다고 인정하는 사항"⟩

/-- 제8조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .publicDesign :=
  ⟨"분과위원회", "제8조제3항", .optional, "위원회는 소관 사무를 전문적으로 수행하기 위하여 분과위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«지역위원회» : Institution .publicDesign :=
  ⟨"지역위원회", "제9조제1항", .required, "지역계획의 수립ㆍ시행, 제15조제2항에 따른 추진협의체에 대한 자문 및 그 밖에 조례로 정하는 사항을 심의하기 위하여 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장 소속으로 지역의 공공디자인 진흥을 위한 위원회(이하 “지역위원회”라 한다)를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«추진협의체» : Institution .publicDesign :=
  ⟨"추진협의체", "제15조제1항", .optional, "국가기관등은 공공디자인사업을 원활하게 추진하는 데 필요한 협조를 얻기 위하여 지역 주민, 시민단체, 관련 기업, 관계 전문가, 행정기관 등으로 구성된 공공디자인사업 추진협의체(이하 “추진협의체”라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제3항. 문화체육관광부장관의 제2항 신고·변경신고 수리 여부 통지. -/
abbrev response (report changeReport notified : Prop) (daysFromReceipt : Nat) : Prop :=
  report ∨ changeReport → notified ∧ daysFromReceipt ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 공공디자인 진흥 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 공공디자인 진흥 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 공공디자인 진흥 종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 지역계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 위원회의 구성 및 운영 중 ‘10명 이상 30명 이하’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제8조제2항. 위원회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 공공디자인 용역 전문수행기관의 육성 중 ‘14일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 14

end KoreanLaw.PublicDesign
