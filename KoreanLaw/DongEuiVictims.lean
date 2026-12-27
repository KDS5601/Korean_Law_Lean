import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동의대 사건 희생자의 명예회복 및 보상에 관한 법률 -/

namespace KoreanLaw.DongEuiVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동의대 사건» : LegalTerm .dongEuiVictims :=
  ⟨"동의대 사건", "제2조제1호", "“동의대 사건”이란 1989년 5월 3일 부산 동의대학교에 감금된 전투경찰순경을 구출하는 과정에서 농성학생들의 화염병 투척으로 경찰관 및 전투경찰순경 7명이 사망하고, 10명이 부상을 당한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .dongEuiVictims :=
  ⟨"희생자", "제2조제2호", "“희생자”란 1989년 5월 3일 동의대 사건 당시 감금된 전투경찰순경에 대한 구출임무를 수행하다 사망하거나 부상하여 이 법에 따라 보상대상자로 결정된 경찰관 및 전투경찰순경을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .dongEuiVictims :=
  ⟨"유족", "제2조제3호", "“유족”이란 동의대 사건으로 사망한 경찰관 및 전투경찰순경의 「민법」상 재산상속인을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«동의대 사건 희생자 명예회복 및 보상심의위원회» : Institution .dongEuiVictims :=
  ⟨"동의대 사건 희생자 명예회복 및 보상심의위원회", "제3조제1항", .required, "이 법에 따른 희생자 명예회복 및 보상 등을 심의하고 지원하기 위하여 국무총리 소속으로 동의대 사건 희생자 명예회복 및 보상심의위원회(이하 “명예회복위원회”라 한다)를 둔다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«동의대 사건 희생자 명예회복 및 보상실무위원회» : Institution .dongEuiVictims :=
  ⟨"동의대 사건 희생자 명예회복 및 보상실무위원회", "제4조제1항", .required, "제3조에 따라 설치된 명예회복위원회의 의결사항을 실행하고 명예회복위원회에서 위임받은 사항을 처리하기 위하여 경찰청에 동의대 사건 희생자 명예회복 및 보상실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 보상금 지급 소송의 명예회복위원회 지급·기각 결정 전치와 신청 후 90일 경과 예외. -/
abbrev suit (filed grant refusal applied : Prop) (daysFromClaim : Nat) : Prop :=
  filed → grant ∨ refusal ∨ (applied ∧ daysFromClaim ≥ 90)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 동의대 사건 희생자 명예회복 및 보상심의위원회 중 ‘10명 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제4조제3항. 동의대 사건 희생자 명예회복 및 보상실무위원회 중 ‘10명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제8조. 보상금의 심의와 결정 중 ‘90일 이내’. -/
abbrev bound8 (days : Nat) : Prop :=
  days ≤ 90

/-- 제9조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 보상금에 대한 재심의 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 보상금에 대한 재심의 중 ‘60일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제12조제2항. 비용부담 및 지급절차 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 결정전치주의 중 ‘60일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제16조제1항. 보상금의 환수 및 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.DongEuiVictims
