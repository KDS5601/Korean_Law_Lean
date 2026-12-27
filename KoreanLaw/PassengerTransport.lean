import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여객자동차 운수사업법 -/

namespace KoreanLaw.PassengerTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .passengerTransport :=
  ⟨"자동차", "제2조제1호", "“자동차”란 「자동차관리법」 제3조에 따른 승용자동차, 승합자동차 및 특수자동차(「자동차관리법」 제29조제3항에 따른 캠핑용자동차를 말하며, 제4호에 따른 자동차대여사업에 한정한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«여객자동차 운수사업» : LegalTerm .passengerTransport :=
  ⟨"여객자동차 운수사업", "제2조제2호", "“여객자동차 운수사업”이란 여객자동차운송사업, 자동차대여사업, 여객자동차터미널사업 및 여객자동차운송플랫폼사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«여객자동차운송사업» : LegalTerm .passengerTransport :=
  ⟨"여객자동차운송사업", "제2조제3호", "“여객자동차운송사업”이란 다른 사람의 수요에 응하여 자동차를 사용하여 유상(有償)으로 여객을 운송하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자동차대여사업» : LegalTerm .passengerTransport :=
  ⟨"자동차대여사업", "제2조제4호", "“자동차대여사업”이란 다른 사람의 수요에 응하여 유상으로 자동차를 대여(貸與)하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«여객자동차터미널» : LegalTerm .passengerTransport :=
  ⟨"여객자동차터미널", "제2조제5호", "“여객자동차터미널”이란 다음 각 목의 어느 하나에 해당하는 장소가 아닌 곳으로서 승합자동차를 정류(停留)시키거나 여객을 승하차(乘下車)시키기 위하여 제36조에 따라 설치된 시설과 장소를 말하며, 그 종류는 국토교통부령으로 정한다.\n가. 도로의 노면(路面)\n나. 그 밖에 일반교통에 사용되는 장소"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«여객자동차터미널사업» : LegalTerm .passengerTransport :=
  ⟨"여객자동차터미널사업", "제2조제6호", "“여객자동차터미널사업”이란 여객자동차터미널을 여객자동차운송사업에 사용하게 하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«여객자동차운송플랫폼사업» : LegalTerm .passengerTransport :=
  ⟨"여객자동차운송플랫폼사업", "제2조제7호", "“여객자동차운송플랫폼사업”이란 여객의 운송과 관련한 다른 사람의 수요에 응하여 이동통신단말장치, 인터넷 홈페이지 등에서 사용되는 응용프로그램(이하 “운송플랫폼”이라 한다)을 제공하는 사업을 말한다."⟩

/-- 제5조의3제2항. 설치 선언. -/
def «설치».«수급조절위원회» : Institution .passengerTransport :=
  ⟨"수급조절위원회", "제5조의3제2항", .required, "국토교통부장관은 제1항에 따른 수급계획을 심의하기 위하여 여객자동차운송사업 수급조절위원회(이하 이 조에서 “수급조절위원회”라 한다)를 둔다. 이 경우 수급조절위원회의 구성 및 운영, 그 밖에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제49조의4제1항. 설치 선언. -/
def «설치».«플랫폼운송사업심의위원회» : Institution .passengerTransport :=
  ⟨"플랫폼운송사업심의위원회", "제49조의4제1항", .required, "플랫폼운송사업 허가에 관한 사항을 심의하기 위하여 국토교통부장관 소속으로 플랫폼운송사업심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제61조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .passengerTransport :=
  ⟨"공제조합", "제61조제1항", .optional, "여객자동차 운수사업자(터미널사업자는 제외한다. 이하 이 조에서 같다)는 상호 간의 협동조직을 통하여 조합원이 자주적인 경제 활동을 영위할 수 있도록 지원하고 조합원의 자동차 사고로 생긴 손해를 배상(賠償)하기 위하여 대통령령으로 정하는 바에 따라 국토교통부장관의 인가를 받아 업종별로 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

/-- 제63조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .passengerTransport :=
  ⟨"운영위원회", "제63조제1항", .required, "공제조합은 제64조에 따른 공제사업에 관한 사항을 심의ㆍ의결하고 그 업무집행을 감독하기 위하여 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제6항. 노선 운송사업자의 동반 어린이 1명 무임 운송과 별도 좌석 요청 시 유상 운송 허용. -/
abbrev childFare (oneAccompanied separateSeatRequested carriedFree mayCharge : Prop) (age : Nat) :
    Prop :=
  (oneAccompanied ∧ age < 6 ∧ ¬separateSeatRequested → carriedFree) ∧ (oneAccompanied ∧ age
    < 6 ∧ separateSeatRequested → mayCharge)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제3항. 면허 등의 기준 중 ‘5년마다’. -/
abbrev cycle5p3 (years : Nat) : Prop :=
  years = 5

/-- 제5조의2제2항. 노선의 타당성 평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제6항. 운임ㆍ요금의 신고 등 중 ‘6세 미만’. -/
abbrev bound8p6 (age : Nat) : Prop :=
  age < 6

/-- 제10조제5항. 사업계획의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제7항. 사업의 양도ㆍ양수 등 중 ‘20일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 20

/-- 제15조제1항. 여객자동차운송사업의 상속 중 ‘90일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제15조제1항. 여객자동차운송사업의 상속 중 ‘90일 이상 180일 이하’. -/
abbrev bound15p1n2 (days : Nat) : Prop :=
  days ≥ 90 ∧ days ≤ 180

/-- 제19조제1항. 사고 시의 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 사고 시의 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의3제4항. 장거리 필수노선의 지정 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제6항. 운송사업자의 준수 사항 중 ‘6세 미만’. -/
abbrev bound21p6 (age : Nat) : Prop :=
  age < 6

/-- 제22조제1항제1호. 운수종사자 등의 현황 통보 중 ‘7일 이내’. -/
abbrev bound22p1i1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제3항. 여객자동차운송사업의 운전업무 종사자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제4항. 여객자동차운송사업의 운전업무 종사자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 운수종사자의 준수 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item5 item6 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제27조의3제4항. 영상기록장치의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2제2항. 자동차대여사업자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제2항. 자동차대여사업자의 준수사항 중 ‘5명 이상’. -/
abbrev bound34s2p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제34조의3제2항. 운전자격확인시스템 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의5제1호. 제3자의 운전 방지의무 중 ‘5명 이상’. -/
abbrev bound34s5i1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제41조제2항. 시설 사용료 중 ‘30일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제47조제4항. 다른 법률과의 관계 중 ‘15일 이내’. -/
abbrev bound47p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조의3제7항. 여객자동차플랫폼운송사업의 허가 등 중 ‘5일 이내’. -/
abbrev bound49s3p7 (days : Nat) : Prop :=
  days ≤ 5

/-- 제49조의4제2항. 플랫폼운송사업심의위원회 중 ‘10명 이내’. -/
abbrev bound49s4p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제49조의5제5항. 기여금의 납부 등 중 ‘6개월 이내’. -/
abbrev bound49s5p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조의8제1항. 플랫폼운수종사자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s8p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제49조의15제1항. 플랫폼가맹사업의 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s15p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제49조의15제1항. 플랫폼가맹사업의 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound49s15p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조의15제1항제5호. 플랫폼가맹사업의 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound49s15p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조의15제1항제7호. 플랫폼가맹사업의 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound49s15p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조제1항. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제50조제2항. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조제5항. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제8항. 재정 지원 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation50p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조의2. 유가보조금의 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조의3. 천연가스 연료보조금의 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조의4제1항. 수소 연료보조금의 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제4항. 조합의 설립 중 ‘5분의 1 이상’. -/
abbrev ratio53p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제53조제4항. 조합의 설립 중 ‘2분의 1 이상’. -/
abbrev ratio53p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제53조제5항. 조합의 설립 중 ‘14일 이내’. -/
abbrev bound53p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제62조제1항. 공제조합의 설립인가 절차 등 중 ‘200명 이상’. -/
abbrev bound62p1 (people : Nat) : Prop :=
  people ≥ 200

/-- 제62조제1항. 공제조합의 설립인가 절차 등 중 ‘10분의 1 이상’. -/
abbrev ratio62p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제63조제2항. 공제조합의 운영위원회 중 ‘25명 이내’. -/
abbrev bound63p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제63조제2항. 공제조합의 운영위원회 중 ‘35명 이내’. -/
abbrev bound63p2n2 (people : Nat) : Prop :=
  people ≤ 35

/-- 제63조의2제1항. 운영위원회 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제67조. 공제조합 임직원에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제81조제2항. 자가용 자동차의 유상운송 금지 중 ‘10일 이내’. -/
abbrev bound81p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제83조제1항. 자가용자동차 사용의 제한 또는 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제1항. 자가용자동차 사용의 제한 또는 금지 중 ‘6개월 이내’. -/
abbrev bound83p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제84조제2항제2호. 자동차의 차령 제한 등 중 ‘6년 이내’. -/
abbrev bound84p2i2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제84조제2항제2호. 자동차의 차령 제한 등 중 ‘8년 이내’. -/
abbrev bound84p2i2n2 (years : Nat) : Prop :=
  years ≤ 8

/-- 제85조제1항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound85p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조제1항제8호. 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound85p1i8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조제1항제8호. 면허취소 등 중 ‘60일 이내’. -/
abbrev bound85p1i8n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제85조제1항제10호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound85p1i10 (times : Nat) : Prop :=
  times ≥ 3

/-- 제85조제1항제10호. 면허취소 등 중 ‘6세 미만’. -/
abbrev bound85p1i10n2 (age : Nat) : Prop :=
  age < 6

/-- 제85조제1항제17호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound85p1i17 (times : Nat) : Prop :=
  times ≥ 3

/-- 제85조제1항제19호. 면허취소 등 중 ‘1년 이내’. -/
abbrev bound85p1i19 (years : Nat) : Prop :=
  years ≤ 1

/-- 제85조제1항제19호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound85p1i19n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제85조제1항제33호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound85p1i33 (times : Nat) : Prop :=
  times ≥ 3

/-- 제85조제4항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제1항. 운수종사자의 자격 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제87조제1항. 운수종사자의 자격 취소 등 중 ‘6개월 이내’. -/
abbrev bound87p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조제1항제5호. 운수종사자의 자격 취소 등 중 ‘1년 이내’. -/
abbrev bound87p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제87조제1항제5호. 운수종사자의 자격 취소 등 중 ‘3회 이상’. -/
abbrev bound87p1i5n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제88조제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount88p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제89조제1항. 자동차의 사용정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제2항. 자동차의 사용정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조제2항제2호. 자동차의 사용정지 중 ‘10일 이내’. -/
abbrev bound89p2i2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제89조제4항. 자동차의 사용정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle89s2 (years : Nat) : Prop :=
  years = 3

/-- 제90조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem90 (item1 item2 item3 item3s2 item4 item5 item6 item6s2 item6s3 item7 item7s2 item7s3 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10

/-- 제90조. 벌칙 중 ‘2년 이하’. -/
abbrev bound90 (years : Nat) : Prop :=
  years ≤ 2

/-- 제90조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount90 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제91조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem91 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제91조. 벌칙 중 ‘1년 이하’. -/
abbrev bound91 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount91 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제92조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item2 item3 item4 item5 item6 item8 item9 item10 item10s2 item10s3 item13 item14 item15 item16 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제92조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount92 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제93조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare93 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제94조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4 ∨ item5

/-- 제94조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제94조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제94조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount94p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제94조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p3 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제94조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount94p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제94조제4항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount94p4 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.PassengerTransport
