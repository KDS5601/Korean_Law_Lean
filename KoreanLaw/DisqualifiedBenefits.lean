import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 임용결격공무원 등에 대한 퇴직보상금지급 등에 관한 특례법 -/

namespace KoreanLaw.DisqualifiedBenefits

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공무원» : LegalTerm .disqualifiedBenefits :=
  ⟨"공무원", "제2조제1호", "“공무원”이란 국가공무원법 및 지방공무원법에 의한 공무원과 대통령령이 정하는 국가 또는 지방자치단체의 기타의 직원을 말한다. 다만, 선거에 의하여 취임하는 공무원은 이를 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임용결격공무원» : LegalTerm .disqualifiedBenefits :=
  ⟨"임용결격공무원", "제2조제2호", "“임용결격공무원”이란 공무원으로 임용당시 결격사유에 해당되어 당해임용이 무효(任用缺格事由에 해당된 사실로 인하여 任用이 遡及하여 취소된 경우를 포함한다)이나 사실상 공무원으로 계속하여 근무한 사람으로서 이 법 시행전까지 사실상 근무기간이 종료되고 2008년 9월 30일까지 퇴직보상금 지급을 신청한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«당연퇴직공무원» : LegalTerm .disqualifiedBenefits :=
  ⟨"당연퇴직공무원", "제2조제3호", "“당연퇴직공무원”이란 공무원으로 재직중 임용결격사유로 인한 당연퇴직사유가 발생한 이후에도 사실상 공무원으로 계속하여 근무한 사람으로서 이 법 시행전까지 사실상 근무기간이 종료되고 2008년 9월 30일까지 퇴직보상금 지급을 신청한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사실상 근무기간» : LegalTerm .disqualifiedBenefits :=
  ⟨"사실상 근무기간", "제2조제4호", "“사실상 근무기간”이란 임용결격공무원이 임용무효이후 계속하여 일정기간 사실상 근무한 기간 또는 당연퇴직공무원이 당연퇴직사유 발생일이후 계속하여 일정기간 사실상 근무한 기간을 말하며, 공무원연금법 또는 군인연금법에 의한 재직기간으로 합산ㆍ통산 및 산입된 기간을 포함한다. 다만, 공무원연금법 또는 군인연금법에 의하여 적법하게 급여를 지급하였거나, 지급할 수 있는 기간은 사실상 근무기간에서 이를 제외한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 임용결격·당연퇴직 공무원의 2008년 9월 30일 퇴직보상금 신청 기한과 사망 시 민법상 상속인 신청 가능. -/
abbrev claim (eligibleOfficer deceased claimedBySep302008 heirMayClaim : Prop) : Prop :=
  (eligibleOfficer ∧ ¬deceased → claimedBySep302008) ∧ (eligibleOfficer ∧ deceased → heirMayClaim)

end KoreanLaw.DisqualifiedBenefits
