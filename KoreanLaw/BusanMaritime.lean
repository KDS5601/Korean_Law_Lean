import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부산 해양수도 이전기관 지원에 관한 특별법 -/

namespace KoreanLaw.BusanMaritime

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .busanMaritime :=
  ⟨"공공기관", "제2조제1호", "“공공기관”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조제14호의 기관을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이전기관» : LegalTerm .busanMaritime :=
  ⟨"이전기관", "제2조제2호", "“이전기관”이란 공공기관 중 부산 해양수도 조성을 위하여 부산광역시로 이전하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이전기업» : LegalTerm .busanMaritime :=
  ⟨"이전기업", "제2조제3호", "“이전기업”이란 「해양수산발전 기본법」 제3조제3호나목의 산업을 영위하는 기업 중 부산 해양수도 조성을 위하여 부산광역시로 이전하는 기업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 국가와 지자체의 이전지원 예산과 시책 의무. -/
abbrev relocation (budgetSecured policiesAdopted policiesPursued : Prop) : Prop :=
  budgetSecured ∧ policiesAdopted ∧ policiesPursued

end KoreanLaw.BusanMaritime
