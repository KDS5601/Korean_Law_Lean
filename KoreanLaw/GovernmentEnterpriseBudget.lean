import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정부기업예산법 -/

namespace KoreanLaw.GovernmentEnterpriseBudget

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«정부기업» : LegalTerm .governmentEnterpriseBudget :=
  ⟨"정부기업", "제2조", "이 법에서 \"정부기업\"이란 기업형태로 운영하는 우편사업, 우체국예금사업, 양곡관리사업 및 조달사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조제2항. 관계 중앙관서장의 초과수입금 사용 전 기획예산처장관 제출 명세서와 기재 사항. -/
abbrev surplusUse (intendsUse statementSubmitted reasons amountListed : Prop) : Prop :=
  intendsUse → statementSubmitted ∧ reasons ∧ amountListed

end KoreanLaw.GovernmentEnterpriseBudget
