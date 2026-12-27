import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대기관리권역의 대기환경개선에 관한 특별법 -/

namespace KoreanLaw.AirRegions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대기관리권역» : LegalTerm .airRegions :=
  ⟨"대기관리권역", "제2조제1호", "“대기관리권역”이란 다음 각 목의 지역을 포함하여 대통령령으로 정하는 지역을 말한다.\n가. 대기오염이 심각하다고 인정되는 지역\n나. 해당 지역에서 배출되는 대기오염물질이 가목 지역의 대기오염에 크게 영향을 미친다고 인정되는 지역"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«배출시설» : LegalTerm .airRegions :=
  ⟨"배출시설", "제2조제2호", "“배출시설”이란 오염물질을 대기에 배출하는 시설물ㆍ기계ㆍ기구 및 그 밖의 물체로서 「대기환경보전법」 제2조제11호에 따른 대기오염물질배출시설과 기후에너지환경부장관이 산업통상부장관과 협의하여 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배출량» : LegalTerm .airRegions :=
  ⟨"배출량", "제2조제3호", "“배출량”이란 배출시설 및 자동차(「대기환경보전법」 제2조제13호에 따른 자동차를 말한다) 등 대기오염물질 배출원에서 배출되는 대기오염물질의 양을 무게로 환산한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«최적방지시설» : LegalTerm .airRegions :=
  ⟨"최적방지시설", "제2조제4호", "“최적방지시설”이란 「대기환경보전법」 제2조제12호에 따른 대기오염방지시설 중 현재 사용되고 있거나 향후 기술발전 가능성을 고려하여 적용 가능한 대기오염물질 저감기술 중 저감효율이 우수하다고 인정되는 시설로서 기후에너지환경부장관이 산업통상부장관과 협의하여 기후에너지환경부령으로 정하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특정경유자동차» : LegalTerm .airRegions :=
  ⟨"특정경유자동차", "제2조제5호", "“특정경유자동차”란 「대기환경보전법」 제2조제13호에 따른 자동차 중 같은 법 제46조제3항에 따른 배출가스보증기간이 지난 자동차로서 대기관리권역에 등록된 경유자동차를 말한다. 다만, 엔진배기량 등이 기후에너지환경부령으로 정하는 기준에 해당하는 경유자동차는 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«특정건설기계» : LegalTerm .airRegions :=
  ⟨"특정건설기계", "제2조제6호", "“특정건설기계”란 「대기환경보전법」 제2조제13호의2가목에 따른 건설기계 중 같은 법 제46조제3항에 따른 배출가스보증기간이 지나거나 2004년 1월 1일 이전에 제작된 건설기계로서 대기관리권역에 등록된 것을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«대기환경관리위원회» : Institution .airRegions :=
  ⟨"대기환경관리위원회", "제12조제1항", .required, "정부는 대기관리권역의 대기환경개선을 위한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 각 대기관리권역별로 대기환경관리위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획의 수립ㆍ변경에 관한 사항\n2. 사업장 오염물질 총량관리에 관한 사항\n3. 그 밖에 대기관리권역의 대기환경개선을 위하여 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«권역별 대기환경관리실무위원회» : Institution .airRegions :=
  ⟨"권역별 대기환경관리실무위원회", "제13조제1항", .required, "위원회에 관계 중앙행정기관 및 시ㆍ도의 공무원과 대기환경 분야에 학식과 경험이 풍부한 사람으로 구성되는 권역별 대기환경관리실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제2항. 이의신청 결정기한과 부득이한 연장 시 사유 서면 통지, 지체 없는 결과 서면 통지. -/
abbrev objection (days extra : Nat) (unavoidable writtenReason immediateWrittenResult : Prop) : Prop
    :=
  days ≤ 7 + extra ∧ extra ≤ 7 ∧ immediateWrittenResult ∧
    (0 < extra → unavoidable ∧ writtenReason)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 기초조사의 실시 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 대기오염도의 측정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제10조제3항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual10p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조제4항. 사업장설치의 허가 중 ‘20일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제17조제1항. 배출허용총량의 할당 등 중 ‘5년마다’. -/
abbrev cycle17p1 (years : Nat) : Prop :=
  years = 5

/-- 제17조의2제1항. 배출허용총량의 추가 할당 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의3제1항. 배출허용총량의 할당 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의3제2항. 배출허용총량의 할당 취소 중 ‘1개월 이내’. -/
abbrev bound17s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 이의신청 중 ‘7일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제2항. 이의신청 중 ‘7일 이내’. -/
abbrev bound18p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제2항. 이의신청 중 ‘7일 이내’. -/
abbrev bound18p2n3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 배출허용총량의 이전 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제22조제6항. 총량초과과징금 중 ‘100분의 50 이내’. -/
abbrev ratio22p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제23조제3항. 과징금의 산정기준 및 방법 중 ‘매년’의 주기. -/
abbrev annual23p3 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제5항. 특정경유자동차의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2. 특정 용도 자동차로 경유자동차의 사용 제한에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의3. 특정 용도 자동차로 경유자동차의 사용 제한을 위한 협조 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의3. 특정 용도 자동차로 경유자동차의 사용 제한을 위한 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조. 경유자동차의 운행 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제1항. 저공해운행지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 특정건설기계 등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제4항. 가정용 보일러의 인증기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 ‘7년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 7

/-- 제45조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 ‘3년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제49조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제49조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제49조제5항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount49p5 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.AirRegions
