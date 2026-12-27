import KoreanLaw.Core

/-! 건설산업기본법 -/

namespace KoreanLaw.ConstructionIndustry

/-- 제2조제10호. 건설사업자에게 도급하는 자 중 도급받은 공사를 하도급하는 수급인은 제외한다. -/
abbrev client (contractsToBuilder subcontractsAsContractor : Prop) : Prop :=
  contractsToBuilder ∧ ¬ subcontractsAsContractor

/-- 제4조 단서. 건설용역업에 적용하는 조 번호. 제79조의2를 별도로 포함한다. -/
abbrev appliesToServices (main sub : Nat) : Prop :=
  (sub = 0 ∧ (main = 6 ∨ main = 26 ∨ (69 ≤ main ∧ main ≤ 80))) ∨
    (main = 79 ∧ sub = 2)

/-- 제6조제1항. 건설산업진흥 기본계획의 수립ㆍ시행 주기. -/
def planIntervalYears : Nat := 5

/-- 제9조제1항. 건설업을 하려는 자의 등록 의무와 대통령령상 경미한 공사 예외. -/
abbrev registration (intendsBusiness minorWork registered : Prop) : Prop :=
  intendsBusiness ∧ ¬ minorWork → registered

/-- 제9조제3항. 국가나 지방자치단체의 출자액과 자본금은 같은 단위로 입력한다. -/
abbrev applicationBar (publicContribution capital : Nat) (nonprofit specialLaw : Prop) : Prop :=
  ((0 < capital ∧ capital ≤ 2 * publicContribution) ∨ nonprofit) ∧ ¬ specialLaw

/-- 제9조의2제2항. 대통령령상 기재 사항이 변경된 경우의 변경 신청 기한. -/
abbrev amendment (specifiedChange applied : Prop) (days : Nat) : Prop :=
  specifiedChange → applied ∧ days ≤ 30

/-- 제9조의3제1항. 다른 업종의 추가 등록을 제외한 등록 후 교육 기한. -/
abbrev training (additionalRegistration trained : Prop) (months : Nat) : Prop :=
  ¬ additionalRegistration → trained ∧ months ≤ 6

/-- 제13조제1항제3호. 말소 사유별 결격기간. 가ㆍ나ㆍ라목 해당 여부와 말소 후 경과 개월을 받는다. -/
abbrev cancellationBar (groundGa groundNa groundRa : Prop) (months : Nat) : Prop :=
  (groundGa ∧ months < 120) ∨ (groundNa ∧ months < 60) ∨ (groundRa ∧ months < 18)

/-- 제13조제1항제4호ㆍ제5호. 실형 집행 종료ㆍ면제일부터의 결격기간. -/
abbrev sentenceBar (constructionOrHousing bribery : Prop) (years : Nat) : Prop :=
  (constructionOrHousing ∧ years < 3) ∨ (bribery ∧ years < 5)

/-- 제14조제4항. 특별한 사유가 없는 경우 발주자가 통지ㆍ인지 후 계약을 해지할 수 있는 기한. -/
abbrev ordinaryTerminationWindow (days : Nat) : Prop := days ≤ 30

/-- 제17조제1항. 건설업 양도ㆍ합병 신고. 건설사업자가 아닌 법인의 흡수합병은 제외한다. -/
abbrev transferNotice (transfer merger absorbsNonBuilder notified : Prop) : Prop :=
  transfer ∨ (merger ∧ ¬ absorbsNonBuilder) → notified

/-- 제17조제4항. 결격사유가 있는 상속인의 양도 의무. -/
abbrev heirTransfer (disqualifiedHeir transferred : Prop) (months : Nat) : Prop :=
  disqualifiedHeir → transferred ∧ months ≤ 3

/-- 제18조. 양도 공고의 최소 기간. -/
abbrev announcement (days : Nat) : Prop := 30 ≤ days

/-- 제20조. 영업정지 중이거나 등록말소 효력발생이 정지된 경우의 양도 금지와 상속인 예외. -/
abbrev transferBar (suspended cancellationStayed mandatoryHeirTransfer : Prop) : Prop :=
  (suspended ∨ cancellationStayed) ∧ ¬ mandatoryHeirTransfer

/-- 제22조의3제2항. 발주자가 통지를 받은 날부터 15일 이내 서면 회신을 발송해야 한다. -/
abbrev reply (days : Nat) (written accepts denies : Prop) : Prop :=
  days ≤ 15 ∧ written ∧ (accepts ∨ denies)

/-- 제22조의3제2항. 기한 내 미회신에 따른 도급 추정과 천재 등으로 회신이 불가능한 경우의 예외. -/
abbrev presumedContract (noticeReceived deadlinePassed repliedInTime impossibleByCalamity : Prop) : Prop :=
  noticeReceived ∧ deadlinePassed ∧ ¬ repliedInTime ∧ ¬ impossibleByCalamity

/-- 제28조제1항. 완공과 관리ㆍ사용 개시 중 먼저 도래한 날. -/
def warrantyStart (completion firstUse : Nat) : Nat := min completion firstUse

/-- 제28조제1항. 공사 종류별 대통령령이 정할 하자담보책임기간의 상한. -/
def warrantyLimitYears (listedLoadBearingStructure : Bool) : Nat :=
  if listedLoadBearingStructure then 10 else 5

/-- 제28조제2항. 발주자 측 하자 원인과 재료ㆍ지시의 부적당함을 알고도 알리지 않은 경우의 단서. -/
abbrev warrantyException (materials instructions overuse knewUnsuitable warned : Prop) : Prop :=
  (materials ∨ instructions ∨ overuse) ∧ ¬ (knewUnsuitable ∧ ¬ warned)

/-- 제28조의2제1항. 직접 시공 대상의 공사금액(원) 기준과 대통령령상 예외. -/
abbrev directWorkRequired (won decreeThreshold : Nat) (difficult decreeException : Prop) : Prop :=
  won ≤ 10000000000 ∧ won < decreeThreshold ∧ ¬ (difficult ∧ decreeException)

/-- 제29조제4항. 종합공사 업종 등록 사업자에게 일부 하도급하는 행위의 금지 기준(원). -/
abbrev partialSubcontractBar (won : Nat) (generalBuilder : Prop) : Prop :=
  won < 1000000000 ∧ generalBuilder

/-- 제29조의2제3항. 위반 계약의 변경ㆍ해지 요구를 정당한 사유 없이 따르지 않은 경우. -/
abbrev mayTerminate (requested complied goodCause : Prop) : Prop :=
  requested ∧ ¬ complied ∧ ¬ goodCause

/-- 제29조의3제4항. 공공건설공사 하도급 참여제한의 사전 통보 기한. -/
abbrev restrictionNotice (daysBeforeStart : Nat) : Prop := 7 ≤ daysBeforeStart

/-- 제31조제4항. 변경 요구 불이행에 따른 발주자의 해지 요건. -/
abbrev clientTermination (failedRequest goodCause seriousRisk : Prop) : Prop :=
  failedRequest ∧ ¬ goodCause ∧ seriousRisk

/-- 제34조제1항. 준공금ㆍ기성금 수령일(어음은 만기일)부터 현금 지급 기한. -/
abbrev payment (days : Nat) (paidInCash : Prop) : Prop :=
  days ≤ 15 ∧ paidInCash

/-- 제34조제4항. 선급금 지급 기산일은 수령일과 하도급계약 체결일 중 늦은 날이다. -/
def advanceStart (received contract : Nat) : Nat := max received contract

/-- 제37조제1항. 준공ㆍ기성부분 통지를 받은 수급인의 검사와 서면 결과 통지. -/
abbrev inspection (inspected writtenNotice : Prop) (days : Nat) : Prop :=
  inspected ∧ writtenNotice ∧ days ≤ 10

/-- 제40조제1항. 건설기술인을 배치하지 않을 수 있는 세 가지 요건은 모두 필요하다. -/
abbrev engineers (count : Nat) (noImpediment ordinanceCriteria writtenConsent : Prop) : Prop :=
  1 ≤ count ∨ (noImpediment ∧ ordinanceCriteria ∧ writtenConsent)

/-- 제49조제4항. 조사계획 사전 통지의 기한과 예외. -/
abbrev investigation (urgent jeopardizesPurpose notified : Prop) (daysBefore : Nat) : Prop :=
  ¬ (urgent ∨ jeopardizesPurpose) → notified ∧ 7 ≤ daysBefore

/-- 제55조제1항. 공제조합 설립 인가 신청 시 발기인ㆍ동의자 수와 창립총회의 정관 작성. -/
abbrev association (founders consents requiredConsents : Nat) (charter : Prop) : Prop :=
  200 ≤ founders ∧ requiredConsents ≤ consents ∧ charter

/-- 제60조제5항. 지분 취득일부터 청산금 청구권을 행사하지 않은 기간의 시효 기준. -/
abbrev settlementLimitation (years : Nat) : Prop := 5 ≤ years

/-- 제67조제4항. 보증기간 만료일부터 보증금 권리를 행사하지 않은 기간의 시효 기준. -/
abbrev guaranteeLimitation (years : Nat) : Prop := 2 ≤ years

/-- 제70조제1항. 건설분쟁조정위원회의 위원장과 부위원장을 포함한 정원. -/
abbrev committee (chairs deputies total : Nat) : Prop :=
  chairs = 1 ∧ deputies = 1 ∧ chairs + deputies ≤ total ∧ total ≤ 15

/-- 제71조제2항. 재적위원 과반수 출석 및 출석위원 과반수 찬성. -/
abbrev passes (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제74조. 조정안 작성의 원칙적 기한과 연장 일수, 사유ㆍ의결ㆍ통지 요건. -/
abbrev mediation (days extension : Nat) (goodCause approved notified : Prop) : Prop :=
  days ≤ 60 + extension ∧ extension ≤ 60 ∧ (0 < extension → goodCause ∧ approved ∧ notified)

/-- 제76조제1항ㆍ제2항. 위원장이 지명하는 조정부의 인원 상한. -/
abbrev panel (members : Nat) (appointedByChair : Prop) : Prop :=
  members ≤ 5 ∧ appointedByChair

/-- 제78조제2항. 조정안 수락 여부를 통보할 기한. -/
abbrev response (days : Nat) : Prop := days ≤ 15

/-- 제95조. 사전 가격 조작 입찰, 다른 건설사업자의 견적 제출 또는 입찰 방해. -/
abbrev biddingOffense (improperGain obstructFairPrice collusiveBid
    submittedOthersEstimate interfered : Prop) : Prop :=
  ((improperGain ∨ obstructFairPrice) ∧ collusiveBid) ∨ submittedOthersEstimate ∨ interfered

end KoreanLaw.ConstructionIndustry
