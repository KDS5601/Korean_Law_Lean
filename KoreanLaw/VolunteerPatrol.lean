import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자율방범대 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.VolunteerPatrol

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자율방범대» : LegalTerm .volunteerPatrol :=
  ⟨"자율방범대", "제2조제1호", "\"자율방범대\"란 범죄예방 등 지역사회 안전을 위하여 지역 주민들이 자발적으로 조직하여 봉사활동을 하는 단체로 제4조에 따라 경찰서장에게 신고한 단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자율방범대원» : LegalTerm .volunteerPatrol :=
  ⟨"자율방범대원", "제2조제2호", "\"자율방범대원\"이란 제4조에 따라 신고한 단체의 구성원 중 경찰서장이 위촉한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자율방범대장» : LegalTerm .volunteerPatrol :=
  ⟨"자율방범대장", "제2조제3호", "\"자율방범대장\"이란 자율방범대원 중 자율방범대를 대표하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 읍·면·동 단위 조직 수와 지역 여건을 고려한 복수 조직. -/
abbrev units (count : Nat) (localConditions : Prop) : Prop :=
  count = 1 ∨ (2 ≤ count ∧ localConditions)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 자율방범대의 날 제정 및 운영 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 자율방범대원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제1항. 금지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VolunteerPatrol
