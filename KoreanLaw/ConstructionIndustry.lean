import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건설산업기본법 -/

namespace KoreanLaw.ConstructionIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건설산업» : LegalTerm .constructionIndustry :=
  ⟨"건설산업", "제2조제1호", "“건설산업”이란 건설업과 건설용역업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건설업» : LegalTerm .constructionIndustry :=
  ⟨"건설업", "제2조제2호", "“건설업”이란 건설공사를 하는 업(業)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«건설용역업» : LegalTerm .constructionIndustry :=
  ⟨"건설용역업", "제2조제3호", "“건설용역업”이란 건설공사에 관한 조사, 설계, 감리, 사업관리, 유지관리 등 건설공사와 관련된 용역(이하 “건설용역”이라 한다)을 하는 업(業)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«건설공사» : LegalTerm .constructionIndustry :=
  ⟨"건설공사", "제2조제4호", "“건설공사”란 토목공사, 건축공사, 산업설비공사, 조경공사, 환경시설공사, 그 밖에 명칭과 관계없이 시설물을 설치ㆍ유지ㆍ보수하는공사(시설물을 설치하기 위한 부지조성공사를 포함한다) 및 기계설비나 그 밖의 구조물의 설치 및 해체공사 등을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 공사는 포함하지 아니한다.\n가. 「전기공사업법」에 따른 전기공사\n나. 「정보통신공사업법」에 따른 정보통신공사\n다. 「소방시설공사업법」에 따른 소방시설공사\n라. 「국가유산수리 등에 관한 법률」에 따른 국가유산 수리공사"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«종합공사» : LegalTerm .constructionIndustry :=
  ⟨"종합공사", "제2조제5호", "“종합공사”란 종합적인 계획, 관리 및 조정을 하면서 시설물을 시공하는 건설공사를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전문공사» : LegalTerm .constructionIndustry :=
  ⟨"전문공사", "제2조제6호", "“전문공사”란 시설물의 일부 또는 전문 분야에 관한 건설공사를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«건설사업자» : LegalTerm .constructionIndustry :=
  ⟨"건설사업자", "제2조제7호", "“건설사업자”란 이 법 또는 다른 법률에 따라 등록 등을 하고 건설업을 하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«건설사업관리» : LegalTerm .constructionIndustry :=
  ⟨"건설사업관리", "제2조제8호", "“건설사업관리”란 건설공사에 관한 기획, 타당성 조사, 분석, 설계, 조달, 계약, 시공관리, 감리, 평가 또는 사후관리 등에 관한 관리를 수행하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«시공책임형 건설사업관리» : LegalTerm .constructionIndustry :=
  ⟨"시공책임형 건설사업관리", "제2조제9호", "“시공책임형 건설사업관리”란 종합공사를 시공하는 업종을 등록한 건설사업자가 건설공사에 대하여 시공 이전 단계에서 건설사업관리 업무를 수행하고 아울러 시공 단계에서 발주자와 시공 및 건설사업관리에 대한 별도의 계약을 통하여 종합적인 계획, 관리 및 조정을 하면서 미리 정한 공사 금액과 공사기간 내에 시설물을 시공하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .constructionIndustry :=
  ⟨"발주자", "제2조제10호", "“발주자”란 건설공사를 건설사업자에게 도급하는 자를 말한다. 다만, 수급인으로서 도급받은 건설공사를 하도급하는 자는 제외한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«도급» : LegalTerm .constructionIndustry :=
  ⟨"도급", "제2조제11호", "“도급”이란 원도급, 하도급, 위탁 등 명칭과 관계없이 건설공사를 완성할 것을 약정하고, 상대방이 그 공사의 결과에 대하여 대가를 지급할 것을 약정하는 계약을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .constructionIndustry :=
  ⟨"하도급", "제2조제12호", "“하도급”이란 도급받은 건설공사의 전부 또는 일부를 다시 도급하기 위하여 수급인이 제3자와 체결하는 계약을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .constructionIndustry :=
  ⟨"수급인", "제2조제13호", "“수급인”이란 발주자로부터 건설공사를 도급받은 건설사업자를 말하고, 하도급의 경우 하도급하는 건설사업자를 포함한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .constructionIndustry :=
  ⟨"하수급인", "제2조제14호", "“하수급인”이란 수급인으로부터 건설공사를 하도급받은 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«건설기술인» : LegalTerm .constructionIndustry :=
  ⟨"건설기술인", "제2조제15호", "“건설기술인”이란 관계 법령에 따라 건설공사에 관한 기술이나 기능을 가졌다고 인정된 사람을 말한다."⟩

/-- 제31조제5항. 설치 선언. -/
def «설치».«하도급계약심사위원회» : Institution .constructionIndustry :=
  ⟨"하도급계약심사위원회", "제31조제5항", .required, "제2항에 따른 발주자는 하수급인의 시공능력, 하도급계약내용의 적정성 등을 심사하기 위하여 하도급계약심사위원회를 두어야 한다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .constructionIndustry :=
  ⟨"공제조합", "제54조제1항", .optional, "건설사업자 상호간의 협동조직을 통하여 자율적인 경제활동을 도모하고 건설업 운영 및 건설산업의 건전한 발전에 필요한 각종 보증과 자금 융자 등을 위하여 건설사업자는 공제조합을 설립할 수 있다."⟩

/-- 제55조의2제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .constructionIndustry :=
  ⟨"운영위원회", "제55조의2제1항", .required, "공제조합은 제56조에 따른 사업에 관한 사항을 심의ㆍ의결하고, 그 업무 집행을 감독하기 위하여 운영위원회를 둔다."⟩

/-- 제69조제1항. 설치 선언. -/
def «설치».«건설분쟁 조정위원회» : Institution .constructionIndustry :=
  ⟨"건설분쟁 조정위원회", "제69조제1항", .required, "건설업 및 건설용역업에 관한 분쟁을 조정하기 위하여 국토교통부장관 소속으로 건설분쟁 조정위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제86조의4제2항. 설치 선언. -/
def «설치».«상습체불건설사업자명단 공표심의위원회» : Institution .constructionIndustry :=
  ⟨"상습체불건설사업자명단 공표심의위원회", "제86조의4제2항", .required, "제1항에 따른 상습체불건설사업자 명단의 공표 여부를 심의하기 위하여 국토교통부에 상습체불건설사업자명단 공표심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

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
