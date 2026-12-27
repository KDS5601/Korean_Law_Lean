import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 근로기준법 -/

namespace KoreanLaw.LaborStandards

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .laborStandards :=
  ⟨"근로자", "제2조제1항제1호", "“근로자”란 직업의 종류와 관계없이 임금을 목적으로 사업이나 사업장에 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .laborStandards :=
  ⟨"사용자", "제2조제1항제2호", "“사용자”란 사업주 또는 사업 경영 담당자, 그 밖에 근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«근로» : LegalTerm .laborStandards :=
  ⟨"근로", "제2조제1항제3호", "“근로”란 정신노동과 육체노동을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«근로계약» : LegalTerm .laborStandards :=
  ⟨"근로계약", "제2조제1항제4호", "“근로계약”이란 근로자가 사용자에게 근로를 제공하고 사용자는 이에 대하여 임금을 지급하는 것을 목적으로 체결된 계약을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«임금» : LegalTerm .laborStandards :=
  ⟨"임금", "제2조제1항제5호", "“임금”이란 사용자가 근로의 대가로 근로자에게 임금, 봉급, 그 밖에 어떠한 명칭으로든지 지급하는 모든 금품을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«평균임금» : LegalTerm .laborStandards :=
  ⟨"평균임금", "제2조제1항제6호", "“평균임금”이란 이를 산정하여야 할 사유가 발생한 날 이전 3개월 동안에 그 근로자에게 지급된 임금의 총액을 그 기간의 총일수로 나눈 금액을 말한다. 근로자가 취업한 후 3개월 미만인 경우도 이에 준한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«1주» : LegalTerm .laborStandards :=
  ⟨"1주", "제2조제1항제7호", "“1주”란 휴일을 포함한 7일을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«소정근로시간» : LegalTerm .laborStandards :=
  ⟨"소정근로시간", "제2조제1항제8호", "“소정(所定)근로시간”이란 제50조, 제69조 본문 또는 「산업안전보건법」 제139조제1항에 따른 근로시간의 범위에서 근로자와 사용자 사이에 정한 근로시간을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«단시간근로자» : LegalTerm .laborStandards :=
  ⟨"단시간근로자", "제2조제1항제9호", "“단시간근로자”란 1주 동안의 소정근로시간이 그 사업장에서 같은 종류의 업무에 종사하는 통상 근로자의 1주 동안의 소정근로시간에 비하여 짧은 근로자를 말한다."⟩

/-- 제43조의2제3항. 설치 선언. -/
def «설치».«임금체불정보심의위원회» : Institution .laborStandards :=
  ⟨"임금체불정보심의위원회", "제43조의2제3항", .required, "제1항에 따른 체불사업주의 인적사항 등에 대한 공개 여부 및 제43조의4에 따른 상습체불사업주에 관한 사항을 심의하기 위하여 고용노동부에 임금체불정보심의위원회(이하 이 조 및 제43조의4에서 “위원회”라 한다)를 둔다. 이 경우 위원회의 구성ㆍ운영 등 필요한 사항은 고용노동부령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 근로조건의 결정. -/
abbrev workingConditions (equalPosition freeWill : Prop) : Prop := equalPosition ∧ freeWill

/-- 제11조제1항. 상시근로자 수에 따른 적용범위 원칙. -/
abbrev ordinaryScope (onlyCohabitingRelatives domesticServant : Prop) (workers : Nat) : Prop :=
  5 ≤ workers ∧ ¬ onlyCohabitingRelatives ∧ ¬ domesticServant

/-- 제11조제2항. 적용 범위의 수치 요건 ‘4명 이하’. -/
abbrev bound11p2 (persons : Nat) : Prop := persons ≤ 4

/-- 제15조제1항. 기준 미달 부분의 무효. -/
abbrev substandardTerm (belowStandard validTerm : Prop) : Prop := belowStandard → ¬ validTerm

/-- 제15조제2항. 기준 미달로 무효인 부분에 적용되는 조건. -/
abbrev replacement (invalidPart statutoryStandardApplied : Prop) : Prop :=
  invalidPart → statutoryStandardApplied

/-- 제18조제3항. 단시간근로자의 근로조건의 수치 요건 ‘4주 미만’. -/
abbrev bound18p3n1 (weeks : Nat) : Prop := weeks < 4

/-- 제18조제3항. 단시간근로자의 근로조건의 수치 요건 ‘15시간 미만’. -/
abbrev bound18p3n2 (hours : Nat) : Prop := hours < 15

/-- 제20조. 근로계약 불이행에 대한 위약 예정 금지. -/
abbrev noPredetermination (stipulatedPenalty predeterminedDamages : Prop) : Prop :=
  ¬ stipulatedPenalty ∧ ¬ predeterminedDamages

/-- 제24조제3항. 경영상 이유에 의한 해고의 제한의 수치 요건 ‘50일 전까지’. -/
abbrev bound24p3 (days : Nat) : Prop := days ≥ 50

/-- 제25조제1항. 우선 재고용 등의 수치 요건 ‘3년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop := years ≤ 3

/-- 제26조. 해고 예고 및 예고수당과 각 호의 예외. -/
abbrev dismissalNotice (listedException : Prop) (noticeDays ordinaryWageDays : Nat) : Prop :=
  ¬ listedException → 30 ≤ noticeDays ∨ 30 ≤ ordinaryWageDays

/-- 제26조. 해고의 예고 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem26
    (item1 : Prop) -- 근로자가 계속 근로한 기간이 3개월 미만인 경우
    (item2 : Prop) -- 천재ㆍ사변, 그 밖의 부득이한 사유로 사업을 계속하는 것이 불가능한 경우
    (item3 : Prop) -- 근로자가 고의로 사업에 막대한 지장을 초래하거나 재산상 손해를 끼친 경우로서 고용노동부령으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 해고의 서면 통지 사항. -/
abbrev writtenNotice (written reasons date : Prop) : Prop := written ∧ reasons ∧ date

/-- 제27조제2항. 해고 효력의 필요조건. -/
abbrev effect (effective notifiedUnderParagraphOne : Prop) : Prop :=
  effective → notifiedUnderParagraphOne

/-- 제28조제2항. 부당해고등의 구제신청의 수치 요건 ‘3개월 이내’. -/
abbrev bound28p2 (months : Nat) : Prop := months ≤ 3

/-- 제31조제1항. 구제명령 등의 확정의 수치 요건 ‘10일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop := days ≤ 10

/-- 제31조제2항. 구제명령 등의 확정의 수치 요건 ‘15일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop := days ≤ 15

/-- 제33조제2항. 이행강제금의 수치 요건 ‘30일 전까지’. -/
abbrev bound33p2 (days : Nat) : Prop := days ≥ 30

/-- 제33조제8항. 이행강제금의 수치 요건 ‘15일 이내’. -/
abbrev bound33p8 (days : Nat) : Prop := days ≤ 15

/-- 제36조. 금품 청산의 수치 요건 ‘14일 이내’. -/
abbrev bound36 (days : Nat) : Prop := days ≤ 14

/-- 제37조제1항. 미지급 임금에 대한 지연이자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37p1
    (item1 : Prop) -- 제36조에 따라 지급하여야 하는 임금 및 「근로자퇴직급여 보장법」 제2조제5호에 따른 급여(일시금만 해당된다): 지급 사유가 발생한 날부터 14일이 되는 날
    (item2 : Prop) -- 제43조에 따라 지급하여야 하는 임금: 제43조제2항에 따라 정하는 날
    : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 임금채권의 우선변제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38p2
    (item1 : Prop) -- 최종 3개월분의 임금
    (item2 : Prop) -- 재해보상금
    : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 임금 지급의 원칙. -/
abbrev wagePayment (direct currency fullAmount statutoryOrCollectiveException : Prop) : Prop :=
  direct ∧ (¬ statutoryOrCollectiveException → currency ∧ fullAmount)

/-- 제43조제2항. 임금 지급의 수치 요건 ‘1회 이상’. -/
abbrev bound43p2 (times : Nat) : Prop := times ≥ 1

/-- 제43조의2제1항. 체불사업주 명단 공개의 수치 요건 ‘3년 이내’. -/
abbrev bound43a2p1n1 (years : Nat) : Prop := years ≤ 3

/-- 제43조의2제1항. 체불사업주 명단 공개의 수치 요건 ‘2회 이상’. -/
abbrev bound43a2p1n2 (times : Nat) : Prop := times ≥ 2

/-- 제43조의2제1항. 체불사업주 명단 공개의 수치 요건 ‘1년 이내’. -/
abbrev bound43a2p1n3 (years : Nat) : Prop := years ≤ 1

/-- 제43조의2제2항. 체불사업주 명단 공개의 수치 요건 ‘3개월 이상’. -/
abbrev bound43a2p2 (months : Nat) : Prop := months ≥ 3

/-- 제43조의3제1항. 임금등 체불자료의 제공 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43a3p1
    (item1 : Prop) -- 임금등 체불자료 제공일 이전 3년 이내 임금등을 체불하여 2회 이상 유죄가 확정된 자로서 임금등 체불자료 제공일 이전 1년 이내 임금등의 체불총액이 2천만원 이상인 체불사업주
    (item2 : Prop) -- 제43조의4에 따른 상습체불사업주
    : Prop :=
  item1 ∨ item2

/-- 제43조의4제1항. 상습체불사업주에 대한 보조ㆍ지원 제한 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43a4p1
    (item1 : Prop) -- 임금등 체불자료 제공일이 속하는 연도의 직전 연도 1년간 근로자에게 임금등(「근로자퇴직급여 보장법」 제12조제1항에 따른 퇴직급여등은 제외한다)을 3개월분 임금 이상 체불한 사업주
    (item2 : Prop) -- 임금등 체불자료 제공일이 속하는 연도의 직전 연도 1년간 근로자에게 5회 이상 임금등을 체불하고, 체불총액이 3천만원 이상인 사업주
    : Prop :=
  item1 ∨ item2

/-- 제43조의4제2항. 상습체불사업주에 대한 보조ㆍ지원 제한 등의 수치 요건 ‘3개월 이상’. -/
abbrev bound43a4p2 (months : Nat) : Prop := months ≥ 3

/-- 제43조의6제1항. 체불사업주 명단공개 등을 위한 자료제공 등의 요청 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43a6p1
    (item1 : Prop) -- 법원행정처장에게 체불사업주의 법인등기사항증명서
    (item2 : Prop) -- 국세청장에게 체불사업주의 「소득세법」 제4조제1항제1호에 따른 종합소득에 관한 자료, 「법인세법」 제4조제1항제1호에 따른 소득에 관한 자료, 「부가가치세법」 제8조, 「법인세법」 제111조 및 「소득세법」 제168조에 따른 사업자등록에 관한 자료
    (item3 : Prop) -- 국세청장에게 임금등이 체불된 근로자의 「소득세법」 제4조제1항제1호에 따른 종합소득에 관한 자료
    (item4 : Prop) -- 근로복지공단에 임금등이 체불된 근로자의 「고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률」 제16조의3에 따른 월 보수에 관한 자료, 「고용보험법」 제13조 및 제15조에 따른 피보험자격 취득에 관한 자료 및 체불사업주의 「임금채권보장법」 제7조, 제7조의2 및 제8조에 따른 대지급금에 관한 자료
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조의8제1항. 체불 임금등에 대한 손해배상청구 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43a8p1
    (item1 : Prop) -- 명백한 고의로 임금등(「근로자퇴직급여 보장법」 제2조제5호의 급여는 제외한다. 이하 이 조에서 같다)의 전부 또는 일부를 지급하지 아니한 경우
    (item2 : Prop) -- 1년 동안 임금등의 전부 또는 일부를 지급하지 아니한 개월 수가 총 3개월 이상인 경우
    (item3 : Prop) -- 지급하지 아니한 임금등의 총액이 3개월 이상의 통상임금에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의3제1항. 건설업의 공사도급에 있어서의 임금에 관한 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44a3p1
    (item1 : Prop) -- 직상 수급인이 하수급인을 대신하여 하수급인이 사용한 근로자에게 지급하여야 하는 임금을 직접 지급할 수 있다는 뜻과 그 지급방법 및 절차에 관하여 직상 수급인과 하수급인이 합의한 경우
    (item2 : Prop) -- 「민사집행법」 제56조제3호에 따른 확정된 지급명령, 하수급인의 근로자에게 하수급인에 대하여 임금채권이 있음을 증명하는 같은 법 제56조제4호에 따른 집행증서,「소액사건심판법」 제5조의7에 따라 확정된 이행권고결정, 그 밖에 이에 준하는 집행권원이 있는 경우
    (item3 : Prop) -- 하수급인이 그가 사용한 근로자에 대하여 지급하여야 할 임금채무가 있음을 직상 수급인에게 알려주고, 직상 수급인이 파산 등의 사유로 하수급인이 임금을 지급할 수 없는 명백한 사유가 있다고 인정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의4제1항. 도급 사업에서 임금비용의 구분지급 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44a4p1
    (item1 : Prop) -- 국가
    (item2 : Prop) -- 지방자치단체
    (item3 : Prop) -- 「공공기관의 운영에 관한 법률」 제5조에 따른 공공기관
    (item4 : Prop) -- 「지방공기업법」 제49조에 따른 지방공사 및 같은 법 제76조에 따른 지방공단
    (item5 : Prop) -- 「지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률」 제2조에 따른 출자기관 또는 출연기관
    (item6 : Prop) -- 그 밖에 제1호부터 제5호까지에 해당하지 않는 도급인
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제1항. 휴게시간을 제외한 1주 근로시간 상한. -/
abbrev weeklyLimit (workHours : Nat) : Prop := workHours ≤ 40

/-- 제50조제2항. 휴게시간을 제외한 1일 근로시간 상한. -/
abbrev dailyLimit (workHours : Nat) : Prop := workHours ≤ 8

/-- 제51조제1항. 3개월 이내의 탄력적 근로시간제의 수치 요건 ‘2주 이내’. -/
abbrev bound51p1 (weeks : Nat) : Prop := weeks ≤ 2

/-- 제51조제2항. 3개월 이내의 탄력적 근로시간제의 수치 요건 ‘3개월 이내’. -/
abbrev bound51p2 (months : Nat) : Prop := months ≤ 3

/-- 제51조제3항. 3개월 이내의 탄력적 근로시간제의 수치 요건 ‘15세 이상’. -/
abbrev bound51p3n1 (age : Nat) : Prop := age ≥ 15

/-- 제51조제3항. 3개월 이내의 탄력적 근로시간제의 수치 요건 ‘18세 미만’. -/
abbrev bound51p3n2 (age : Nat) : Prop := age < 18

/-- 제51조의2제1항. 3개월을 초과하는 탄력적 근로시간제의 수치 요건 ‘6개월 이내’. -/
abbrev bound51a2p1 (months : Nat) : Prop := months ≤ 6

/-- 제51조의2제2항. 3개월을 초과하는 탄력적 근로시간제의 수치 요건 ‘11시간 이상’. -/
abbrev bound51a2p2 (hours : Nat) : Prop := hours ≥ 11

/-- 제51조의2제3항. 3개월을 초과하는 탄력적 근로시간제의 수치 요건 ‘2주 전까지’. -/
abbrev bound51a2p3 (weeks : Nat) : Prop := weeks ≥ 2

/-- 제51조의2제6항. 3개월을 초과하는 탄력적 근로시간제의 수치 요건 ‘15세 이상’. -/
abbrev bound51a2p6n1 (age : Nat) : Prop := age ≥ 15

/-- 제51조의2제6항. 3개월을 초과하는 탄력적 근로시간제의 수치 요건 ‘18세 미만’. -/
abbrev bound51a2p6n2 (age : Nat) : Prop := age < 18

/-- 제53조제1항. 당사자 합의에 따른 1주 연장근로 한도. -/
abbrev weeklyExtension (agreed : Prop) (extraHours : Nat) : Prop := agreed ∧ extraHours ≤ 12

/-- 제53조제3항. 연장 근로의 제한의 수치 요건 ‘30명 미만’. -/
abbrev bound53p3 (persons : Nat) : Prop := persons < 30

/-- 제53조제6항. 연장 근로의 제한의 수치 요건 ‘15세 이상’. -/
abbrev bound53p6n1 (age : Nat) : Prop := age ≥ 15

/-- 제53조제6항. 연장 근로의 제한의 수치 요건 ‘18세 미만’. -/
abbrev bound53p6n2 (age : Nat) : Prop := age < 18

/-- 제54조제1항. 근로시간이 4시간 또는 8시간인 경우 휴게시간과 명시적 요청의 예외. -/
abbrev rest (explicitRequestToSkip duringWork : Prop) (workHours restMinutes : Nat) : Prop :=
  (workHours = 4 ∧ ¬ explicitRequestToSkip → duringWork ∧ 30 ≤ restMinutes) ∧
    (workHours = 8 → duringWork ∧ 60 ≤ restMinutes)

/-- 제54조제2항. 휴게시간의 자유 이용. -/
def freeUseOfRest : Bool := true

/-- 제55조제1항. 휴일의 수치 요건 ‘1회 이상’. -/
abbrev bound55p1 (times : Nat) : Prop := times ≥ 1

/-- 제59조제1항. 근로시간 및 휴게시간의 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem59p1
    (item1 : Prop) -- 육상운송 및 파이프라인 운송업. 다만, 「여객자동차 운수사업법」 제3조제1항제1호에 따른 노선(路線) 여객자동차운송사업은 제외한다.
    (item2 : Prop) -- 수상운송업
    (item3 : Prop) -- 항공운송업
    (item4 : Prop) -- 기타 운송관련 서비스업
    (item5 : Prop) -- 보건업
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 근로시간 및 휴게시간의 특례의 수치 요건 ‘11시간 이상’. -/
abbrev bound59p2 (hours : Nat) : Prop := hours ≥ 11

/-- 제60조제1항. 1년간 출근율에 따른 연차 유급휴가 기준. -/
abbrev annualLeave (scheduledDays attendedDays : Nat) : Prop :=
  0 < scheduledDays ∧ attendedDays ≤ scheduledDays ∧ 80 * scheduledDays ≤ 100 * attendedDays
def ordinaryLeaveDays : Nat := 15

/-- 제60조제2항. 1개월 개근 시 1일 유급휴가 대상. -/
abbrev monthlyLeave (underOneYear belowEightyPercent fullAttendanceForMonth : Prop) : Prop :=
  (underOneYear ∨ belowEightyPercent) ∧ fullAttendanceForMonth

/-- 제60조제4항. 연차 유급휴가의 수치 요건 ‘3년 이상’. -/
abbrev bound60p4 (years : Nat) : Prop := years ≥ 3

/-- 제60조제7항. 연차 유급휴가 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem60p7
    (item1 : Prop) -- 근로자가 업무상의 부상 또는 질병으로 휴업한 기간
    (item2 : Prop) -- 임신 중의 여성이 제74조제1항부터 제3항까지의 규정에 따른 휴가로 휴업한 기간
    (item3 : Prop) -- 「남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률」 제19조에 따른 육아휴직으로 휴업한 기간
    (item4 : Prop) -- 「남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률」 제19조의2제1항에 따른 육아기 근로시간 단축을 사용하여 단축된 근로시간
    (item5 : Prop) -- 제74조제7항에 따른 임신기 근로시간 단축을 사용하여 단축된 근로시간
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제8항. 연차 유급휴가의 수치 요건 ‘1년 미만’. -/
abbrev bound60p8 (years : Nat) : Prop := years < 1

/-- 제61조제1항. 연차 유급휴가의 사용 촉진의 수치 요건 ‘1년 미만’. -/
abbrev bound61p1 (years : Nat) : Prop := years < 1

/-- 제61조제2항. 연차 유급휴가의 사용 촉진의 수치 요건 ‘1년 미만’. -/
abbrev bound61p2 (years : Nat) : Prop := years < 1

/-- 제63조. 적용의 제외 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem63
    (item1 : Prop) -- 토지의 경작ㆍ개간, 식물의 식재(植栽)ㆍ재배ㆍ채취 사업, 그 밖의 농림 사업
    (item2 : Prop) -- 동물의 사육, 수산 동식물의 채취ㆍ포획ㆍ양식 사업, 그 밖의 축산, 양잠, 수산 사업
    (item3 : Prop) -- 감시(監視) 또는 단속적(斷續的)으로 근로에 종사하는 사람으로서 사용자가 고용노동부장관의 승인을 받은 사람
    (item4 : Prop) -- 대통령령으로 정하는 업무에 종사하는 근로자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항. 최저 연령과 취직인허증의 수치 요건 ‘15세 미만’. -/
abbrev bound64p1n1 (age : Nat) : Prop := age < 15

/-- 제64조제1항. 최저 연령과 취직인허증의 수치 요건 ‘18세 미만’. -/
abbrev bound64p1n2 (age : Nat) : Prop := age < 18

/-- 제65조제1항. 사용 금지의 수치 요건 ‘18세 미만’. -/
abbrev bound65p1 (age : Nat) : Prop := age < 18

/-- 제65조제2항. 사용 금지의 수치 요건 ‘18세 이상’. -/
abbrev bound65p2 (age : Nat) : Prop := age ≥ 18

/-- 제66조. 연소자 증명서의 수치 요건 ‘18세 미만’. -/
abbrev bound66 (age : Nat) : Prop := age < 18

/-- 제67조제3항. 근로계약의 수치 요건 ‘18세 미만’. -/
abbrev bound67p3 (age : Nat) : Prop := age < 18

/-- 제69조. 근로시간의 수치 요건 ‘15세 이상’. -/
abbrev bound69n1 (age : Nat) : Prop := age ≥ 15

/-- 제69조. 근로시간의 수치 요건 ‘18세 미만’. -/
abbrev bound69n2 (age : Nat) : Prop := age < 18

/-- 제70조제1항. 야간근로와 휴일근로의 제한의 수치 요건 ‘18세 이상’. -/
abbrev bound70p1 (age : Nat) : Prop := age ≥ 18

/-- 제70조제2항. 야간근로와 휴일근로의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem70p2
    (item1 : Prop) -- 18세 미만자의 동의가 있는 경우
    (item2 : Prop) -- 산후 1년이 지나지 아니한 여성의 동의가 있는 경우
    (item3 : Prop) -- 임신 중의 여성이 명시적으로 청구하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제2항. 야간근로와 휴일근로의 제한의 수치 요건 ‘18세 미만’. -/
abbrev bound70p2 (age : Nat) : Prop := age < 18

/-- 제72조. 갱내근로의 금지의 수치 요건 ‘18세 미만’. -/
abbrev bound72 (age : Nat) : Prop := age < 18

/-- 제74조제7항. 임산부의 보호의 수치 요건 ‘12주 이내’. -/
abbrev bound74p7n1 (weeks : Nat) : Prop := weeks ≤ 12

/-- 제74조제7항. 임산부의 보호의 수치 요건 ‘8시간 미만’. -/
abbrev bound74p7n2 (hours : Nat) : Prop := hours < 8

/-- 제75조. 육아 시간의 수치 요건 ‘1년 미만’. -/
abbrev bound75n1 (years : Nat) : Prop := years < 1

/-- 제75조. 육아 시간의 수치 요건 ‘30분 이상’. -/
abbrev bound75n2 (minutes : Nat) : Prop := minutes ≥ 30

/-- 제88조제2항. 고용노동부장관의 심사와 중재의 수치 요건 ‘1개월 이내’. -/
abbrev bound88p2 (months : Nat) : Prop := months ≤ 1

/-- 제89조제2항. 노동위원회의 심사와 중재의 수치 요건 ‘1개월 이내’. -/
abbrev bound89p2 (months : Nat) : Prop := months ≤ 1

/-- 제90조제2항. 도급 사업에 대한 예외의 수치 요건 ‘2명 이상’. -/
abbrev bound90p2 (persons : Nat) : Prop := persons ≥ 2

/-- 제93조. 취업규칙의 작성ㆍ신고의 수치 요건 ‘10명 이상’. -/
abbrev bound93 (persons : Nat) : Prop := persons ≥ 10

/-- 제107조제1항. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound107p1 (years : Nat) : Prop := years ≤ 5

/-- 제108조. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound108n1 (years : Nat) : Prop := years ≤ 3

/-- 제108조. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound108n2 (years : Nat) : Prop := years ≤ 5

/-- 제109조제1항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound109p1 (years : Nat) : Prop := years ≤ 3

/-- 제110조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem110
    (item1 : Prop) -- 제10조, 제22조제1항, 제26조, 제50조, 제51조의2제2항, 제52조제2항제1호, 제53조제1항ㆍ제2항, 같은 조 제4항 본문ㆍ제7항, 제54조, 제55조, 제59조제2항, 제60조제1항ㆍ제2항ㆍ제4항부터 제6항까지, 제64조제1항, 제69조, 제70조제1항ㆍ제2항, 제71조, 제74조제1항부터 제5항까지, 제75조, 제78조부터 제80조까지, 제82조, 제83조 및 제104조을 위반한 자
    (item2 : Prop) -- 제53조제5항에 따른 명령을 위반한 자
    : Prop :=
  item1 ∨ item2

/-- 제110조. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound110 (years : Nat) : Prop := years ≤ 2

/-- 제111조. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound111 (years : Nat) : Prop := years ≤ 1

/-- 제114조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem114
    (item1 : Prop) -- 제6조, 제16조, 제17조, 제20조, 제21조, 제22조제2항, 제47조, 제53조제4항 단서, 제60조제9항, 제67조제1항ㆍ제3항, 제70조제3항, 제73조, 제74조제6항, 제77조, 제94조, 제95조 및 제100조를 위반한 자
    (item2 : Prop) -- 제96조제2항에 따른 명령을 위반한 자
    : Prop :=
  item1 ∨ item2

/-- 제116조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem116p1
    (item1 : Prop) -- 사용자(사용자의 「민법」 제767조에 따른 친족 중 대통령령으로 정하는 사람이 해당 사업 또는 사업장의 근로자인 경우를 포함한다)가 제76조의2를 위반하여 직장 내 괴롭힘을 한 경우
    (item2 : Prop) -- 수급인이 제44조의4제6항을 위반하여 같은 조 제1항에 따라 지급받은 임금비용을 자신의 근로자에 대한 임금 지급 이외의 다른 용도로 사용한 경우
    : Prop :=
  item1 ∨ item2

/-- 제116조제2항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem116p2
    (item1 : Prop) -- 제13조에 따른 고용노동부장관, 노동위원회 또는 노동감독관의 요구가 있는 경우에 보고 또는 출석을 하지 아니하거나 거짓된 보고를 한 자
    (item2 : Prop) -- 제14조, 제39조, 제41조, 제42조, 제44조의4제1항ㆍ제4항ㆍ제5항, 제48조, 제66조, 제74조제7항ㆍ제9항, 제76조의3제2항ㆍ제4항ㆍ제5항ㆍ제7항, 제91조, 제93조, 제98조제2항 및 제99조를 위반한 자
    (item3 : Prop) -- 제51조의2제5항에 따른 임금보전방안을 신고하지 아니한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.LaborStandards
