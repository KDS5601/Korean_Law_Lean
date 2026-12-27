import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상업등기법 -/

namespace KoreanLaw.CommercialRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«상업등기» : LegalTerm .commercialRegistration :=
  ⟨"상업등기", "제2조제1호", "\"상업등기\"란 「상법」 또는 다른 법령에 따라 상인 또는 합자조합에 관한 일정한 사항을 등기부에 기록하는 것 또는 그 기록 자체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등기부» : LegalTerm .commercialRegistration :=
  ⟨"등기부", "제2조제2호", "\"등기부\"란 전산정보처리조직에 의하여 입력ㆍ처리된 등기정보자료를 대법원규칙으로 정하는 바에 따라 편성한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«등기부부본자료» : LegalTerm .commercialRegistration :=
  ⟨"등기부부본자료", "제2조제3호", "\"등기부부본자료\"(登記簿副本資料)란 등기부와 동일한 내용으로 보조기억장치에 기록된 자료를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«등기기록» : LegalTerm .commercialRegistration :=
  ⟨"등기기록", "제2조제4호", "\"등기기록\"이란 하나의 회사ㆍ합자조합ㆍ상호, 한 사람의 미성년자ㆍ법정대리인ㆍ지배인에 관한 등기정보자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 상업등기 신청의 접수 간주 시각. -/
abbrev deemedReceipt (storageTime receiptTime : Nat) : Prop := receiptTime = storageTime

/-- 제3조제2항. 등기를 마친 경우의 효력 발생 시각. -/
abbrev effect (completed : Prop) (receiptTime effectiveFrom : Nat) : Prop :=
  completed → effectiveFrom = receiptTime

/-- 제4조제1항. 등기소의 관할을 정하는 소재지. -/
def venue {Place : Type} (company : Bool) (headOffice businessOffice : Place) : Place :=
  if company then headOffice else businessOffice

/-- 제7조제1항. 등기사무의 정지 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p1
    (item1 : Prop) -- 「재난 및 안전관리 기본법」 제3조제1호의 재난이 발생한 경우
    (item2 : Prop) -- 정전 또는 정보통신망의 장애가 발생한 경우
    (item3 : Prop) -- 그 밖에 제1호 또는 제2호에 준하는 사유가 발생한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 등기관과 신청인의 관계에 따른 참여인 요건. -/
abbrev participants (personalCase currentOrFormerRelation : Prop) (eligibleAdults : Nat) : Prop :=
  personalCase ∨ currentOrFormerRelation → 2 ≤ eligibleAdults

/-- 제9조제2항. 등기관이 작성하는 조서의 기명날인 또는 서명. -/
abbrev record (prepared jointSeals jointSignatures : Prop) : Prop :=
  prepared ∧ (jointSeals ∨ jointSignatures)

/-- 제15조제1항. 등기기록 부속서류 열람의 범위. -/
abbrev inspection (paidFee supportingDocuments interestedPart : Prop) : Prop :=
  paidFee ∧ (supportingDocuments → interestedPart)

/-- 제16조제1항. 인감증명 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem16p1
    (item1 : Prop) -- 제25조에 따라 인감을 등기소에 제출한 사람
    (item2 : Prop) -- 지배인, 「채무자 회생 및 파산에 관한 법률」에 따른 파산관재인ㆍ파산관재인대리ㆍ관리인ㆍ보전관리인ㆍ관리인대리ㆍ국제도산관리인 및 국제도산관리인대리로서 그 인감을 등기소에 제출한 사람
    : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 등기의 신청 또는 촉탁. -/
abbrev filing (differentStatute partyApplication governmentRequest : Prop) : Prop :=
  ¬ differentStatute → partyApplication ∨ governmentRequest

/-- 제24조제1항. 등기신청의 방법 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 방문신청: 신청인 또는 그 대리인이 등기소에 출석하여 신청정보 및 첨부정보를 적은 서면을 제출하는 방법. 다만, 대리인이 변호사[법무법인, 법무법인(유한) 및 법무조합을 포함한다]나 법무사[법무사법인 및 법무사법인(유한)을 포함한다]인 경우에는 대법원규칙으로 정하는 사무원을 등기소에 출석하게 하여 그 서면을 제출할 수 있다.
    (item2 : Prop) -- 전자신청: 전산정보처리조직을 이용[이동통신단말장치에서 사용되는 애플리케이션(Application)을 통하여 이용하는 경우를 포함한다]하여 신청정보 및 첨부정보를 보내는 방법. 전자신청이 가능한 등기유형에 관한 사항과 전자신청의 방법은 대법원규칙으로 정한다.
    : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 인감의 제출 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem25p3
    (item1 : Prop) -- 촉탁에 따른 등기
    (item3 : Prop) -- 제38조제1항에 따른 상호의 가등기
    (item4 : Prop) -- 제39조제1항에 따른 본점이전에 관계된 상호의 가등기
    (item5 : Prop) -- 제47조제2항ㆍ제3항에 따른 미성년자의 등기
    (item6 : Prop) -- 제49조제2항 본문ㆍ제3항ㆍ제4항에 따른 법정대리인의 등기
    (item8 : Prop) -- 제63조제1항 또는 제71조제1항에 따른 본점 소재지에서 하는 해산등기
    : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제26조. 신청의 각하 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem26
    (item1 : Prop) -- 사건이 그 등기소의 관할이 아닌 경우
    (item2 : Prop) -- 사건이 등기할 사항이 아닌 경우
    (item3 : Prop) -- 사건이 그 등기소에 이미 등기되어 있는 경우
    (item4 : Prop) -- 신청할 권한이 없는 사람이 신청한 경우
    (item5 : Prop) -- 제24조제1항제1호에 따라 등기를 신청할 때에 신청인 또는 그 대리인이 출석하지 아니한 경우
    (item6 : Prop) -- 신청정보의 제공이 이 법과 대법원규칙으로 정한 방식에 맞지 아니한 경우
    (item7 : Prop) -- 제25조에 따라 인감을 제출하지 아니하거나 등기신청서 등 인감을 날인하여야 하는 서면에 찍힌 인감이 같은 조에 따라 제출된 인감과 다른 경우
    (item8 : Prop) -- 등기에 필요한 첨부정보를 제공하지 아니한 경우
    (item9 : Prop) -- 신청정보와 첨부정보 및 이와 관련된 등기기록(폐쇄한 등기기록을 포함한다)의 각 내용이 일치하지 아니한 경우
    (item10 : Prop) -- 등기할 사항에 무효 또는 취소의 원인이 있는 경우
    (item12 : Prop) -- 동시에 신청하여야 하는 다른 등기를 동시에 신청하지 아니한 경우
    (item13 : Prop) -- 사건이 제29조에 따라 등기할 수 없는 상호의 등기 또는 가등기를 목적으로 하는 경우
    (item14 : Prop) -- 사건이 법령의 규정에 따라 사용이 금지된 상호의 등기 또는 가등기를 목적으로 하는 경우
    (item15 : Prop) -- 상호등기가 말소된 회사가 상호의 등기에 앞서 다른 등기를 신청한 경우
    (item16 : Prop) -- 사건이 제38조제3항ㆍ제39조제2항 또는 제40조제1항 단서를 위반한 경우
    (item17 : Prop) -- 등록에 대한 등록면허세 또는 제22조제3항에 따른 수수료를 내지 아니하거나 등기신청과 관련하여 다른 법률에 따라 부과된 의무를 이행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item12
    ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제42조제1항. 상호의 가등기의 말소신청 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p1
    (item1 : Prop) -- 주식회사 또는 유한회사의 설립, 본점이전, 목적변경에 관계된 상호의 가등기의 경우에 상호를 변경하였을 때
    (item2 : Prop) -- 상호나 목적 또는 상호와 목적변경에 관계된 상호의 가등기의 경우에 본점을 다른 특별시ㆍ광역시ㆍ특별자치시ㆍ시 또는 군으로 이전하였을 때
    (item3 : Prop) -- 그 밖에 상호의 가등기가 필요 없게 되었을 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조. 상호의 가등기의 직권말소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43
    (item1 : Prop) -- 예정기간 내에 본등기를 하였을 때
    (item2 : Prop) -- 본등기를 하지 아니하고 예정기간을 지났을 때
    : Prop :=
  item1 ∨ item2

/-- 제77조. 말소등기의 신청 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem77
    (item1 : Prop) -- 제26조제1호부터 제3호까지에 해당하는 사유가 있는 경우
    (item2 : Prop) -- 등기된 사항에 무효의 원인이 있는 경우(소로써만 그 무효를 주장할 수 있는 경우는 제외한다)
    : Prop :=
  item1 ∨ item2

/-- 제78조제1항. 등기의 직권말소의 통지 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound78p1 (months : Nat) : Prop := months ≤ 1

/-- 제85조제2항. 등기관의 조치의 수치 요건 ‘3일 이내’. -/
abbrev bound85p2 (days : Nat) : Prop := days ≤ 3

/-- 제85조제3항. 등기관의 조치의 수치 요건 ‘3일 이내’. -/
abbrev bound85p3 (days : Nat) : Prop := days ≤ 3

end KoreanLaw.CommercialRegistration
