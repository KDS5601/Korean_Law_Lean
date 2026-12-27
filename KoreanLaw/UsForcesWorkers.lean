import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주한미군 소속 한국인 근로자의 지원을 위한 특별법 -/

namespace KoreanLaw.UsForcesWorkers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«주한미군 소속 한국인 근로자» : LegalTerm .usForcesWorkers :=
  ⟨"주한미군 소속 한국인 근로자", "제2조", "이 법에서 “주한미군 소속 한국인 근로자”란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 「대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국군대의 지위에 관한 협정」에 따라 고용한 대한민국 국적의 근로자\n2. 「대한민국과 미합중국간의 한국노무단의 지위에 관한 협정」 제1조에 따른 고용원"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 국방부장관의 이의신청 결정과 지체 없는 결과 통지 및 부득이한 연장 사유 서면 통지. -/
abbrev decision (unavoidable reasonsInWriting decided promptlyInWriting : Prop) (daysFromReceipt
    extraDays : Nat) : Prop :=
  decided ∧ promptlyInWriting ∧ daysFromReceipt ≤ 7 + extraDays ∧ (extraDays > 0 →
    unavoidable ∧ extraDays ≤ 7 ∧ reasonsInWriting)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 지원금의 결정 중 ‘30일 이내’. -/
abbrev bound5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제1항. 결정서의 송달 중 ‘7일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제1항. 지원금 지급 결정에 대한 이의신청 중 ‘7일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제2항. 지원금 지급 결정에 대한 이의신청 중 ‘7일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제2항. 지원금 지급 결정에 대한 이의신청 중 ‘7일 이내’. -/
abbrev bound7p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제2항. 지원금 지급 결정에 대한 이의신청 중 ‘7일 이내’. -/
abbrev bound7p2n3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제1항. 지원금의 환수 및 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.UsForcesWorkers
