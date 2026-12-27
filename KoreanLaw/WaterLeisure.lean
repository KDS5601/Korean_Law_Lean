import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수상레저안전법 -/

namespace KoreanLaw.WaterLeisure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수상레저활동» : LegalTerm .waterLeisure :=
  ⟨"수상레저활동", "제2조제1호", "“수상레저활동”이란 수상(水上)에서 수상레저기구를 사용하여 취미ㆍ오락ㆍ체육ㆍ교육 등을 목적으로 이루어지는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«래프팅» : LegalTerm .waterLeisure :=
  ⟨"래프팅", "제2조제2호", "“래프팅”이란 무동력수상레저기구를 사용하여 계곡이나 하천에서 노를 저으며 급류 또는 물의 흐름 등을 타는 수상레저활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수상레저기구» : LegalTerm .waterLeisure :=
  ⟨"수상레저기구", "제2조제3호", "“수상레저기구”란 수상레저활동에 사용되는 선박이나 기구로서 동력수상레저기구와 무동력수상레저기구로 구분된다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«동력수상레저기구» : LegalTerm .waterLeisure :=
  ⟨"동력수상레저기구", "제2조제4호", "“동력수상레저기구”란 추진기관이 부착되어 있거나 추진기관을 부착하거나 분리하는 것이 수시로 가능한 수상레저기구로서 수상오토바이, 모터보트, 고무보트, 세일링요트(돛과 기관이 설치된 것을 말한다) 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«무동력수상레저기구» : LegalTerm .waterLeisure :=
  ⟨"무동력수상레저기구", "제2조제5호", "“무동력수상레저기구”란 동력수상레저기구 외의 수상레저기구로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수상» : LegalTerm .waterLeisure :=
  ⟨"수상", "제2조제6호", "“수상”이란 해수면과 내수면을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .waterLeisure :=
  ⟨"해수면", "제2조제7호", "“해수면”이란 바다의 수류나 수면을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .waterLeisure :=
  ⟨"내수면", "제2조제8호", "“내수면”이란 하천, 댐, 호수, 늪, 저수지, 그 밖에 인공으로 조성된 담수나 기수(汽水)의 수류 또는 수면을 말한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«한국수상레저안전협회» : Institution .waterLeisure :=
  ⟨"한국수상레저안전협회", "제34조제1항", .optional, "수상레저활동 안전관리에 대한 연구ㆍ개발, 홍보 및 교육훈련 등 해양경찰청장 등의 행정기관이 위탁하는 업무의 수행과 수상레저산업의 건전한 발전 및 수상레저 관련 종사자의 안전관리 업무능력 향상을 위하여 한국수상레저안전협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«수상레저활동안전협의회» : Institution .waterLeisure :=
  ⟨"수상레저활동안전협의회", "제35조제1항", .optional, "시ㆍ도지사는 수상레저활동의 효율적인 안전관리를 위한 협조체제를 마련하기 위하여 해당 지역을 관할하는 관계 행정기관 및 단체 등의 대표자로 구성된 수상레저활동안전협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제1항. 일몰부터 다음 일출까지의 수상레저 제한과 부령상 야간 장비 예외. 제2항 조정구역의 금지시간은 별도 입력. -/
abbrev nightActivity (adjusted prohibitedInAdjustedHours equipped active : Prop) (minutesAfterSunset
    minutesBeforeSunrise : Nat) : Prop :=
  ((¬adjusted ∧ minutesAfterSunset ≥ 30 ∧ minutesBeforeSunrise ≥ 30) ∨ (adjusted ∧
    prohibitedInAdjustedHours)) ∧ ¬equipped → ¬active

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 수상레저안전관리 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 수상레저안전관리 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조제4항. 수상레저안전관리 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 조종면허의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항제1호. 조종면허의 결격사유 등 중 ‘18세 미만’. -/
abbrev bound7p1i1 (age : Nat) : Prop :=
  age < 18

/-- 제9조제1항. 면허시험의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제1항제4호. 면허시험의 면제 중 ‘1년 이상’. -/
abbrev bound9p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제1항. 면허시험 면제교육기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항제1호. 조종면허증의 갱신 등 중 ‘6개월 이내’. -/
abbrev bound12p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제1항제2호. 조종면허증의 갱신 등 중 ‘6개월 이내’. -/
abbrev bound12p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항. 안전교육 위탁기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 면허증 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 조종면허의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제17조제2항. 조종면허의 취소ㆍ정지 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제2항. 면허시험 업무의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 기상에 따른 수상레저활동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 사고의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 관계 행정기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조제2항. 관계 행정기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제3항. 수상레저활동안전협의회의 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조제1항. 사업등록의 유효기간 등 중 ‘10년 미만’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years < 10

/-- 제39조. 수상레저사업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 휴업 등의 신고 중 ‘30일 이상’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제41조제2항. 휴업 등의 신고 중 ‘30일 이상’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제46조제1항. 영업의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조. 수상레저사업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조제1항. 보험등의 가입 중 ‘1개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제1항. 보험등 미가입자에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제2항. 보험등 미가입자에 대한 조치 등 중 ‘10일 이상 15일 이하’. -/
abbrev bound53p2 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 15

/-- 제54조제1항. 보험등 미가입자에 대한 등록 등 처분의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제2항. 과징금 중 ‘2년 이내’. -/
abbrev bound56p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제57조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제61조. 벌칙 중 ‘1년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 1

/-- 제61조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound62 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare63 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제64조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제64조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제64조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.WaterLeisure
