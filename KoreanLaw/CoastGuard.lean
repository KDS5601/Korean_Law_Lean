import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양경찰법 -/

namespace KoreanLaw.CoastGuard

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제1항. 설치 선언. -/
def «설치».«해양경찰위원회» : Institution .coastGuard :=
  ⟨"해양경찰위원회", "제5조제1항", .required, "해양경찰행정에 관하여 다음 각 호의 사항을 심의ㆍ의결하기 위하여 해양수산부에 해양경찰위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 해양경찰청 소관 법령 또는 행정규칙의 제정ㆍ개정ㆍ폐지, 소관 법령에 따른 기본계획ㆍ관리계획 등의 수립 및 이와 관련된 사항\n2. 인권보호와 부패방지 및 청렴도 향상에 관한 주요 정책사항\n3. 해양경찰청 소속 공무원의 채용ㆍ승진 등 인사운영 기준과 교육 및 복지증진에 관한 사항\n4. 해양경찰장비ㆍ시설의 도입ㆍ운영에 관한 사항\n5. 그 밖에 주요 정책과 제도 개선 및 업무발전에 관하여 필요하다고 인정되어 위원회 의결로 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 해양경찰위원회 위원의 임기와 연임 금지. 보궐위원은 전임자의 잔여기간만 맡는다. -/
abbrev memberTerm (replacement : Bool) (months remainingMonths renewals : Nat) : Prop :=
  renewals = 0 ∧ months = (if replacement then remainingMonths else 36)

/-- 제8조제2항. 재의요구 수령일부터 소집 및 재의결 기한. -/
abbrev reconsider (convened votedAgain : Prop) (days : Nat) : Prop :=
  convened ∧ votedAgain ∧ days ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 해양경찰의 날 중 ‘매년’의 주기. -/
abbrev annual4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 위원회의 구성 및 위원의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 재의요구 중 ‘10일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제2항. 재의요구 중 ‘7일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제10조제2항. 위원회의 운영 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes10p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제12조. 해양경찰청장 임명자격 중 ‘15년 이상’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≥ 15

/-- 제15조의2제2항제2호. 수사의 지휘ㆍ감독 중 ‘10년 이상’. -/
abbrev bound15s2p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제15조의2제2항제3호. 수사의 지휘ㆍ감독 중 ‘10년 이상’. -/
abbrev bound15s2p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제15조의2제2항제4호. 수사의 지휘ㆍ감독 중 ‘10년 이상’. -/
abbrev bound15s2p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제15조의2제2항제5호. 수사의 지휘ㆍ감독 중 ‘15년 이상’. -/
abbrev bound15s2p2i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제15조의2제3항. 수사의 지휘ㆍ감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제2항. 연구개발의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

end KoreanLaw.CoastGuard
