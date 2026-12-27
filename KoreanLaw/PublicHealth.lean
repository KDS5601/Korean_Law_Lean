import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민건강증진법 -/

namespace KoreanLaw.PublicHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국민건강증진사업» : LegalTerm .publicHealth :=
  ⟨"국민건강증진사업", "제2조제1호", "\"국민건강증진사업\"이라 함은 보건교육, 질병예방, 영양개선, 신체활동장려, 건강관리 및 건강생활의 실천등을 통하여 국민의 건강을 증진시키는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보건교육» : LegalTerm .publicHealth :=
  ⟨"보건교육", "제2조제2호", "\"보건교육\"이라 함은 개인 또는 집단으로 하여금 건강에 유익한 행위를 자발적으로 수행하도록 하는 교육을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«영양개선» : LegalTerm .publicHealth :=
  ⟨"영양개선", "제2조제3호", "\"영양개선\"이라 함은 개인 또는 집단이 균형된 식생활을 통하여 건강을 개선시키는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신체활동장려» : LegalTerm .publicHealth :=
  ⟨"신체활동장려", "제2조제4호", "\"신체활동장려\"란 개인 또는 집단이 일상생활 중 신체의 근육을 활용하여 에너지를 소비하는 모든 활동을 자발적으로 적극 수행하도록 장려하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건강관리» : LegalTerm .publicHealth :=
  ⟨"건강관리", "제2조제5호", "\"건강관리\"란 개인 또는 집단이 건강에 유익한 행위를 지속적으로 수행함으로써 건강한 상태를 유지하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«건강친화제도» : LegalTerm .publicHealth :=
  ⟨"건강친화제도", "제2조제6호", "\"건강친화제도\"란 근로자의 건강증진을 위하여 직장 내 문화 및 환경을 건강친화적으로 조성하고, 근로자가 자신의 건강관리를 적극적으로 수행할 수 있도록 교육, 상담 프로그램 등을 지원하는 것을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«국민건강증진정책심의위원회» : Institution .publicHealth :=
  ⟨"국민건강증진정책심의위원회", "제5조제1항", .required, "국민건강증진에 관한 주요사항을 심의하기 위하여 보건복지부에 국민건강증진정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«건강생활실천협의회» : Institution .publicHealth :=
  ⟨"건강생활실천협의회", "제10조제1항", .required, "시ㆍ도지사 및 시장ㆍ군수ㆍ구청장은 건강생활의 실천운동을 추진하기 위하여 지역사회의 주민ㆍ단체 또는 공공기관이 참여하는 건강생활실천협의회를 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 책임. -/
abbrev health (state localGov publicInterestRaised healthPromoted : Prop) : Prop :=
  (state ∨ localGov) → publicInterestRaised ∧ healthPromoted

/-- 제3조의2제1항. 보건의 날. -/
abbrev annualDay (month day : Nat) : Prop :=
  month = 4 ∧ day = 7

/-- 제4조제1항. 국민건강증진종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound4p1 (years : Nat) : Prop := years = 5

/-- 제4조의2제1항. 실행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears4s2p1 : Nat := 1

/-- 제5조의2제1항. 위원회의 구성과 운영 중 수치 기준 ‘15인 이내’. -/
abbrev bound5s2p1 (people : Nat) : Prop := people ≤ 15

/-- 제6조의4제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev items6s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의3제3항. 절주문화 조성 및 알코올 남용ㆍ의존 관리 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8s3p3 (years : Nat) : Prop := years = 5

/-- 제9조제9항. 금연을 위한 조치 중 각 호의 결합(어느 하나). -/
abbrev items9p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의5제7항. 금연지도원 중 각 호의 결합(어느 하나). -/
abbrev items9s5p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘5일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop := days ≤ 5

/-- 제23조제5항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘10일 이내’. -/
abbrev bound23p5_1 (days : Nat) : Prop := days ≤ 10

/-- 제23조제5항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘30일 이상’. -/
abbrev bound23p5_2 (days : Nat) : Prop := 30 ≤ days

/-- 제31조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound31_1 (years : Nat) : Prop := years ≤ 3

/-- 제31조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound31_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제31조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items31s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조의2. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound31s2_1 (years : Nat) : Prop := years ≤ 1

/-- 제31조의2. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound31s2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제32조. 벌칙 중 수치 기준 ‘100만원 이하’. -/
abbrev bound32 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 100

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items34p1 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound34p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제34조제2항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound34p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제34조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items34p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제3항. 과태료 중 수치 기준 ‘10만원 이하’. -/
abbrev bound34p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 10

end KoreanLaw.PublicHealth
