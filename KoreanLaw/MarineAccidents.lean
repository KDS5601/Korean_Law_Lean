import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양사고의 조사 및 심판에 관한 법률 -/

namespace KoreanLaw.MarineAccidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양사고» : LegalTerm .marineAccidents :=
  ⟨"해양사고", "제2조제1호", "“해양사고”란 해양 및 내수면(內水面)에서 발생한 다음 각 목의 어느 하나에 해당하는 사고를 말한다.\n가. 선박의 구조ㆍ설비 또는 운용과 관련하여 사람이 사망 또는 실종되거나 부상을 입은 사고\n나. 선박의 운용과 관련하여 선박이나 육상시설ㆍ해상시설이 손상된 사고\n다. 선박이 멸실ㆍ유기되거나 행방불명된 사고\n라. 선박이 충돌ㆍ좌초ㆍ전복ㆍ침몰되거나 선박을 조종할 수 없게 된 사고\n마. 선박의 운용과 관련하여 해양오염 피해가 발생한 사고"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«준해양사고» : LegalTerm .marineAccidents :=
  ⟨"준해양사고", "제2조제1호의2", "“준해양사고”란 선박의 구조ㆍ설비 또는 운용과 관련하여 시정 또는 개선되지 아니하면 선박과 사람의 안전 및 해양환경 등에 위해를 끼칠 수 있는 사태로서 해양수산부령으로 정하는 사고를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박» : LegalTerm .marineAccidents :=
  ⟨"선박", "제2조제2호", "“선박”이란 수상 또는 수중을 항행하거나 항행할 수 있는 구조물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양사고관련자» : LegalTerm .marineAccidents :=
  ⟨"해양사고관련자", "제2조제3호", "“해양사고관련자”란 해양사고의 원인과 관련된 자로서 제39조에 따라 지정된 자를 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«이해관계인» : LegalTerm .marineAccidents :=
  ⟨"이해관계인", "제2조제3호의2", "“이해관계인”이란 해양사고의 원인과 직접 관계가 없는 자로서 해양사고의 심판 또는 재결로 인하여 경제적으로 직접적인 영향을 받는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원격영상심판» : LegalTerm .marineAccidents :=
  ⟨"원격영상심판", "제2조제4호", "“원격영상심판(遠隔映像審判)”이란 해양사고관련자가 해양수산부령으로 정하는 동영상 및 음성을 동시에 송수신하는 장치가 갖추어진 관할 해양안전심판원 외의 원격지 심판정(審判廷) 또는 이와 같은 장치가 갖추어진 시설로서 관할 해양안전심판원이 지정하는 시설에 출석하여 진행하는 심판을 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«해양안전심판원» : Institution .marineAccidents :=
  ⟨"해양안전심판원", "제3조", .required, "해양사고사건을 심판하기 위하여 해양수산부장관 소속으로 해양안전심판원(이하 “심판원”이라 한다)을 둔다."⟩

/-- 제30조의2제1항. 설치 선언. -/
def «설치».«심판변론인협회» : Institution .marineAccidents :=
  ⟨"심판변론인협회", "제30조의2제1항", .optional, "심판변론인은 해양수산부장관의 허가를 받아 심판변론인협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제43조의2제1항. 심판원의 계속 개정 및 집중심리. -/
abbrev trial (dailySessionsPossible dailySessions concentratedHearing : Prop) (days : Nat) : Prop :=
  2 ≤ days ∧ dailySessionsPossible → dailySessions ∧ concentratedHearing

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 해양사고의 원인규명 등 중 ‘2명 이상’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제2항. 징계의 종류와 감면 중 ‘1개월 이상’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제6조제2항. 징계의 종류와 감면 중 ‘1년 이하’. -/
abbrev bound6p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조의2제1항. 징계의 집행유예 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound6s2p1 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제6조의2제1항. 징계의 집행유예 중 ‘3개월 이상 9개월 이하’. -/
abbrev bound6s2p1n2 (months : Nat) : Prop :=
  months ≥ 3 ∧ months ≤ 9

/-- 제6조의4. 집행유예의 실효 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 심판관의 임명 및 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항제1호. 심판관의 임명 및 자격 중 ‘4년 이상’. -/
abbrev bound9s2p2i1 (years : Nat) : Prop :=
  years ≥ 4

/-- 제9조의2제2항제2호. 심판관의 임명 및 자격 중 ‘4년 이상’. -/
abbrev bound9s2p2i2 (years : Nat) : Prop :=
  years ≥ 4

/-- 제9조의2제2항제3호. 심판관의 임명 및 자격 중 ‘3년 이상’. -/
abbrev bound9s2p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조의2제2항제4호. 심판관의 임명 및 자격 중 ‘4년 이상’. -/
abbrev bound9s2p2i4 (years : Nat) : Prop :=
  years ≥ 4

/-- 제9조의2제3항. 심판관의 임명 및 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의2제3항제1호. 심판관의 임명 및 자격 중 ‘3년 이상’. -/
abbrev bound9s2p3i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조의2제3항제2호. 심판관의 임명 및 자격 중 ‘2년 이상’. -/
abbrev bound9s2p3i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제9조의2제3항제3호. 심판관의 임명 및 자격 중 ‘3년 이상’. -/
abbrev bound9s2p3i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조의2제3항제4호. 심판관의 임명 및 자격 중 ‘3년 이상’. -/
abbrev bound9s2p3i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조의2제3항제5호. 심판관의 임명 및 자격 중 ‘3년 이상’. -/
abbrev bound9s2p3i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조제4항. 비상임심판관 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항. 심판관ㆍ비상임심판관의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제2항. 심판관ㆍ비상임심판관의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제1항. 조사관의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제1항제2호. 조사관의 자격 중 ‘1년 이상’. -/
abbrev bound16s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조의2제1항제3호. 조사관의 자격 중 ‘4년 이상’. -/
abbrev bound16s2p1i3 (years : Nat) : Prop :=
  years ≥ 4

/-- 제18조의3제1항. 특별조사부의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의3제2항. 특별조사부의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의3제2항. 특별조사부의 구성 중 ‘10명 이내’. -/
abbrev bound18s3p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제18조의3제3항. 특별조사부의 구성 중 ‘10일 이내’. -/
abbrev bound18s3p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조제2항. 심판부의 구성 및 의결 중 ‘5명 이상’. -/
abbrev bound22p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제22조의2제1항. 특별심판부의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제4항. 심판변론인의 선임 중 ‘2명 이상’. -/
abbrev bound27p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제28조제1항. 심판변론인의 자격과 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항제3호. 심판변론인의 자격과 등록 중 ‘5년 이상’. -/
abbrev bound28p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제28조의2. 심판변론인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2. 심판변론인의 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 국선 심판변론인의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항제2호. 국선 심판변론인의 선정 중 ‘70세 이상’. -/
abbrev bound30p1i2 (age : Nat) : Prop :=
  age ≥ 70

/-- 제35조제3항. 증거보전 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제2항. 조사관의 권한 중 ‘72시간 이내’. -/
abbrev bound37p2 (hours : Nat) : Prop :=
  hours ≤ 72

/-- 제38조의2제1항. 약식심판의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 심판기일의 지정 및 변경 중 ‘1회 이상’. -/
abbrev bound43p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제43조의2제1항. 집중심리 중 ‘2일 이상’. -/
abbrev bound43s2p1 (days : Nat) : Prop :=
  days ≥ 2

/-- 제43조의2제2항. 집중심리 중 ‘10일 이내’. -/
abbrev bound43s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제44조의2제2항. 이해관계인의 심판참여 중 ‘2회 이상’. -/
abbrev bound44s2p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제56조. 재결서의 송달 중 ‘10일 이내’. -/
abbrev bound56 (days : Nat) : Prop :=
  days ≤ 10

/-- 제59조제1항. 제2심의 청구기간 중 ‘14일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제59조제2항. 제2심의 청구기간 중 ‘14일 이내’. -/
abbrev bound59p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제68조제3항. 이의신청의 절차 중 ‘3일 이내’. -/
abbrev bound68p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제74조제2항. 관할과 제소기간 및 그 제한 중 ‘30일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제81조의2. 징계의 실효 중 ‘5년 이상’. -/
abbrev bound81s2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제84조제1항. 재결 등의 이행 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem88s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조. 벌칙 중 ‘1년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 1

/-- 제89조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제90조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제90조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount90p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.MarineAccidents
