import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업도시개발 특별법 -/

namespace KoreanLaw.EnterpriseCities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업도시» : LegalTerm .enterpriseCities :=
  ⟨"기업도시", "제2조제1호", "“기업도시”란 산업입지와 경제활동을 위하여 민간기업(법인만 해당하며, 제48조제2항에 따라 대체지정된 시행자를 포함한다)이 산업ㆍ연구ㆍ관광ㆍ레저ㆍ업무 등의 주된 기능과 주거ㆍ교육ㆍ의료ㆍ문화 등의 자족적 복합기능을 고루 갖추도록 개발하는 도시를 말한다.\n가. 삭제\n나. 삭제\n다. 삭제"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기업도시개발구역» : LegalTerm .enterpriseCities :=
  ⟨"기업도시개발구역", "제2조제2호", "“기업도시개발구역”이란 기업도시개발사업을 시행하기 위하여 제5조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기업도시개발사업» : LegalTerm .enterpriseCities :=
  ⟨"기업도시개발사업", "제2조제3호", "“기업도시개발사업”이란 기업도시를 조성하기 위하여 시행하는 사업을 말한다."⟩

/-- 제39조제1항. 설치 선언. -/
def «설치».«도시개발위원회» : Institution .enterpriseCities :=
  ⟨"도시개발위원회", "제39조제1항", .required, "기업도시, 「혁신도시 조성 및 발전에 관한 특별법」에 따른 혁신도시(이하 이 조에서 “혁신도시”라 한다) 및 「도심융합특구 조성 및 육성에 관한 특별법」에 따른 도심융합특구(이하 이 조에서 “도심융합특구”라 한다)에 관한 정책 및 중요 사항을 심의하기 위하여 국토교통부에 도시개발위원회를 둔다."⟩

/-- 제39조의2제1항. 설치 선언. -/
def «설치».«실무위원회» : Institution .enterpriseCities :=
  ⟨"실무위원회", "제39조의2제1항", .optional, "위원회는 효율적인 운영을 위하여 위원회로부터 위임받은 사항을 심의하는 실무위원회를 둘 수 있다. 이 경우 실무위원회의 심의를 거친 사항은 위원회의 심의를 거친 것으로 본다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«기업도시관리협의회» : Institution .enterpriseCities :=
  ⟨"기업도시관리협의회", "제40조제1항", .optional, "기업도시를 효율적으로 관리하고, 지역경제 발전에 이바지하며, 개발구역 내 시설물 관리와 입주기업 지원 등을 하기 위하여 기업도시마다 1개의 기업도시관리협의회(이하 “관리협의회”라 한다)를 둘 수 있다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«기업도시추진기획단» : Institution .enterpriseCities :=
  ⟨"기업도시추진기획단", "제41조제1항", .optional, "기업도시 개발업무의 효율적인 추진을 위하여 국토교통부에 기업도시추진기획단(이하 “기획단”이라 한다)을 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조제3항. 도시개발위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ 20 ≤ members ∧ members ≤ 30

/-- 제51조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회 및 제39조의2에 따른 실무위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 개발구역 지정의 요건 등 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제2항. 개발구역 지정의 요건 등 중 ‘2분의 1 이상’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제7조제1항. 개발구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항제1호. 개발구역 지정의 해제 중 ‘3년 이내’. -/
abbrev bound7p1i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제1항제2호. 개발구역 지정의 해제 중 ‘2년 이내’. -/
abbrev bound7p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제2항. 개발이익의 추정 및 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 개발이익의 추정 및 재투자 중 ‘100분의 40 이상’. -/
abbrev ratio8p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제9조제3항. 행위 등의 제한 중 ‘15일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제2항. 개발계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제11조제4항. 개발계획의 승인 등 중 ‘20일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제13조제4항. 관련 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제14조제3항. 토지등의 수용ㆍ사용 중 ‘100분의 50 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제14조제3항. 토지등의 수용ㆍ사용 중 ‘100분의 50 이상’. -/
abbrev ratio14p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제14조제4항. 토지등의 수용ㆍ사용 중 ‘4년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제16조제2항. 토지의 직접 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 조성토지등 또는 원형지의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 국유지ㆍ공유지의 처분 제한 등 중 ‘30일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제3항. 광역교통개선대책의 수립에 관한 특례 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 「관광진흥법」에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제39조제3항. 도시개발위원회 중 ‘20명 이상 30명 이하’. -/
abbrev bound39p3 (people : Nat) : Prop :=
  people ≥ 20 ∧ people ≤ 30

/-- 제39조제5항. 도시개발위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제8항. 도시개발위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2제3항제4호. 실무위원회 설치 등 중 ‘1인 이상’. -/
abbrev bound39s2p3i4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제47조. 법률 등의 위반자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제1항. 시행자 지정의 취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제52조. 벌칙 중 ‘7년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 7

/-- 제52조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조. 벌칙 중 ‘5년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조. 벌칙 중 ‘1년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제56조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.EnterpriseCities
