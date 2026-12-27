import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신라왕경 핵심유적 복원ㆍ정비에 관한 특별법 -/

namespace KoreanLaw.SillaCapital

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«신라왕경» : LegalTerm .sillaCapital :=
  ⟨"신라왕경", "제2조제1호", "“신라왕경”이란 신라 및 통일신라 시기의 수도를 일컫는 말로서 주로 왕이 거주하고 정치하던 경주 및 그 인근 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신라왕경 핵심유적» : LegalTerm .sillaCapital :=
  ⟨"신라왕경 핵심유적", "제2조제2호", "“신라왕경 핵심유적”이란 신라왕궁[이하 “월성(月城)”이라 한다], 황룡사(皇龍寺), 동궁(東宮)과 월지(月池), 첨성대(瞻星臺) 등 신라왕경 내의 대통령령으로 정하는 유적을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 경주시장의 전년도 추진실적 평가와 다음 연도 계획 반영. -/
abbrev evaluation (previousPlanEvaluated reflectedInNextPlan : Prop) : Prop :=
  previousPlanEvaluated ∧ reflectedInNextPlan

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 신라왕경 핵심유적 복원ㆍ정비 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 신라왕경 핵심유적 복원ㆍ정비 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual9 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.SillaCapital
