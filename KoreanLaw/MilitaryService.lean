import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인의 지위 및 복무에 관한 기본법 -/

namespace KoreanLaw.MilitaryService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군인» : LegalTerm .militaryService :=
  ⟨"군인", "제2조제1호", "\"군인\"이란 현역에 복무하는 장교ㆍ준사관ㆍ부사관 및 병(兵)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지휘관» : LegalTerm .militaryService :=
  ⟨"지휘관", "제2조제2호", "\"지휘관\"이란 중대급 이상의 단위부대의 장, 함선부대의 장 또는 함정, 항공기를 지휘하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«상관» : LegalTerm .militaryService :=
  ⟨"상관", "제2조제3호", "\"상관\"이란 명령복종관계에 있는 사람 사이에서 명령권을 가진 사람으로서 국군통수권자부터 당사자의 바로 위 상급자까지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«명령» : LegalTerm .militaryService :=
  ⟨"명령", "제2조제4호", "\"명령\"이란 상관이 직무상 내리는 지시를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«병영생활» : LegalTerm .militaryService :=
  ⟨"병영생활", "제2조제5호", "\"병영생활\"이란 내무생활, 근무, 교육훈련, 그 밖의 병영을 중심으로 이루어지는 모든 활동을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«내무생활» : LegalTerm .militaryService :=
  ⟨"내무생활", "제2조제6호", "\"내무생활\"이란 영내 거주의무가 있는 군인의 생활관을 중심으로 이루어지는 일상활동을 말한다."⟩

/-- 제8조. 설치 선언. -/
def «설치».«군인복무정책심의위원회» : Institution .militaryService :=
  ⟨"군인복무정책심의위원회", "제8조", .required, "다음 각 호의 사항을 심의하기 위하여 국방부장관 소속으로 군인복무정책심의위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 군인의 기본권 보장에 관한 사항\n2. 군인의 의무에 관한 사항\n3. 기본정책의 수립에 관한 사항\n4. 군인복무와 관련한 법령과 제도의 개선에 관한 사항\n5. 그 밖에 군인복무와 관련하여 위원장이 심의에 부치는 사항"⟩

/-- 제40조제3항. 설치 선언. -/
def «설치».«군인고충심사위원회» : Institution .militaryService :=
  ⟨"군인고충심사위원회", "제40조제3항", .required, "제1항에 따라 청구된 고충을 심사하기 위하여 국방부, 각 군 본부 및 장성급(將星級) 지휘관(장성급 지휘관 직위가 군무원 직위로 전환된 경우를 포함한다. 이하 이 조에서 같다)이 지휘하는 부대에 군인고충심사위원회를 둔다."⟩

/-- 제50조의2제3항. 설치 선언. -/
def «설치».«손실보상심의위원회» : Institution .militaryService :=
  ⟨"손실보상심의위원회", "제50조의2제3항", .required, "제1항에 따른 손실보상신청 사건을 심의하기 위하여 손실보상심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가의 책무. -/
abbrev basicRights (state safeguardsEstablished policiesActivelyPursued : Prop) : Prop :=
  state → safeguardsEstablished ∧ policiesActivelyPursued

/-- 제7조제1항. 군인복무기본정책 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 군인복무기본정책 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제1항. 위원회의 구성 등 중 수치 기준 ‘12명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop := people ≤ 12

/-- 제9조제4항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev items9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 영내대기의 금지 중 각 호의 결합(어느 하나). -/
abbrev items12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 휴가 등의 보장 중 각 호의 결합(어느 하나). -/
abbrev items18p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 다문화 존중 중 수치 기준 ‘1회 이상’. -/
abbrev bound37p2 (times : Nat) : Prop := 1 ≤ times

/-- 제38조제1항. 기본권교육 및 성인지교육등 중 수치 기준 ‘4회 이상’. -/
abbrev bound38p1 (times : Nat) : Prop := 4 ≤ times

/-- 제38조제2항. 기본권교육 및 성인지교육등 중 수치 기준 ‘1회 이상’. -/
abbrev bound38p2 (times : Nat) : Prop := 1 ≤ times

/-- 제38조제6항. 기본권교육 및 성인지교육등 중 수치 기준 ‘2년마다’. -/
abbrev bound38p6 (years : Nat) : Prop := years = 2

/-- 제39조제3항. 의견 건의 중 수치 기준 ‘14일 이내’. -/
abbrev bound39p3 (days : Nat) : Prop := days ≤ 14

/-- 제41조제4항. 전문상담관 중 수치 기준 ‘3일 이내’. -/
abbrev bound41p4 (days : Nat) : Prop := days ≤ 3

/-- 제41조제5항. 전문상담관 중 각 호의 결합(어느 하나). -/
abbrev items41p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 초병의 무기사용 등 중 각 호의 결합(어느 하나). -/
abbrev items48p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev items50s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound52p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제52조제1항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound52p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제52조제2항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound52p2_1 (years : Nat) : Prop := years ≤ 1

/-- 제52조제2항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound52p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.MilitaryService
