import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 헌정질서 파괴범죄의 공소시효 등에 관한 특례법 -/

namespace KoreanLaw.ConstitutionalCrimes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«헌정질서 파괴범죄» : LegalTerm .constitutionalCrimes :=
  ⟨"헌정질서 파괴범죄", "제2조", "이 법에서 “헌정질서 파괴범죄”란 「형법」 제2편제1장 내란의 죄, 제2장 외환의 죄와 「군형법」 제2편제1장 반란의 죄, 제2장 이적(利敵)의 죄를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 재정신청의 형사소송법 또는 군사법원법 적용. -/
abbrev application (coveredAdjudicationRequest criminalProcedureApplies militaryCourtActApplies :
    Prop) : Prop :=
  coveredAdjudicationRequest → criminalProcedureApplies ∨ militaryCourtActApplies

end KoreanLaw.ConstitutionalCrimes
