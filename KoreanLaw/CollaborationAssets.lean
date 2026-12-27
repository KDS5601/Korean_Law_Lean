import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 친일반민족행위자 재산의 국가귀속 등에 관한 특별법 -/

namespace KoreanLaw.CollaborationAssets

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재산이 국가에 귀속되는 대상인 친일반민족행위자» : LegalTerm .collaborationAssets :=
  ⟨"재산이 국가에 귀속되는 대상인 친일반민족행위자", "제2조제1호", "“재산이 국가에 귀속되는 대상인 친일반민족행위자(이하 \"친일반민족행위자\"라 한다)”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「일제강점하 반민족행위 진상규명에 관한 특별법」 제2조제6호ㆍ제8호ㆍ제9호의 행위를 한 자(제9호에 따른 참의에는 찬의와 부찬의를 포함한다). 다만, 이에 해당하는 자라 하더라도 후에 독립운동에 적극 참여한 자 등으로 제4조에 따른 친일반민족행위자재산조사위원회가 결정한 자는 예외로 한다.\n나. 「일제강점하 반민족행위 진상규명에 관한 특별법」 제3조에 따른 친일반민족행위진상규명위원회가 결정한 친일반민족행위자 중 일제로부터 작위(爵位)를 받거나 이를 계승한 자. 다만, 이에 해당하는 자라 하더라도 작위를 거부ㆍ반납하거나 후에 독립운동에 적극 참여한 자 등으로 제4조에 따른 친일반민족행위자재산조사위원회가 결정한 자는 예외로 한다.\n다. 「일제강점하 반민족행위 진상규명에 관한 특별법」 제2조에 따른 친일반민족행위를 한 자 중 제4조에 따른 친일반민족행위자재산조사위원회의 결정에 따라 독립운동 또는 항일운동에 참여한 자 및 그 가족을 살상ㆍ처형ㆍ학대 또는 체포하거나 이를 지시 또는 명령한 자 등 친일의 정도가 지극히 중대하다고 인정된 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«친일반민족행위자의 재산» : LegalTerm .collaborationAssets :=
  ⟨"친일반민족행위자의 재산", "제2조제2호", "“친일반민족행위자의 재산(이하 \"친일재산\"이라 한다)”이란 친일반민족행위자가 국권침탈이 시작된 러ㆍ일전쟁 개전 시부터 1945년 8월 15일까지 일본 제국주의에 협력한 대가로 취득하거나 이를 상속받은 재산 또는 친일재산임을 알면서 유증ㆍ증여를 받은 재산을 말한다. 이 경우 러ㆍ일전쟁 개전 시부터 1945년 8월 15일까지 친일반민족행위자가 취득한 재산은 친일행위의 대가로 취득한 재산으로 추정한다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«친일반민족행위자재산조사위원회» : Institution .collaborationAssets :=
  ⟨"친일반민족행위자재산조사위원회", "제4조", .required, "친일재산의 조사 및 처리 등에 관한 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 친일반민족행위자재산조사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«자문위원회» : Institution .collaborationAssets :=
  ⟨"자문위원회", "제15조제1항", .optional, "위원회의 업무수행에 필요한 사항을 자문하기 위하여 위원회에 자문위원회(이하 “자문위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조. 위원회 이외의 자가 친일반민족행위자재산조사위원회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 위원회의 업무 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제2항제1호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제2호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제3호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제4호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제9조제1항. 위원회의 활동기간 중 ‘3년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조제2항. 위원회의 활동기간 중 ‘3분의 2 이상’. -/
abbrev ratio9p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제8항. 조사의 개시 등 중 ‘60일 이내’. -/
abbrev bound20p8 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제9항. 조사의 개시 등 중 ‘30일 이내’. -/
abbrev bound20p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 이의신청 등 불복절차 중 ‘60일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제22조제2항. 이의신청 등 불복절차 중 ‘30일 이내’. -/
abbrev bound22p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 포상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 포상금의 환수 중 ‘30일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CollaborationAssets
