import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교도작업의 운영 및 특별회계에 관한 법률 -/

namespace KoreanLaw.PrisonWork

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교도작업» : LegalTerm .prisonWork :=
  ⟨"교도작업", "제2조제1호", "\"교도작업\"이란 교정시설의 수용자에게 부과하는 작업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .prisonWork :=
  ⟨"공공기관", "제2조제2호", "\"공공기관\"이란 「공공기관의 운영에 관한 법률」 제4조부터 제6조까지의 규정에 따라 지정ㆍ고시된 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 제4조 공고 물품이 필요한 기관의 공고 제품 우선구매. -/
abbrev priorityPurchase (state localGov publicBody needed listed priority : Prop) : Prop :=
  (state ∨ localGov ∨ publicBody) ∧ needed ∧ listed → priority

end KoreanLaw.PrisonWork
