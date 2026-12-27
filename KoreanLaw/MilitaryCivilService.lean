import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군무원인사법 -/

namespace KoreanLaw.MilitaryCivilService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제1항. 설치 선언. -/
def «설치».«군무원인사위원회» : Institution .militaryCivilService :=
  ⟨"군무원인사위원회", "제5조제1항", .required, "군무원인사제도의 개선과 공정한 인사관리 등 인사에 관한 사항을 심의하기 위하여 다음 각 호의 기관 또는 부대에 군무원인사위원회(이하 “인사위원회”라 한다)를 둔다.\n1. 국방부\n2. 제6조제2항 각 호 외의 부분 단서 또는 제13조제1항 단서에 따라 임용권이나 보직권이 위임된 경우에는 그 위임받은 사람을 장으로 하는 기관 또는 부대"⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«군무원인사소청심사위원회» : Institution .militaryCivilService :=
  ⟨"군무원인사소청심사위원회", "제35조제1항", .required, "제34조에 따른 인사소청 청구를 심사하기 위하여 국방부에 군무원인사소청심사위원회를 둔다."⟩

/-- 제36조제3항. 설치 선언. -/
def «설치».«군무원고충심사위원회» : Institution .militaryCivilService :=
  ⟨"군무원고충심사위원회", "제36조제3항", .required, "제1항에 따른 청구를 받은 고충을 심사하기 위하여 국방부, 육군ㆍ해군ㆍ공군 본부(해병대의 경우 해병대사령부를 말한다), 국방부 직할부대ㆍ기관 및 장성급 지휘관(장성급 지휘관 직위가 군무원 직위로 전환된 경우를 포함한다. 이하 이 조에서 같다)이 지휘하는 부대ㆍ기관에 군무원고충심사위원회를 둔다."⟩

/-- 제39조의2제1항. 설치 선언. -/
def «설치».«군무원징계위원회» : Institution .militaryCivilService :=
  ⟨"군무원징계위원회", "제39조의2제1항", .required, "군무원의 징계 및 징계부가금 부과사건을 심의하기 위하여 제38조제1항에 따른 징계권자의 부대 또는 기관에 군무원징계위원회(이하 “징계위원회”라 한다)를 둔다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«군무원항고심사위원회» : Institution .militaryCivilService :=
  ⟨"군무원항고심사위원회", "제43조제1항", .qualified, "군무원의 징계처분등에 대한 항고를 심사하기 위하여 장성급 장교가 지휘하는 징계권자의 차상급 부대 또는 기관에 군무원항고심사위원회를 둔다. 다만, 국방부장관이 징계권자인 경우와 제42조제2항에 따라 국방부장관에게 항고한 경우에 이를 심사하기 위한 군무원항고심사위원회는 국방부에 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제40조제3항. 징계의결 요구일부터 심의·의결 기한과 연장 요건. -/
abbrev decisionTime (days extra : Nat) (unavoidable approved : Prop) : Prop :=
  days ≤ 30 + extra ∧ extra ≤ 30 ∧ (0 < extra → unavoidable ∧ approved)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 신규 채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제7조제2항제1호. 신규 채용 중 ‘3년 이내’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항제5호. 신규 채용 중 ‘3년 이내’. -/
abbrev bound7p2i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항제6호. 신규 채용 중 ‘2년 이상’. -/
abbrev bound7p2i6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제10조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 휴직자ㆍ장기파견자 등의 결원 보충 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항제1호. 휴직자ㆍ장기파견자 등의 결원 보충 중 ‘6개월 이상’. -/
abbrev bound14p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제1항제2호. 휴직자ㆍ장기파견자 등의 결원 보충 중 ‘6개월 이상’. -/
abbrev bound14p1i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제1항제3호. 휴직자ㆍ장기파견자 등의 결원 보충 중 ‘6개월 이상’. -/
abbrev bound14p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제1항제4호. 휴직자ㆍ장기파견자 등의 결원 보충 중 ‘1년 이내’. -/
abbrev bound14p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제3항. 휴직자ㆍ장기파견자 등의 결원 보충 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 직권 면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 직위해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 직위해제 중 ‘3개월 이내’. -/
abbrev bound29p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 강임 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2제1항. 의원면직의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의2제2항. 의원면직의 제한 중 ‘10일 이내’. -/
abbrev bound33s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제37조. 징계사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조의2제1항. 징계부가금 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제3항. 징계의 종류와 효력 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound39p3 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제39조제4항. 징계의 종류와 효력 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound39p4 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제39조의2제2항. 군무원징계위원회 중 ‘5명 이상’. -/
abbrev bound39s2p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제40조제3항. 징계의 절차 등 중 ‘30일 이내’. -/
abbrev bound40p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제4항. 징계의 절차 등 중 ‘15일 이내’. -/
abbrev bound40p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제41조제2항. 징계 및 징계부가금 부과 사유의 시효 중 ‘3개월 미만’. -/
abbrev bound41p2 (months : Nat) : Prop :=
  months < 3

/-- 제41조제2항. 징계 및 징계부가금 부과 사유의 시효 중 ‘3개월 이내’. -/
abbrev bound41p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제41조제3항. 징계 및 징계부가금 부과 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound41p3 (months : Nat) : Prop :=
  months < 1

/-- 제42조제1항. 항고 중 ‘30일 이내’. -/
abbrev bound42p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제2항. 항고 중 ‘30일 이내’. -/
abbrev bound42p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제2항. 군무원항고심사위원회 중 ‘5명 이상’. -/
abbrev bound43p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제43조제2항. 군무원항고심사위원회 중 ‘2명 이상’. -/
abbrev bound43p2n2 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.MilitaryCivilService
