import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공탁법 -/

namespace KoreanLaw.CourtDeposit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제15조제1항. 설치 선언. -/
def «설치».«공탁금관리위원회» : Institution .courtDeposit :=
  ⟨"공탁금관리위원회", "제15조제1항", .required, "공탁금의 보관ㆍ관리 등과 관련된 다음 각 호의 사항을 효율적으로 처리하기 위하여 공탁금관리위원회(이하 \"위원회\"라 한다)를 설립한다.\n1. 공탁금을 보관하는 은행의 지정 심사 및 적격 심사\n2. 제19조에 따른 출연금 및 위원회 운영비의 심의ㆍ확정\n3. 그 밖에 대법원규칙으로 정하는 사항"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«사법서비스진흥기금운용심의회» : Institution .courtDeposit :=
  ⟨"사법서비스진흥기금운용심의회", "제32조제1항", .required, "기금의 관리ㆍ운용에 관한 다음 각 호의 사항을 심의하기 위하여 법원행정처에 사법서비스진흥기금운용심의회(이하 \"심의회\"라 한다)를 둔다.\n1. 기금의 관리 및 운용에 관한 주요 정책\n2. 「국가재정법」 제66조에 따른 기금운용계획안의 수립\n3. 「국가재정법」 제70조제2항에 따른 주요항목 지출금액의 변경\n4. 「국가재정법」 제85조의6제1항에 따른 기금 성과보고서 및 같은 법 제73조에 따른 기금 결산보고서의 작성\n5. 「국가재정법」 제79조에 따른 자산운용지침의 제정 및 개정\n6. 기금의 관리ㆍ운용에 관한 중요 사항으로서 대법원규칙으로 정하는 사항과 그 밖에 심의회의 위원장이 필요하다고 인정하여 부의하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 공탁서 제출과 지정기관 납입. -/
abbrev deposit (formPrepared submitted paidAfterSubmission designatedBank designatedWarehouse : Prop) : Prop :=
  formPrepared ∧ submitted ∧ paidAfterSubmission ∧ (designatedBank ∨ designatedWarehouse)

/-- 제7조. 보증금 대신 유가증권을 공탁한 경우 공탁자의 청구 대상. -/
abbrev depositorClaim (securityDeposit securitiesInLieu interest dividends : Prop) : Prop :=
  securityDeposit ∧ securitiesInLieu ∧ (interest ∨ dividends)

/-- 제8조. 보관료 청구 기준. -/
abbrev storageFee (amount usualForSameKind : Nat) : Prop := amount = usualForSameKind

/-- 제9조제1항. 공탁물 수령 시 권리 증명. -/
abbrev entitlement (seeksReceipt provedRight : Prop) : Prop := seeksReceipt → provedRight

/-- 제9조제2항. 공탁물의 수령ㆍ회수 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9p2
    (item1 : Prop) -- 「민법」 제489조에 따르는 경우
    (item2 : Prop) -- 착오로 공탁을 한 경우
    (item3 : Prop) -- 공탁의 원인이 소멸한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제1항. 공탁물 회수의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9a2p1
    (item1 : Prop) -- 공탁물의 수령인으로 지정된 자가 공탁물의 회수에 동의하거나 공탁물의 수령을 거절하는 의사를 공탁소에 통고한 경우
    (item2 : Prop) -- 공탁의 원인이 된 해당 형사사건에서 무죄판결이 확정되거나 불기소 결정(기소유예는 제외한다)이 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제10조. 반대급부의 증명과 공탁물 수령. -/
abbrev counterperformance (due proved received : Prop) : Prop := due ∧ received → proved

/-- 제12조제2항. 이의신청 방식. -/
abbrev objection (written filedAtDepositOffice : Prop) : Prop :=
  written ∧ filedAtDepositOffice

/-- 제13조제1항. 이유 있는 이의신청에 대한 조치. -/
abbrev upheld (wellFounded dispositionAsRequested notified : Prop) : Prop :=
  wellFounded → dispositionAsRequested ∧ notified

/-- 제13조제2항. 이유 없는 이의신청에 대한 송부. -/
abbrev forwarding (unfounded opinionAttached sentToCourt : Prop) (days : Nat) : Prop :=
  unfounded → opinionAttached ∧ sentToCourt ∧ days ≤ 5

/-- 제15조제2항. 공탁금관리위원회의 법인격. -/
def hasCorporatePersonality : Bool := true

/-- 제16조제3항. 공탁금관리위원회의 구성 등의 임기 연수. -/
def termYears16p3 : Nat := 2

/-- 제17조제1항. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems17p1
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 사무소의 소재지
    (item4 : Prop) -- 업무 및 그 집행
    (item5 : Prop) -- 재산 및 회계
    (item6 : Prop) -- 사무기구의 설치
    (item7 : Prop) -- 위원의 임명ㆍ위촉과 해임ㆍ해촉
    (item8 : Prop) -- 정관의 변경
    (item9 : Prop) -- 공고의 방법
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제37조제2항. 기금 지원 취소 및 반환 사유. -/
abbrev recovery (fraud otherMisconduct useOutsidePurpose : Prop) : Prop :=
  fraud ∨ otherMisconduct ∨ useOutsidePurpose

/-- 제39조제1항. 기금 결산상 이익금의 전액 적립. -/
abbrev reserve (surplus amountReserved : Nat) : Prop := amountReserved = surplus

/-- 제39조제2항. 결산상 손실금 중 적립금 부족액. -/
def shortfall (loss reserves : Nat) : Nat := loss - reserves

end KoreanLaw.CourtDeposit
