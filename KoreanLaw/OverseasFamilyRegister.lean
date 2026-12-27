import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재외국민의 가족관계등록 창설, 가족관계등록부 정정 및 가족관계등록부 정리에 관한 특례법 -/

namespace KoreanLaw.OverseasFamilyRegister

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재외국민» : LegalTerm .overseasFamilyRegister :=
  ⟨"재외국민", "제2조제1호", "“재외국민”이란 대한민국 국민으로서 「재외국민등록법」에 따라 등록된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록» : LegalTerm .overseasFamilyRegister :=
  ⟨"등록", "제2조제2호", "“등록”, “등록부”, “등록부 등본”이란 각각 「재외국민등록법」에 따른 등록, 재외국민등록부, 재외국민등록부 등본을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록부» : LegalTerm .overseasFamilyRegister :=
  ⟨"등록부", "제2조제2호", "“등록”, “등록부”, “등록부 등본”이란 각각 「재외국민등록법」에 따른 등록, 재외국민등록부, 재외국민등록부 등본을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록부 등본» : LegalTerm .overseasFamilyRegister :=
  ⟨"등록부 등본", "제2조제2호", "“등록”, “등록부”, “등록부 등본”이란 각각 「재외국민등록법」에 따른 등록, 재외국민등록부, 재외국민등록부 등본을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국인등록» : LegalTerm .overseasFamilyRegister :=
  ⟨"외국인등록", "제2조제3호", "“외국인등록”, “영주권”이란 각 거류국(居留國)의 외국인등록 및 거류자격 등을 규정한 법령에 따른 등록 및 거류자격 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«영주권» : LegalTerm .overseasFamilyRegister :=
  ⟨"영주권", "제2조제3호", "“외국인등록”, “영주권”이란 각 거류국(居留國)의 외국인등록 및 거류자격 등을 규정한 법령에 따른 등록 및 거류자격 등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 촉탁을 받은 기관의 지체 없는 조사와 후속 결과 통지. -/
abbrev inquiry (requested immediateInquiry notifiedAfter : Prop) : Prop :=
  requested → immediateInquiry ∧ notifiedAfter

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 가족관계등록부의 작성 등 중 ‘5일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제6조제2항. 가족관계등록부의 작성 등 중 ‘5일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 5

end KoreanLaw.OverseasFamilyRegister
