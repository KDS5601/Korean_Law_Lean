import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교통사고처리 특례법 -/

namespace KoreanLaw.TrafficAccidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«차» : LegalTerm .trafficAccidents :=
  ⟨"차", "제2조제1호", "\"차\"란 「도로교통법」 제2조제17호가목에 따른 차(車)와 「건설기계관리법」 제2조제1항제1호에 따른 건설기계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교통사고» : LegalTerm .trafficAccidents :=
  ⟨"교통사고", "제2조제2호", "\"교통사고\"란 차의 교통으로 인하여 사람을 사상(死傷)하거나 물건을 손괴(損壞)하는 것을 말한다."⟩

/-- 제4조제2항. 정의 선언. -/
def «정의».«보험 또는 공제» : LegalTerm .trafficAccidents :=
  ⟨"보험 또는 공제", "제4조제2항", "제1항에서 \"보험 또는 공제\"란 교통사고의 경우 「보험업법」에 따른 보험회사나 「여객자동차 운수사업법」 또는 「화물자동차 운수사업법」에 따른 공제조합 또는 공제사업자가 인가된 보험약관 또는 승인된 공제약관에 따라 피보험자와 피해자 간 또는 공제조합원과 피해자 간의 손해배상에 관한 합의 여부와 상관없이 피보험자나 공제조합원을 갈음하여 피해자의 치료비에 관하여는 통상비용의 전액을, 그 밖의 손해에 관하여는 보험약관이나 공제약관으로 정한 지급기준금액을 대통령령으로 정하는 바에 따라 우선 지급하되, 종국적으로는 확정판결이나 그 밖에 이에 준하는 집행권원(執行權原)상 피보험자 또는 공제조합원의 교통사고로 인한 손해배상금 전액을 보상하는 보험 또는 공제를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 보험ㆍ공제 가입에 따른 공소제기 제한. 제3조제2항 단서, 중상해, 지급의무 소멸 예외. -/
abbrev prosecutionBar (coveredOffense insuredOrMutual articleThreeException seriousInjury
    paymentDutyLost : Prop) : Prop :=
  coveredOffense ∧ insuredOrMutual ∧
    ¬(articleThreeException ∨ seriousInjury ∨ paymentDutyLost)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 처벌의 특례 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 처벌의 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제5조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount5p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제5조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount5p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제6조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare6 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TrafficAccidents
