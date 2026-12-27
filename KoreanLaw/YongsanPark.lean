import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 용산공원 조성 특별법 -/

namespace KoreanLaw.YongsanPark

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«용산부지» : LegalTerm .yongsanPark :=
  ⟨"용산부지", "제3조제1호", "“용산부지”란 「주한미군기지 이전에 따른 평택시 등의 지원 등에 관한 특별법」 제2조제7호에 따른 공여해제반환재산 중 서울특별시 용산구에 있는 다음 각 목으로 구성된 부지를 말한다.\n가. 본체부지(本體敷地) : 미합중국군대의 본부 및 지원부대 등이 집단적으로 입지한 일단(一團)의 부지로서 대통령령으로 정하는 부지\n나. 주변산재부지 : 본체부지와 격리되어 그 주변에 흩어져 있는 부지로서 대통령령으로 정하는 부지"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«용산공원» : LegalTerm .yongsanPark :=
  ⟨"용산공원", "제3조제2호", "“용산공원”이란 용산공원조성지구에 국가가 이 법에 따라 조성하는 공원을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«용산공원시설» : LegalTerm .yongsanPark :=
  ⟨"용산공원시설", "제3조제3호", "“용산공원시설”이란 용산공원의 기능과 효용을 높이기 위하여 설치하는 다음 각 목의 시설을 말한다.\n가. 「도시공원 및 녹지 등에 관한 법률」 제2조제4호 각 목의 시설\n나. 제14조에 따른 용산공원조성계획에 포함되어 제7조에 따른 용산공원조성추진위원회의 심의를 거쳐 국토교통부장관이 정하는 시설"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«용산공원정비구역» : LegalTerm .yongsanPark :=
  ⟨"용산공원정비구역", "제3조제4호", "“용산공원정비구역”이란 용산공원과 그 주변지역 등을 계획적이고 체계적으로 조성ㆍ관리하기 위하여 제11조 및 제12조에 따라 지정ㆍ고시되는 다음 각 목의 지구ㆍ지역을 말한다.\n가. 용산공원조성지구 : 본체부지에 지정되는 지구(용산공원의 조성에 필요한 경우 본체부지의 인접지역을 포함할 수 있다)\n나. 복합시설조성지구 : 도시의 기능증진과 토지의 효율적 활용을 위하여 상업ㆍ업무ㆍ주거ㆍ문화 등 복합용도로 조성하기 위하여 주변산재부지에 지정되는 지구\n다. 공원주변지역 : 가목 또는 나목에 접하는 지역으로서 용산공원조성으로 난개발 등 영향을 받을 수 있는 지역 중 계획적인 관리가 필요한 지역"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«용산공원조성추진위원회» : Institution .yongsanPark :=
  ⟨"용산공원조성추진위원회", "제7조제1항", .required, "용산공원정비구역에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 용산공원조성추진위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«용산공원조성추진기획단» : Institution .yongsanPark :=
  ⟨"용산공원조성추진기획단", "제9조제1항", .optional, "용산공원 조성 사업을 효율적으로 추진하고 위원회의 사무 및 운영을 지원하기 위하여 국토교통부장관 소속으로 용산공원조성추진기획단(이하 “기획단”이라 한다)을 구성ㆍ운영할 수 있다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«용산공원관리센터» : Institution .yongsanPark :=
  ⟨"용산공원관리센터", "제31조제1항", .required, "제57조의3제2항에 따라 국토교통부장관의 위탁을 받아 용산공원을 효율적으로 관리ㆍ운영하기 위하여 용산공원관리센터(이하 “관리센터”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조제2항. 관리센터의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제56조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 용산공원조성추진위원회의 설치 등 중 ‘30인 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제11조제4항. 용산공원정비구역의 지정 중 ‘1회 이상’. -/
abbrev bound11p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제2항. 종합기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제14조제3항. 용산공원조성계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제17조제2항. 관련 인ㆍ허가 등의 의제 중 ‘15일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제1항. 용산공원에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제1항. 점용허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제2항. 점용허가 중 각 호의 결합(모두). -/
abbrev allItems23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조제2항. 복합시설조성계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제35조제1항. 임원 등 중 ‘7인 이내’. -/
abbrev bound35p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제36조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조. 법령 등의 위반자에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 업무상 비밀누설죄 등 중 ‘2년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조. 업무상 비밀누설죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조. 벌칙 중 ‘1년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조. 벌칙 중 ‘1년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조의2. 벌칙 중 ‘6개월 이하’. -/
abbrev bound60s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제60조의2. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount60s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제61조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제62조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare62 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제63조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.YongsanPark
