import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도로명주소법 -/

namespace KoreanLaw.RoadAddresses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도로» : LegalTerm .roadAddresses :=
  ⟨"도로", "제2조제1호", "\"도로\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「도로법」 제2조제1호에 따른 도로(같은 조 제2호에 따른 도로의 부속물은 제외한다)\n나. 그 밖에 차량 등 이동수단이나 사람이 통행할 수 있는 통로로서 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도로구간» : LegalTerm .roadAddresses :=
  ⟨"도로구간", "제2조제2호", "\"도로구간\"이란 도로명을 부여하기 위하여 설정하는 도로의 시작지점과 끝지점 사이를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도로명» : LegalTerm .roadAddresses :=
  ⟨"도로명", "제2조제3호", "\"도로명\"이란 도로구간마다 부여된 이름을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기초번호» : LegalTerm .roadAddresses :=
  ⟨"기초번호", "제2조제4호", "\"기초번호\"란 도로구간에 행정안전부령으로 정하는 간격마다 부여된 번호를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건물번호» : LegalTerm .roadAddresses :=
  ⟨"건물번호", "제2조제5호", "\"건물번호\"란 다음 각 목의 어느 하나에 해당하는 건축물 또는 구조물(이하 \"건물등\"이라 한다)마다 부여된 번호(둘 이상의 건물등이 하나의 집단을 형성하고 있는 경우로서 대통령령으로 정하는 경우에는 그 건물등의 전체에 부여된 번호를 말한다)를 말한다.\n가. 「건축법」 제2조제1항제2호에 따른 건축물\n나. 현실적으로 30일 이상 거주하거나 정착하여 활동하는 데 이용되는 인공구조물 및 자연적으로 형성된 구조물"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«상세주소» : LegalTerm .roadAddresses :=
  ⟨"상세주소", "제2조제6호", "\"상세주소\"란 건물등 내부의 독립된 거주ㆍ활동 구역을 구분하기 위하여 부여된 동(棟)번호, 층수 또는 호(號)수를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도로명주소» : LegalTerm .roadAddresses :=
  ⟨"도로명주소", "제2조제7호", "\"도로명주소\"란 도로명, 건물번호 및 상세주소(상세주소가 있는 경우만 해당한다)로 표기하는 주소를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가기초구역» : LegalTerm .roadAddresses :=
  ⟨"국가기초구역", "제2조제8호", "\"국가기초구역\"이란 도로명주소를 기반으로 국토를 읍ㆍ면ㆍ동의 면적보다 작게 경계를 정하여 나눈 구역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국가지점번호» : LegalTerm .roadAddresses :=
  ⟨"국가지점번호", "제2조제9호", "\"국가지점번호\"란 국토 및 이와 인접한 해양을 격자형으로 일정하게 구획한 지점마다 부여된 번호를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사물주소» : LegalTerm .roadAddresses :=
  ⟨"사물주소", "제2조제10호", "\"사물주소\"란 도로명과 기초번호를 활용하여 건물등에 해당하지 아니하는 시설물의 위치를 특정하는 정보를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«주소정보» : LegalTerm .roadAddresses :=
  ⟨"주소정보", "제2조제11호", "\"주소정보\"란 기초번호, 도로명주소, 국가기초구역, 국가지점번호 및 사물주소에 관한 정보를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«주소정보시설» : LegalTerm .roadAddresses :=
  ⟨"주소정보시설", "제2조제12호", "\"주소정보시설\"이란 도로명판, 기초번호판, 건물번호판, 국가지점번호판, 사물주소판 및 주소정보안내판을 말한다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«중앙주소정보위원회» : Institution .roadAddresses :=
  ⟨"중앙주소정보위원회", "제29조제1항", .required, "주소정보와 관련한 중요 사항을 심의하기 위하여 행정안전부에 중앙주소정보위원회를 두고, 시ㆍ도에 시ㆍ도주소정보위원회를 두며, 시ㆍ군ㆍ자치구에 시ㆍ군ㆍ구주소정보위원회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«시ㆍ도주소정보위원회» : Institution .roadAddresses :=
  ⟨"시ㆍ도주소정보위원회", "제29조제1항", .required, "주소정보와 관련한 중요 사항을 심의하기 위하여 행정안전부에 중앙주소정보위원회를 두고, 시ㆍ도에 시ㆍ도주소정보위원회를 두며, 시ㆍ군ㆍ자치구에 시ㆍ군ㆍ구주소정보위원회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구주소정보위원회» : Institution .roadAddresses :=
  ⟨"시ㆍ군ㆍ구주소정보위원회", "제29조제1항", .required, "주소정보와 관련한 중요 사항을 심의하기 위하여 행정안전부에 중앙주소정보위원회를 두고, 시ㆍ도에 시ㆍ도주소정보위원회를 두며, 시ㆍ군ㆍ자치구에 시ㆍ군ㆍ구주소정보위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 주소정보 활용 기본계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 주소정보 활용 기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제2항. 도로명 등의 변경 및 폐지 중 ‘5분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제8조제4항제2호. 도로명 등의 변경 및 폐지 중 ‘5분의 4 이상’. -/
abbrev ratio8p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제9조제2항. 도로명판과 기초번호판의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 건물번호의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 상세주소의 부여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 사업시행자 등의 도로명 부여 등 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제6항. 도로명주소의 사용 등 중 ‘30일 이내’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 사물주소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제6항. 주소정보기본도 등의 작성 및 활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 주소정보시설의 관리 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제34조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제35조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.RoadAddresses
