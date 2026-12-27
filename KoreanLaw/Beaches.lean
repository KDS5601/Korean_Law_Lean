import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해수욕장의 이용 및 관리에 관한 법률 -/

namespace KoreanLaw.Beaches

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해수욕장» : LegalTerm .beaches :=
  ⟨"해수욕장", "제2조제1호", "“해수욕장”이란 천연 또는 인공으로 조성되어 물놀이ㆍ일광욕ㆍ모래찜질ㆍ스포츠 등 레저활동이 이루어지는 수역 및 육역으로서 제6조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해수욕장시설» : LegalTerm .beaches :=
  ⟨"해수욕장시설", "제2조제2호", "“해수욕장시설”이란 해수욕장 안에 있는 다음 각 목의 시설을 말한다.\n가. 기본 및 기능시설\n1) 백사장(모래, 자갈 등 토양의 재질에 상관없이 일광욕ㆍ모래찜질ㆍ스포츠 등을 할 수 있는 육역을 말한다)\n2) 산책로\n3) 탈의시설, 샤워시설, 화장실, 식수대, 주차장, 야영장, 공중이용통신시설, 차양시설 등 이용객 편의시설\n4) 인명구조선, 구명보트, 안전부표, 유영가능구역부표, 조명시설, 감시탑 등 안전시설\n5) 오수ㆍ폐수처리시설, 수질오염방지시설, 쓰레기집하ㆍ처리시설 등 환경시설\n나. 지원시설\n1) 관리사무소, 진료시설 등 행정시설\n2) 체육시설\n3) 판매ㆍ대여시설\n다. 그 밖에 해수욕장의 효용을 높이기 위한 시설로서 해양수산부령으로 정하는 시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해수욕장시설사업» : LegalTerm .beaches :=
  ⟨"해수욕장시설사업", "제2조제3호", "“해수욕장시설사업”이란 해수욕장시설을 신설ㆍ증설ㆍ개축ㆍ보수ㆍ복구 및 복원하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«물놀이구역» : LegalTerm .beaches :=
  ⟨"물놀이구역", "제2조제4호", "“물놀이구역”이란 물놀이ㆍ일광욕ㆍ모래찜질 등의 활동이 이루어지고 부표ㆍ안전선 등으로 구분되어지는 구역으로서 제17조제1항에 따라 지정된 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수상레저구역» : LegalTerm .beaches :=
  ⟨"수상레저구역", "제2조제5호", "“수상레저구역”이란 주로 「수상레저안전법」 제2조제1호에 따른 수상레저활동이 이루어지는 구역으로서 제17조제1항에 따라 지정된 구역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관리청» : LegalTerm .beaches :=
  ⟨"관리청", "제2조제6호", "“관리청”이란 해수욕장이 소재한 지역을 관할하는 특별자치도지사 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«해수욕장평가위원회» : Institution .beaches :=
  ⟨"해수욕장평가위원회", "제40조제1항", .optional, "해양수산부장관은 다음 각 호의 사항을 심의하기 위하여 필요한 경우 해수욕장평가위원회를 구성ㆍ운영할 수 있다.\n1. 제39조제1항에 따른 해수욕장 평가에 관한 사항\n2. 제39조제2항에 따른 지원 대상 해수욕장의 선정에 관한 사항\n3. 그 밖에 해수욕장 시설 및 환경개선을 위하여 심의가 필요한 것으로서 해양수산부장관이 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조. 관리청의 해수욕장 이용 현황 등 연례 보고. -/
abbrev report (reportedAnnually toMinister prescribedDetails : Prop) (month : Nat) : Prop :=
  reportedAnnually ∧ toMinister ∧ prescribedDetails ∧ month ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 해수욕장 지정의 변경 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 해수욕장 기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 10

/-- 제9조제4항. 해수욕장 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems10 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제11조제1항. 기본계획의 변경 중 ‘5년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조. 관리계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems14 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제27조제4항. 해수욕장시설의 안전점검 중 ‘3개월 이내’. -/
abbrev bound27p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제2항. 해수욕장시설사업의 시행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 보고 중 ‘매년’의 주기. -/
abbrev annual42 (years : Nat) : Prop :=
  years = 1

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조. 벌칙 중 ‘2년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 2

/-- 제44조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제45조. 벌칙 중 ‘1년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제47조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제47조제3항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.Beaches
