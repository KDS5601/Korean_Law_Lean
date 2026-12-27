import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국수출입은행법 -/

namespace KoreanLaw.ExportImportBank

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .exportImportBank :=
  ⟨"운영위원회", "제10조제1항", .required, "수출입은행에 운영위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조의2. 정부의 자본금 2분의 1 이상 출자 또는 발행주식 2분의 1 이상 보유를 정한 특별법인에 대한 수출입은행의 출자·보유 허용. -/
abbrev participation (specialAct halfCapitalRequired halfSharesRequired mayInvest mayHold : Prop) :
    Prop :=
  specialAct ∧ (halfCapitalRequired ∨ halfSharesRequired) → mayInvest ∧ mayHold

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 임원 중 ‘5명 이내’. -/
abbrev bound8 (people : Nat) : Prop :=
  people ≤ 5

/-- 제9조의2제4항. 이사회 중 ‘3분의 2 이상’. -/
abbrev ratio9s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제20조의2제1항. 법인에 대한 출자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 결산 중 ‘3개월 이내’. -/
abbrev bound35 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제1호. 이익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio36i1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제40조제1항. 임원의 해임 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조의2. 특별법에 따른 출자에 대한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio41s2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제41조의2. 특별법에 따른 출자에 대한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio41s2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ExportImportBank
