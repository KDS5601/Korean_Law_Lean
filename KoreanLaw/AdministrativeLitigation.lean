import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정소송법 -/

namespace KoreanLaw.AdministrativeLitigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«처분등» : LegalTerm .administrativeLitigation :=
  ⟨"처분등", "제2조제1항제1호", "“처분등”이라 함은 행정청이 행하는 구체적 사실에 관한 법집행으로서의 공권력의 행사 또는 그 거부와 그 밖에 이에 준하는 행정작용(이하 “處分”이라 한다) 및 행정심판에 대한 재결을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«부작위» : LegalTerm .administrativeLitigation :=
  ⟨"부작위", "제2조제1항제2호", "“부작위”라 함은 행정청이 당사자의 신청에 대하여 상당한 기간내에 일정한 처분을 하여야 할 법률상 의무가 있음에도 불구하고 이를 하지 아니하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 행정소송의 네 가지 종류. -/
inductive Action where
  | appeal | party | popular | agency
  deriving Repr, DecidableEq

/-- 제4조. 항고소송의 구분. -/
inductive Appeal where
  | revocation | declarationOfNullityEtc | declarationOfUnlawfulOmission
  deriving Repr, DecidableEq

/-- 제8조제1항. 다른 법률의 특별규정에 관한 유보. -/
abbrev scope (administrativeSuit specialRule applyThisAct : Prop) :=
  administrativeSuit ∧ ¬ specialRule → applyThisAct

/-- 제12조. 취소소송의 원고적격과 처분의 효과가 소멸한 경우의 회복 이익. -/
abbrev standing (legalInterestInRevocation effectEnded restorableLegalInterest : Prop) :=
  legalInterestInRevocation ∨ (effectEnded ∧ restorableLegalInterest)

/-- 제20조제1항 본문. 처분등이 있음을 안 날부터의 취소소송 제소기간. -/
def filingDays : Nat := 90

/-- 제23조제1항. 취소소송 제기만으로 발생하지 않는 효과. -/
abbrev filingAlone (altersEffect altersExecution altersContinuation : Prop) :=
  ¬ altersEffect ∧ ¬ altersExecution ∧ ¬ altersContinuation

/-- 제26조. 필요성이 인정되는 경우의 직권심리. -/
abbrev examination (necessary mayExamineEvidence mayConsiderUnassertedFacts : Prop) :=
  necessary → mayExamineEvidence ∧ mayConsiderUnassertedFacts

/-- 제27조. 재량권의 일탈 또는 남용. -/
abbrev discretionaryGround (discretionary exceeded abused : Prop) := discretionary ∧ (exceeded ∨ abused)

/-- 제29조제1항. 취소 확정판결의 제3자에 대한 효력. -/
abbrev thirdParty (finalRevocation bindsThirdParties : Prop) := finalRevocation → bindsThirdParties

/-- 제35조. 무효등 확인소송의 원고적격. -/
abbrev confirmation (interestInValidity interestInExistence : Prop) :=
  interestInValidity ∨ interestInExistence

/-- 제36조. 부작위위법확인소송의 원고적격. -/
abbrev omission (appliedForDisposition legalInterestInDeclaration : Prop) :=
  appliedForDisposition ∧ legalInterestInDeclaration

/-- 제45조. 민중소송·기관소송의 법정 요건. -/
abbrev publicActions (statutoryCase statutoryPlaintiff : Prop) := statutoryCase ∧ statutoryPlaintiff

end KoreanLaw.AdministrativeLitigation
