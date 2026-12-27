import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 겨레말큰사전남북공동편찬사업회법 -/

namespace KoreanLaw.SharedDictionary

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«겨레말» : LegalTerm .sharedDictionary :=
  ⟨"겨레말", "제2조제1항", "이 법에서 “겨레말”이란 우리 민족이 현재 남한과 북한, 해외에서 일상적으로 사용하고 있는 우리말을 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«겨레말큰사전» : LegalTerm .sharedDictionary :=
  ⟨"겨레말큰사전", "제2조제2항", "이 법에서 “겨레말큰사전”이란 남한과 북한이 공동으로 편찬하기로 합의한 우리말사전을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«남측편찬위원회» : Institution .sharedDictionary :=
  ⟨"남측편찬위원회", "제13조제1항", .required, "겨레말큰사전편찬과 관련한 남ㆍ북한간 협의를 위하여 편찬사업회에 국립국어원 소속 연구원, 언어학자, 문학인 등으로 구성된 남측편찬위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 편찬사업회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제19조제2항. 자료제공의 요청. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘10인 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제7조제4항. 임원 중 ‘3인 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제10조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제13조제2항. 남측편찬위원회 중 ‘11인 이내’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≤ 11

/-- 제18조제1항. 결산보고 중 ‘60일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 임원에 대한 직무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 임원의 해임명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.SharedDictionary
