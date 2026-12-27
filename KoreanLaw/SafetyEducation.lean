import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민 안전교육 진흥 기본법 -/

namespace KoreanLaw.SafetyEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«안전교육» : LegalTerm .safetyEducation :=
  ⟨"안전교육", "제2조제1호", "\"안전교육\"이란 국민이 안전에 대한 중요성을 인식하고 각종 재난 및 안전사고 발생 시 이에 효과적으로 대처할 수 있도록 안전에 대한 지식이나 기능을 습득하는 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«안전교육 전문인력» : LegalTerm .safetyEducation :=
  ⟨"안전교육 전문인력", "제2조제2호", "\"안전교육 전문인력\"이란 안전교육이나 이와 관련된 연구를 수행할 수 있는 지식과 능력을 가진 사람으로서 대통령령으로 정하는 자격을 갖춘 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가 등의 책무. -/
abbrev safetyEducation (state localGov policyAdopted implemented necessarySupport : Prop) : Prop :=
  (state ∨ localGov) → policyAdopted ∧ implemented ∧ necessarySupport

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (safetyEducationMatter specialRule thisActApplies : Prop) : Prop :=
  safetyEducationMatter ∧ ¬ specialRule → thisActApplies

/-- 제5조제1항. 안전교육기본계획의 수립 및 시행 중 수치 기준 ‘5년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제5조제2항. 안전교육기본계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev items5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 안전교육 추진실적에 대한 평가 등 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제15조제3항. 안전교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제5항. 안전교육기관의 지정 등 중 수치 기준 ‘1년 이내’. -/
abbrev bound15p5 (years : Nat) : Prop := years ≤ 1

/-- 제16조제2항. 안전교육기관에 대한 지도 등 중 각 호의 결합(어느 하나). -/
abbrev items16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.SafetyEducation
