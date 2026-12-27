import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 미세먼지 저감 및 관리에 관한 특별법 -/

namespace KoreanLaw.FineDust

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«미세먼지» : LegalTerm .fineDust :=
  ⟨"미세먼지", "제2조제1호", "“미세먼지”란 「대기환경보전법」 제2조제6호에 따른 먼지 중 다음 각 목의 흡입성먼지를 말한다.\n가. 입자의 지름이 10마이크로미터 이하인 먼지(PM-10: 미세먼지)\n나. 입자의 지름이 2.5마이크로미터 이하인 먼지(PM-2.5: 초미세먼지)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«미세먼지 생성물질» : LegalTerm .fineDust :=
  ⟨"미세먼지 생성물질", "제2조제2호", "“미세먼지 생성물질”이란 대기 중에서 미세먼지로 전환되는 다음 각 목의 물질을 말한다.\n가. 질소산화물\n나. 황산화물\n다. 휘발성유기화합물\n라. 그 밖에 기후에너지환경부령으로 정하는 물질"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«미세먼지 배출원» : LegalTerm .fineDust :=
  ⟨"미세먼지 배출원", "제2조제3호", "“미세먼지 배출원”이란 미세먼지와 미세먼지 생성물질을 대기에 배출하는 시설물ㆍ기계ㆍ기구 및 그 밖의 물체로서 「대기환경보전법」 제2조제11호에 따른 대기오염물질배출시설과 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«미세먼지특별대책위원회» : Institution .fineDust :=
  ⟨"미세먼지특별대책위원회", "제10조제1항", .required, "미세먼지의 저감 및 관리를 효율적으로 추진하기 위하여 국무총리 소속으로 미세먼지특별대책위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«미세먼지개선기획단» : Institution .fineDust :=
  ⟨"미세먼지개선기획단", "제12조제1항", .required, "미세먼지 저감 및 관리의 원활한 추진과 위원회의 사무 및 운영의 효율적인 지원을 위하여 국무총리 소속으로 미세먼지개선기획단을 설치한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«국가미세먼지정보센터» : Institution .fineDust :=
  ⟨"국가미세먼지정보센터", "제17조제1항", .required, "기후에너지환경부장관은 미세먼지등의 발생원인, 정책영향 분석, 배출량 관련 정보의 수집ㆍ분석 및 체계적인 관리를 위하여 국가미세먼지정보센터(이하 “정보센터”라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제1항. 광역적 비상저감조치 요청을 받은 시·도지사의 이행 의무. -/
abbrev regionalAction (regions : Nat) (necessary requested justCause implemented : Prop) : Prop :=
  2 ≤ regions ∧ necessary ∧ requested ∧ ¬justCause → implemented

/-- 제26조제2항. 검사대상 사업자에게 검사계획을 미리 알릴 기한과 예외. -/
abbrev inspection (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ leadDays ≥ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 미세먼지관리종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 미세먼지관리종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제4항. 미세먼지관리종합계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 위원회의 구성 중 ‘40명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 40

/-- 제13조제3항. 실태조사의 실시 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 고농도 미세먼지 비상저감조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제3항. 고농도 미세먼지 비상저감조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 비상저감조치 결과의 보고 등 중 ‘30일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제4항. 미세먼지 간이측정기 성능인증 등 중 ‘5년 이내’. -/
abbrev bound24p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항. 성능인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제4항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제4항. 성능인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조의2제1항. 미세먼지연구ㆍ관리센터 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제3항. 미세먼지연구ㆍ관리센터 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.FineDust
