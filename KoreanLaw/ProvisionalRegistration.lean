import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가등기담보 등에 관한 법률 -/

namespace KoreanLaw.ProvisionalRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«담보계약» : LegalTerm .provisionalRegistration :=
  ⟨"담보계약", "제2조제1호", "\"담보계약\"이란 「민법」 제608조에 따라 그 효력이 상실되는 대물반환(代物返還)의 예약[환매(還買), 양도담보(讓渡擔保) 등 명목(名目)이 어떠하든 그 모두를 포함한다]에 포함되거나 병존(竝存)하는 채권담보(債權擔保) 계약을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«채무자등» : LegalTerm .provisionalRegistration :=
  ⟨"채무자등", "제2조제2호", "\"채무자등\"이란 다음 각 목의 자를 말한다.\n가. 채무자\n나. 담보가등기목적 부동산의 물상보증인(物上保證人)\n다. 담보가등기 후 소유권을 취득한 제삼자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«담보가등기» : LegalTerm .provisionalRegistration :=
  ⟨"담보가등기", "제2조제3호", "\"담보가등기(擔保假登記)\"란 채권담보의 목적으로 마친 가등기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«강제경매등» : LegalTerm .provisionalRegistration :=
  ⟨"강제경매등", "제2조제4호", "\"강제경매등\"이란 강제경매(强制競賣)와 담보권의 실행 등을 위한 경매를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«후순위권리자» : LegalTerm .provisionalRegistration :=
  ⟨"후순위권리자", "제2조제5호", "\"후순위권리자(後順位權利者)\"란 담보가등기 후에 등기된 저당권자ㆍ전세권자 및 담보가등기권리자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 대물반환 예약 당시 재산 가액이 차용액과 이자의 합계를 초과하는 요건. -/
abbrev valueTest (property principal interest : Nat) : Prop :=
  principal + interest < property

/-- 제3조제1항. 변제기 후 청산금 평가액 또는 청산금이 없다는 통지를 하고 도달일부터 2개월 경과. -/
abbrev notice (afterMaturity assessedNotified noneDueNotified : Prop) (elapsedMonths : Nat) : Prop :=
  afterMaturity ∧ (assessedNotified ∨ noneDueNotified) ∧ 2 ≤ elapsedMonths

/-- 제3조제2항. 복수 부동산이면 소멸시킬 채권 및 비용도 부동산별로 명시. -/
abbrev noticeContents (appraisal claimShown : Prop) (properties : Nat) (claimsAndCostsByProperty : Prop) : Prop :=
  appraisal ∧ claimShown ∧ (2 ≤ properties → claimsAndCostsByProperty)

/-- 제4조제1항. 통지 당시 가액에서 채권과 선순위 피담보채권을 공제한 지급액. -/
def settlement (value claim seniorClaims : Nat) : Nat :=
  value - (claim + seniorClaims)

/-- 제4조제4항. 불리한 특약의 무효와 청산기간 경과 후의 예외. -/
abbrev voidAgreement (contradicts detrimental afterPeriod infringesThirdParty : Prop) : Prop :=
  contradicts ∧ detrimental ∧ ¬(afterPeriod ∧ ¬infringesThirdParty)

end KoreanLaw.ProvisionalRegistration
