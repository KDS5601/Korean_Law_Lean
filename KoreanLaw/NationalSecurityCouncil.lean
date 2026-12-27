import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가안전보장회의법 -/

namespace KoreanLaw.NationalSecurityCouncil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«상임위원회» : Institution .nationalSecurityCouncil :=
  ⟨"상임위원회", "제7조의2제1항", .required, "회의에서 위임한 사항을 처리하기 위하여 상임위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 의장이 국무총리에게 맡긴 직무대행. -/
abbrev actingChair (entrustedByChair isPrimeMinister : Prop) : Prop :=
  entrustedByChair ∧ isPrimeMinister

end KoreanLaw.NationalSecurityCouncil
