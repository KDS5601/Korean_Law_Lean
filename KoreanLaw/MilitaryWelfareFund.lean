import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인복지기금법 -/

namespace KoreanLaw.MilitaryWelfareFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«복지시설» : LegalTerm .militaryWelfareFund :=
  ⟨"복지시설", "제2조제1호", "“복지시설”이란 「군인복지기본법」 제2조제3호에 따른 복지시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«체육시설» : LegalTerm .militaryWelfareFund :=
  ⟨"체육시설", "제2조제2호", "“체육시설”이란 「군인복지기본법」 제2조제4호에 따른 체육시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 국방부장관이 소속 공무원 중 군인복지기금 수입징수관·재무관·지출관·출납공무원 임명. -/
abbrev appointments (collector finance disburser cashier ministryStaff : Prop) : Prop :=
  collector ∧ finance ∧ disburser ∧ cashier ∧ ministryStaff

end KoreanLaw.MilitaryWelfareFund
