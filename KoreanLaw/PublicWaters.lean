import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공유수면 관리 및 매립에 관한 법률 -/

namespace KoreanLaw.PublicWaters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공유수면» : LegalTerm .publicWaters :=
  ⟨"공유수면", "제2조제1호", "“공유수면”이란 다음 각 목의 것을 말한다.\n가. 바다: 「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 「배타적 경제수역 및 대륙붕에 관한 법률」에 따른 배타적 경제수역 외측 한계까지의 사이\n나. 바닷가: 「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 지적공부(地籍公簿)에 등록된 지역까지의 사이\n다. 하천ㆍ호소(湖沼)ㆍ구거(溝渠), 그 밖에 공공용으로 사용되는 수면 또는 수류(水流)로서 국유인 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«포락지» : LegalTerm .publicWaters :=
  ⟨"포락지", "제2조제2호", "“포락지”란 지적공부에 등록된 토지가 물에 침식되어 수면 밑으로 잠긴 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«간석지» : LegalTerm .publicWaters :=
  ⟨"간석지", "제2조제3호", "“간석지”란 만조수위선(滿潮水位線)과 간조수위선(干潮水位線) 사이를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공유수면매립» : LegalTerm .publicWaters :=
  ⟨"공유수면매립", "제2조제4호", "“공유수면매립”이란 공유수면에 흙, 모래, 돌, 그 밖의 물건을 인위적으로 채워 넣어 토지를 조성하는 것(간척을 포함한다)을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제1항. 공유수면매립 기본계획의 수립. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제2항. 적용배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항. 적용배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제2항. 공유수면의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 방치된 선박 등의 제거 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 방치된 선박 등의 제거 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제6항. 방치된 선박 등의 제거 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 공유수면의 점용ㆍ사용허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제9조. 점용ㆍ사용허가 사항의 변경신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 공유수면 점용료ㆍ사용료의 징수 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 공유수면 점용료ㆍ사용료의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제5항. 공유수면 점용료ㆍ사용료의 징수 중 ‘100분의 50 이상’. -/
abbrev ratio13p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제13조제5항. 공유수면 점용료ㆍ사용료의 징수 중 ‘100분의 50 미만’. -/
abbrev ratio13p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제14조. 점용료ㆍ사용료의 조정 중 ‘2년 이상’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조. 점용료ㆍ사용료의 조정 중 ‘100분의 10 이상’. -/
abbrev ratio14 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제15조제1항. 변상금의 징수 중 ‘100분의 3 이내’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제16조제3항. 권리ㆍ의무의 이전 등 중 ‘10일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제3항. 점용ㆍ사용 실시계획의 승인 등 중 ‘1년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 점용ㆍ사용 실시계획의 승인 등 중 ‘6개월 이내’. -/
abbrev bound17p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제5항. 점용ㆍ사용 실시계획의 승인 등 중 ‘10일 이내’. -/
abbrev bound17p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조제3항. 준공검사 등 중 ‘10일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제1항. 점용ㆍ사용허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조. 공익을 위한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제5항. 원상회복 등 중 ‘20일 이내’. -/
abbrev bound21p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제21조제6항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 공유수면매립 기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle22p1 (years : Nat) : Prop :=
  years = 10

/-- 제25조제1항. 매립예정지별 매립계획의 해제 등 중 ‘5년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 매립예정지별 매립계획의 해제 등 중 ‘14일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조제2항. 매립기본계획의 고시 등 중 ‘14일 이상’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제26조제2항. 매립기본계획의 고시 등 중 ‘14일 이상’. -/
abbrev bound26p2n2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제27조제1항. 매립기본계획의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 매립기본계획의 변경 등 중 ‘5년마다’. -/
abbrev cycle27p1 (years : Nat) : Prop :=
  years = 5

/-- 제30조제1항. 매립면허의 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 공유수면매립 관련 권리자의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제3항. 공유수면매립실시계획의 승인 중 ‘1년 이내’. -/
abbrev bound38p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제1항. 토지 등에의 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 공유수면매립 권리ㆍ의무의 양도 등 중 ‘10일 이내’. -/
abbrev bound43p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제44조제4항. 매립지의 사용 중 ‘20일 이내’. -/
abbrev bound44p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제47조제1항. 잔여매립지의 매수청구 등 중 ‘1년 이내’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 잔여매립지의 매수청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 매립목적 변경의 제한 중 ‘10년 이내’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 매립목적 변경제한의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 재평가매립지의 소유권 취득 중 ‘1년 이내’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제1항. 매립면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제52조제1항. 매립면허의 취소 등 중 ‘1년 이내’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제1항. 매립면허의 효력 상실 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제3항. 매립면허의 효력 상실 등 중 ‘3개월 이내’. -/
abbrev bound53p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제53조제4항. 매립면허의 효력 상실 등 중 ‘1년 이내’. -/
abbrev bound53p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제1항. 원상회복 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제5항. 원상회복 중 ‘20일 이내’. -/
abbrev bound54p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제54조제8항. 원상회복 중 ‘1년 이내’. -/
abbrev bound54p8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조의2제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조제2항. 공유수면 관리 및 점용ㆍ사용 관련 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 공유수면매립 관련 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제4항. 공유수면의 관리 및 매립에 관한 정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제62조. 벌칙 중 ‘3년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조. 벌칙 중 ‘2년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제64조. 벌칙 중 ‘1년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제66조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PublicWaters
