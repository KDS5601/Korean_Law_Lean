import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양곡관리법 -/

namespace KoreanLaw.Grain

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«양곡» : LegalTerm .grain :=
  ⟨"양곡", "제2조제1호", "“양곡”이란 미곡(米穀)ㆍ맥류(麥類), 그 밖에 대통령령으로 정하는 곡류(穀類)ㆍ서류(薯類)와 이를 원료로 한 분쇄물(粉碎物)ㆍ가루ㆍ전분류(澱粉類), 그 밖에 이에 준하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정부관리양곡» : LegalTerm .grain :=
  ⟨"정부관리양곡", "제2조제2호", "“정부관리양곡”이란 정부가 민간으로부터 매입하거나 외국으로부터 수입하는 등의 방법으로 취득하여 관리하는 양곡을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공비축양곡» : LegalTerm .grain :=
  ⟨"공공비축양곡", "제2조제3호", "“공공비축양곡”이란 양곡부족으로 인한 수급불안과 천재지변 등의 비상시에 대비하기 위하여 정부가 민간으로부터 시장가격에 매입하여 비축하는 미곡ㆍ밀ㆍ콩과 대통령령으로 정하는 양곡을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«양곡매매업자» : LegalTerm .grain :=
  ⟨"양곡매매업자", "제2조제4호", "“양곡매매업자”란 양곡의 매매 또는 매매 중개를 업(業)으로 하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«양곡가공업자» : LegalTerm .grain :=
  ⟨"양곡가공업자", "제2조제5호", "“양곡가공업자”란 양곡을 원료로 하여 가공하는 것을 업으로 하는 자로서 제19조제1항에 따라 신고한 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«양곡증권» : LegalTerm .grain :=
  ⟨"양곡증권", "제2조제6호", "“양곡증권”이란 1999년 12월 31일 이전에 종전의 「양곡증권법」(법률 제5662호 양곡증권정리기금법 부칙 제2조로 폐지되기 전의 법률을 말한다. 이하 같다)에 따라 양곡증권정리기금의 부담으로 발행된 양곡증권을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«부채» : LegalTerm .grain :=
  ⟨"부채", "제2조제7호", "“부채”란 다음 각 목의 것을 말한다.\n가. 양곡증권의 원리금 중 미상환액\n나. 1999년 12월 31일 이전에 종전의 「양곡증권법」에 따른 양곡증권정리기금의 부담으로 도입한 차관양곡의 원리금 중 미상환액\n다. 제25조제2항제2호에 따른 공공자금관리기금으로부터의 예수금의 원리금 중 미상환액"⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«양곡수급관리위원회» : Institution .grain :=
  ⟨"양곡수급관리위원회", "제4조제1항", .required, "양곡의 수급안정을 위한 정책 수립과 시행에 관한 중요 사항을 심의하기 위하여 농림축산식품부에 양곡수급관리위원회(이하 “양곡위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조ㆍ제32조 또는 제34조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 양곡의 수급계획 수립 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 양곡의 수급계획 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제3항. 양곡수급관리위원회 중 ‘15명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조제3항. 양곡수급관리위원회 중 ‘3분의 1 이상’. -/
abbrev ratio4p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제5조의2제2항. 미곡수급관리시스템 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 정부관리양곡의 수급계획 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 정부관리양곡의 수급계획 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조의2. 정부관리양곡의 매입자격 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제9조의2. 정부관리양곡의 매입자격 제한 중 ‘1년 이내’. -/
abbrev bound9s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의4제2항. 정부관리양곡 종합관리시스템 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의5제1항. 정부관리양곡의 할인 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 수입양곡의 관리 등 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제13조의2제4항. 수입이익금의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 가격안정을 위한 양곡의 수급 관리 중 ‘매년’의 주기. -/
abbrev annual16p2 (years : Nat) : Prop :=
  years = 1

/-- 제19조의2제1항. 양곡가공업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제2항. 양곡가공업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의2제3항. 양곡가공업의 승계 중 ‘1개월 이내’. -/
abbrev bound19s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조의2제4항. 양곡가공업의 승계 중 ‘3일 이내’. -/
abbrev bound19s2p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제20조의3제1항. 거짓표시 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의4제2항. 양곡의 혼합 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item9s2 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제21조제1항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항제13호. 영업정지 등 중 ‘6개월 이상’. -/
abbrev bound21p1i13 (months : Nat) : Prop :=
  months ≥ 6

/-- 제21조제2항. 영업정지 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제1항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의3. 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제31조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound31p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조. 벌칙 중 ‘3년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조. 벌칙 중 ‘5배 이하’. -/
abbrev bound32n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제34조. 벌칙 중 ‘1년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제36조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Grain
