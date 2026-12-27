import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경친화적 자동차의 개발 및 보급 촉진에 관한 법률 -/

namespace KoreanLaw.GreenCars

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .greenCars :=
  ⟨"자동차", "제2조제1호", "“자동차”란 다음 각 목의 어느 하나에 해당하는 자동차 또는 건설기계로서 대통령령으로 정하는 것을 말한다.\n가. 「자동차관리법」 제2조제1호에 따른 자동차\n나. 「건설기계관리법」 제2조제1호에 따른 건설기계"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환경친화적 자동차» : LegalTerm .greenCars :=
  ⟨"환경친화적 자동차", "제2조제2호", "“환경친화적 자동차”란 제3호부터 제8호까지의 규정에 따른 전기자동차, 태양광자동차, 하이브리드자동차, 수소전기자동차 또는 「대기환경보전법」 제46조제1항에 따른 배출가스 허용기준이 적용되는 자동차 중 산업통상부령으로 정하는 환경기준에 부합하는 자동차로서 다음 각 목의 요건을 갖춘 자동차 중 산업통상부장관이 기후에너지환경부장관과 협의하여 고시한 자동차를 말한다.\n가. 에너지소비효율이 산업통상부령으로 정하는 기준에 적합할 것\n나. 「대기환경보전법」 제2조제16호에 따라 기후에너지환경부령으로 정하는 저공해자동차의 기준에 적합할 것\n다. 자동차의 성능 등 기술적 세부 사항에 대하여 산업통상부령으로 정하는 기준에 적합할 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기자동차» : LegalTerm .greenCars :=
  ⟨"전기자동차", "제2조제3호", "“전기자동차”란 전기 공급원으로부터 충전받은 전기에너지를 동력원(動力源)으로 사용하는 자동차를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«태양광자동차» : LegalTerm .greenCars :=
  ⟨"태양광자동차", "제2조제4호", "“태양광자동차”란 태양에너지를 동력원으로 사용하는 자동차를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«하이브리드자동차» : LegalTerm .greenCars :=
  ⟨"하이브리드자동차", "제2조제5호", "“하이브리드자동차”란 휘발유ㆍ경유ㆍ액화석유가스ㆍ천연가스 또는 산업통상부령으로 정하는 연료와 전기에너지(전기 공급원으로부터 충전받은 전기에너지를 포함한다)를 조합하여 동력원으로 사용하는 자동차를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수소전기자동차» : LegalTerm .greenCars :=
  ⟨"수소전기자동차", "제2조제6호", "“수소전기자동차”란 수소를 사용하여 발생시킨 전기에너지를 동력원으로 사용하는 자동차를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수소연료공급시설» : LegalTerm .greenCars :=
  ⟨"수소연료공급시설", "제2조제9호", "“수소연료공급시설”이란 수소전기자동차에 수소를 공급하기 위하여 수소를 생산ㆍ저장ㆍ운송ㆍ충전하는 시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«환경친화적 자동차 관련기업» : LegalTerm .greenCars :=
  ⟨"환경친화적 자동차 관련기업", "제2조제10호", "“환경친화적 자동차 관련기업”이란 환경친화적 자동차와 관련된 사업을 영위하는 기업으로서 다음 각 목의 어느 하나에 해당하는 기업을 말한다.\n가. 환경친화적 자동차 또는 부품을 제작ㆍ조립하는 기업\n나. 환경친화적 자동차 충전시설 또는 수소연료공급시설을 생산하거나 설치ㆍ운영 서비스를 제공하는 기업\n다. 그 밖에 대통령령으로 정하는 기준에 따른 기업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의5제3항. 시정명령 최초일부터 미이행 시 반복 부과ㆍ징수의 연간 횟수. -/
abbrev recurrence (repeatedCollection complied : Prop) (times : Nat) : Prop :=
  repeatedCollection → ¬complied ∧ times = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 환경친화적 자동차의 개발 등에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 환경친화적 자동차의 개발 등에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조제1항. 환경친화적 자동차의 개발시행계획 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 환경친화적 자동차의 개발시행계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제1항. 환경친화적 자동차의 보급시행계획 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 환경친화적 자동차의 보급시행계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제2항. 기술개발을 위한 지원시책 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제10조의3제1항. 환경친화적 자동차의 구매목표 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의3제2항. 환경친화적 자동차의 구매목표 중 ‘매년’의 주기. -/
abbrev annual10s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조의3제3항. 환경친화적 자동차의 구매목표 중 ‘매년’의 주기. -/
abbrev annual10s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제1항. 환경친화적 자동차의 전용주차구역 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의2제7항. 환경친화적 자동차의 전용주차구역 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제8항. 환경친화적 자동차의 전용주차구역 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의3제3항. 국유재산ㆍ공유재산의 임대 등 중 ‘10년 이내’. -/
abbrev bound11s3p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의3제3항. 국유재산ㆍ공유재산의 임대 등 중 ‘10년 이내’. -/
abbrev bound11s3p3n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의5제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount11s5p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제11조의5제3항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual11s5p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 자료의 제공 요청 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation14p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제16조제2항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.GreenCars
