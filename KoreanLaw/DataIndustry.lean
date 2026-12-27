import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 데이터 산업진흥 및 이용촉진에 관한 기본법 -/

namespace KoreanLaw.DataIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«데이터» : LegalTerm .dataIndustry :=
  ⟨"데이터", "제2조제1호", "“데이터”란 다양한 부가가치 창출을 위하여 관찰, 실험, 조사, 수집 등으로 취득하거나 정보시스템 및 「소프트웨어 진흥법」 제2조제1호에 따른 소프트웨어 등을 통하여 생성된 것으로서 광(光) 또는 전자적 방식으로 처리될 수 있는 자료 또는 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공데이터» : LegalTerm .dataIndustry :=
  ⟨"공공데이터", "제2조제2호", "“공공데이터”란 「공공데이터의 제공 및 이용 활성화에 관한 법률」 제2조제2호에 따른 공공데이터를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«민간데이터» : LegalTerm .dataIndustry :=
  ⟨"민간데이터", "제2조제3호", "“민간데이터”란 국가기관, 지방자치단체 또는 공공기관(「지능정보화 기본법」 제2조제16호에 따른 공공기관을 말한다. 이하 같다)이 아닌 자가 생성 또는 취득하여 관리하고 있는 데이터를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«데이터생산자» : LegalTerm .dataIndustry :=
  ⟨"데이터생산자", "제2조제4호", "“데이터생산자”란 데이터의 생성ㆍ가공ㆍ제작 등과 관련된 경제활동을 하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«데이터산업» : LegalTerm .dataIndustry :=
  ⟨"데이터산업", "제2조제5호", "“데이터산업”이란 경제적 부가가치를 창출하기 위하여 데이터의 생산ㆍ유통ㆍ거래ㆍ활용 등 일련의 과정과 관련된 행위와 이와 관련되는 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«데이터사업자» : LegalTerm .dataIndustry :=
  ⟨"데이터사업자", "제2조제6호", "“데이터사업자”란 데이터산업을 영위하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«데이터거래사업자» : LegalTerm .dataIndustry :=
  ⟨"데이터거래사업자", "제2조제7호", "“데이터거래사업자”란 데이터사업자 중 데이터를 직접 판매하거나 데이터를 판매하고자 하는 자와 구매하고자 하는 자 사이의 거래를 알선하는 것을 업으로 하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«데이터분석제공사업자» : LegalTerm .dataIndustry :=
  ⟨"데이터분석제공사업자", "제2조제8호", "“데이터분석제공사업자”란 데이터사업자 중 데이터를 수집ㆍ결합ㆍ가공하여 통합ㆍ분석한 정보를 제공하는 행위를 업으로 하는 자를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국가데이터정책위원회» : Institution .dataIndustry :=
  ⟨"국가데이터정책위원회", "제6조제1항", .required, "데이터 생산, 거래 및 활용 촉진에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 국가데이터정책위원회(이하 이 장에서 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획의 수립ㆍ추진에 관한 사항\n2. 데이터 생산, 거래 및 활용과 관련된 정책 및 제도 개선에 관한 사항\n3. 데이터산업 진흥 정책 및 다른 법률에 따라 수립ㆍ운영되는 데이터산업 진흥 관련 계획의 총괄 및 조정에 관한 사항\n4. 기본계획 및 시행계획의 주요 시책에 대한 집행실적의 평가 및 점검에 관한 사항\n5. 그 밖에 위원장이 필요하다고 인정하는 사항"⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«데이터분쟁조정위원회» : Institution .dataIndustry :=
  ⟨"데이터분쟁조정위원회", "제34조제1항", .qualified, "데이터 생산, 거래 및 활용에 관한 분쟁을 조정하기 위하여 데이터분쟁조정위원회(이하 이 장에서 “위원회”라 한다)를 둔다. 다만, 공공데이터의 제공거부 및 제공중단과 관련한 분쟁은 「공공데이터의 제공 및 이용 활성화에 관한 법률」 및 「인공지능 및 데이터 기반 행정 활성화에 관한 법률」에 따르고, 개인정보와 관련한 분쟁은 「개인정보 보호법」에 따르며, 저작권에 관련한 분쟁은 「저작권법」에 따른다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 관계 중앙행정기관의 장과 협의하여 수립하는 기본계획의 주기. -/
def planIntervalYears : Nat := 3

/-- 제6조제2항ㆍ제5항. 국가데이터정책위원회의 위원장, 위원 총원 및 간사위원 수. -/
abbrev policyCommittee (chairs members secretaries : Nat) : Prop :=
  chairs = 1 ∧ secretaries = 2 ∧ chairs + secretaries ≤ members ∧ members ≤ 30

/-- 제6조제4항. 제3항제2호에 따른 위원의 임기와 연임 횟수. -/
abbrev policyTerm (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제7조제2항. 다른 법률에서 정한 바를 따르는 세 분야. -/
abbrev otherLaw (personalData copyright publicData : Prop) : Prop :=
  personalData ∨ copyright ∨ publicData

/-- 제11조제5항. 데이터안심구역에 수립ㆍ시행할 세 종류의 보안대책. -/
abbrev safeguards (technical physical administrative : Prop) : Prop :=
  technical ∧ physical ∧ administrative

/-- 제14조제5항. 평가기관이 신청을 받은 때의 가치평가 및 지체 없는 통보. -/
abbrev valuation (requested assessed promptlyNotified : Prop) : Prop :=
  requested → assessed ∧ promptlyNotified

/-- 제14조제6항. 해당 연도 가치평가 정보를 다음 연도 1월 말까지 통보할 의무. -/
abbrev annualNotice (specialReason notifiedByEndOfNextJanuary : Prop) : Prop :=
  ¬ specialReason → notifiedByEndOfNextJanuary

/-- 제16조제1항. 데이터거래사업자와 데이터분석제공사업자의 신고ㆍ변경신고. -/
abbrev registration (trader analyticsProvider filed changed updated : Prop) : Prop :=
  trader ∨ analyticsProvider → filed ∧ (changed → updated)

/-- 제20조제4항. 지정 인증기관의 품질인증 신청 처리 기준. -/
abbrev certification (designated application followsStandards : Prop) : Prop :=
  designated ∧ application → followsStandards

/-- 제23조제2항. 데이터거래사 등록에 필요한 대통령령상 기준과 교육 이수. -/
abbrev brokerRequirements (qualifies trained : Prop) : Prop := qualifies ∧ trained

/-- 제23조제4항. 세 가지 취소 사유 중 부정등록은 반드시 취소해야 한다. -/
abbrev revocation (fraudulentRegistration fraudulentWork lentName revoked : Prop) : Prop :=
  (fraudulentRegistration → revoked) ∧
    (revoked → fraudulentRegistration ∨ fraudulentWork ∨ lentName)

/-- 제28조제1항 단서. 이미 한국산업표준이 제정된 사항. -/
abbrev existingStandard (existsKS followsKS : Prop) : Prop := existsKS → followsKS

/-- 제34조제1항. 데이터분쟁 중 공공데이터 제공거부ㆍ중단, 개인정보, 저작권 관련 분쟁의 예외. -/
abbrev mediationScope (dataDispute publicRefusal publicSuspension privacy copyright : Prop) : Prop :=
  dataDispute ∧ ¬ (publicRefusal ∨ publicSuspension ∨ privacy ∨ copyright)

/-- 제34조제2항. 위원장 1명을 포함한 데이터분쟁조정위원회 정원. -/
abbrev mediationCommittee (chairs members : Nat) : Prop :=
  chairs = 1 ∧ 15 ≤ members ∧ members ≤ 50

/-- 제34조제4항. 분쟁조정위원의 비상임 여부, 임기와 연임 횟수. -/
abbrev mediatorTerm (partTime : Prop) (years renewals : Nat) : Prop :=
  partTime ∧ years = 3 ∧ renewals ≤ 1

/-- 제35조제1항. 다른 법률에 따라 이미 조정이 완료된 경우는 신청 대상에서 제외한다. -/
abbrev application (inScope alreadyMediated : Prop) : Prop := inScope ∧ ¬ alreadyMediated

/-- 제35조제2항ㆍ제3항. 위원회가 직접 조정하는 경우를 제외한 조정부의 정원과 법조 자격자 수. -/
abbrev panel (members legallyQualified : Nat) : Prop :=
  1 ≤ legallyQualified ∧ legallyQualified ≤ members ∧ members ≤ 3

/-- 제35조제4항. 신청일부터 45일 이내에 조정안을 작성ㆍ권고한다.
연장 기한을 통지했다면 신청일부터 그 기한까지의 일수를 입력한다. -/
abbrev recommendation (days : Nat) (unavoidable reasonNotified : Prop)
    (notifiedDeadline : Option Nat) : Prop :=
  days ≤ 45 ∨ (unavoidable ∧ reasonNotified ∧
    match notifiedDeadline with
    | some limit => days ≤ limit
    | none => False)

/-- 제35조제6항. 권고일부터 15일의 응답 기한이 끝난 후 판단한다.
최초 의사표시까지의 경과 일수를 받고, 응답이 없으면 none을 쓴다. -/
abbrev deemedRejection (replyDay : Option Nat) : Prop :=
  match replyDay with
  | some day => 15 < day
  | none => True

/-- 제36조제1항. 위원의 제척사유 네 가지 중 어느 하나. -/
abbrev excluded (partyOrJointInterest currentOrFormerRelative testimonyOrAppraisal represented : Prop) : Prop :=
  partyOrJointInterest ∨ currentOrFormerRelative ∨ testimonyOrAppraisal ∨ represented

/-- 제37조제1항. 자료 요청을 받은 당사자의 제출 의무. -/
abbrev evidence (party requested goodCause provided : Prop) : Prop :=
  party ∧ requested ∧ ¬ goodCause → provided

/-- 제38조제1항. 조정안에 대한 당사자의 동의 또는 조정합의서 제출로 성립한다. -/
abbrev settled (partiesAgree writtenAgreementSubmitted : Prop) : Prop :=
  partiesAgree ∨ writtenAgreementSubmitted

/-- 제38조제4항. 조정 불성립 통지가 필요한 경우. -/
abbrev failureNotice (withdrawn nonParticipation rejected notified : Prop) : Prop :=
  withdrawn ∨ nonParticipation ∨ rejected → notified

/-- 제39조제1항. 조정을 거부할 수 있는 사유. -/
abbrev mayRefuse (alreadyMediated unsuitable improperPurpose : Prop) : Prop :=
  alreadyMediated ∨ unsuitable ∨ improperPurpose

/-- 제39조제3항. 거부ㆍ중지 시 사실과 사유의 통지. -/
abbrev refusalNotice (refused stopped factNotified reasonNotified : Prop) : Prop :=
  refused ∨ stopped → factNotified ∧ reasonNotified

/-- 제41조. 현직 및 전직 조정업무 종사자의 비밀 누설ㆍ목적 외 사용 금지. -/
abbrev confidentiality (current former specialLaw disclosed unrelatedUse : Prop) : Prop :=
  (current ∨ former) ∧ ¬ specialLaw → ¬ (disclosed ∨ unrelatedUse)

/-- 제45조. 세 집단의 형법상 공무원 의제 범위. -/
abbrev deemedOfficial (specialistStaff mediatorOrSecretariat entrustedStaff : Prop)
    (article : Nat) : Prop :=
  (specialistStaff ∨ mediatorOrSecretariat ∨ entrustedStaff) ∧ 129 ≤ article ∧ article ≤ 132

/-- 제48조제1항. 미인증 상태에서 품질인증 표시 또는 유사 표시를 한 경우의 과태료 상한(원). -/
abbrev fine (certified mark similarMark : Prop) (won : Nat) : Prop :=
  ¬ certified ∧ (mark ∨ similarMark) → won ≤ 30000000

end KoreanLaw.DataIndustry
