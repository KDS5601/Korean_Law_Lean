import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 후천성면역결핍증 예방법 -/

namespace KoreanLaw.AidsPrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«감염인» : LegalTerm .aidsPrevention :=
  ⟨"감염인", "제2조제1호", "\"감염인\"이란 인체면역결핍바이러스에 감염된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«후천성면역결핍증환자» : LegalTerm .aidsPrevention :=
  ⟨"후천성면역결핍증환자", "제2조제2호", "\"후천성면역결핍증환자\"란 감염인 중 대통령령으로 정하는 후천성면역결핍증 특유의 임상증상이 나타난 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 의사 또는 의료기관 등의 신고 중 ‘24시간 이내’. -/
abbrev bound5p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제5조제2항. 의사 또는 의료기관 등의 신고 중 ‘24시간 이내’. -/
abbrev bound5p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제5조제3항. 의사 또는 의료기관 등의 신고 중 ‘24시간 이내’. -/
abbrev bound5p3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제7조. 비밀 누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 검진 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항. 검진 중 ‘1개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제8조제3항. 검진 중 ‘72시간 이내’. -/
abbrev bound8p3n2 (hours : Nat) : Prop :=
  hours ≤ 72

/-- 제9조제2항. 혈액ㆍ장기ㆍ조직 등의 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 비용 부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 양벌규정 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.AidsPrevention
