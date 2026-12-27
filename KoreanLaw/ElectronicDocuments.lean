import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자문서 및 전자거래 기본법 -/

namespace KoreanLaw.ElectronicDocuments

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .electronicDocuments :=
  ⟨"전자문서", "제2조제1호", "\"전자문서\"란 정보처리시스템에 의하여 전자적 형태로 작성ㆍ변환되거나 송신ㆍ수신 또는 저장된 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정보처리시스템» : LegalTerm .electronicDocuments :=
  ⟨"정보처리시스템", "제2조제2호", "\"정보처리시스템\"이란 전자문서의 작성ㆍ변환, 송신ㆍ수신 또는 저장을 위하여 이용되는 정보처리능력을 가진 전자적 장치 또는 체계를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«작성자» : LegalTerm .electronicDocuments :=
  ⟨"작성자", "제2조제3호", "\"작성자\"란 전자문서를 작성하여 송신하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수신자» : LegalTerm .electronicDocuments :=
  ⟨"수신자", "제2조제4호", "\"수신자\"란 작성자가 전자문서를 송신하는 상대방을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전자거래» : LegalTerm .electronicDocuments :=
  ⟨"전자거래", "제2조제5호", "\"전자거래\"란 재화나 용역을 거래할 때 그 전부 또는 일부가 전자문서 등 전자적 방식으로 처리되는 거래를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전자거래사업자» : LegalTerm .electronicDocuments :=
  ⟨"전자거래사업자", "제2조제6호", "\"전자거래사업자\"란 전자거래를 업(業)으로 하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전자거래이용자» : LegalTerm .electronicDocuments :=
  ⟨"전자거래이용자", "제2조제7호", "\"전자거래이용자\"란 전자거래를 이용하는 자로서 전자거래사업자 외의 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공인전자주소» : LegalTerm .electronicDocuments :=
  ⟨"공인전자주소", "제2조제8호", "\"공인전자주소\"란 전자문서를 송신하거나 수신하는 자를 식별하기 위하여 문자ㆍ숫자 등으로 구성되는 정보로서 제18조의4에 따라 등록된 주소를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공인전자문서센터» : LegalTerm .electronicDocuments :=
  ⟨"공인전자문서센터", "제2조제9호", "\"공인전자문서센터\"란 타인을 위하여 다음 각 목의 업무(이하 \"전자문서보관등\"이라 한다)를 하는 자로서 제31조의2제1항에 따라 지정받은 자를 말한다.\n가. 전자문서의 보관 또는 증명\n나. 그 밖에 전자문서 관련 업무"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«공인전자문서중계자» : LegalTerm .electronicDocuments :=
  ⟨"공인전자문서중계자", "제2조제10호", "\"공인전자문서중계자\"란 타인을 위하여 전자문서의 송신ㆍ수신 또는 중계(이하 \"전자문서유통\"이라 한다)를 하는 자로서 제31조의18에 따른 인증을 받은 자를 말한다."⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«전자문서ㆍ전자거래분쟁조정위원회» : Institution .electronicDocuments :=
  ⟨"전자문서ㆍ전자거래분쟁조정위원회", "제32조제1항", .required, "전자문서 및 전자거래에 관한 분쟁을 조정하기 위하여 전자문서ㆍ전자거래분쟁조정위원회(이하 이 장에서 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 전자문서 및 전자거래에 대한 적용 범위. -/
abbrev scope (electronicDocument electronicTransaction specialLaw : Prop) : Prop :=
  (electronicDocument ∨ electronicTransaction) ∧ ¬specialLaw

/-- 제4조제1항. 전자적 형태만을 이유로 한 효력 부인 금지. -/
abbrev legalEffect (electronicDocument deniedSolelyForElectronicForm : Prop) : Prop :=
  electronicDocument → ¬deniedSolelyForElectronicForm

/-- 제4조제2항. 영업 또는 사업으로 작성한 보증 의사 표시의 서면 간주. -/
abbrev guarantee (electronicDocument byGuarantorInBusiness expressesGuarantee treatedAsWritten : Prop) : Prop :=
  electronicDocument ∧ byGuarantorInBusiness ∧ expressesGuarantee → treatedAsWritten

/-- 제4조의2. 전자문서의 서면 인정 요건과 예외. -/
abbrev writtenForm (accessible originalForm reproducibleForm specialProvision electronicFormIncompatible : Prop) : Prop :=
  accessible ∧ (originalForm ∨ reproducibleForm) ∧ ¬specialProvision ∧ ¬electronicFormIncompatible

/-- 제4조의2. 전자문서의 서면요건 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems4a2
    (item1 : Prop) -- 전자문서의 내용을 열람할 수 있을 것
    (item2 : Prop) -- 전자문서가 작성ㆍ변환되거나 송신ㆍ수신 또는 저장된 때의 형태 또는 그와 같이 재현될 수 있는 형태로 보존되어 있을 것
    : Prop :=
  item1 ∧ item2

/-- 제5조제1항. 문서의 보관을 갈음할 수 있는 요건. -/
abbrev substituteStorage (treatedAsWritten hasTransmissionDetails detailsPreserved specialProvision : Prop) : Prop :=
  treatedAsWritten ∧ (hasTransmissionDetails → detailsPreserved) ∧ ¬specialProvision

/-- 제5조제1항. 전자문서의 보관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems5p1
    (item1 : Prop) -- 제4조의2에 따라 서면으로 보는 전자문서일 것
    (item2 : Prop) -- 전자문서의 작성자, 수신자 및 송신ㆍ수신 일시에 관한 사항이 포함되어 있는 경우에는 그 부분이 보존되어 있을 것
    : Prop :=
  item1 ∧ item2

/-- 제5조제2항. 전자화문서의 보관 요건. -/
abbrev digitizedStorage (meetsParagraphOneItems identicalContent identicalForm specialProvision : Prop) : Prop :=
  meetsParagraphOneItems ∧ identicalContent ∧ identicalForm ∧ ¬specialProvision

/-- 제5조제2항. 전자문서의 보관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems5p2
    (item1 : Prop) -- 전자화문서가 제1항 각 호의 요건을 모두 갖출 것
    (item2 : Prop) -- 전자화문서가 전자화대상문서와 그 내용 및 형태가 동일할 것
    : Prop :=
  item1 ∧ item2

/-- 제6조제1항. 전자문서의 송신 시점. -/
abbrev sent (enteredByAuthor enteredByAgent transmittedAfterEntryToReceivingSystem : Prop) : Prop :=
  (enteredByAuthor ∨ enteredByAgent) ∧ transmittedAfterEntryToReceivingSystem

/-- 제6조제2항. 수신용 정보처리시스템 지정 여부에 따른 수신 추정 시점. -/
abbrev presumedReceipt (designated enteredDesignated enteredOther retrieved printed enteredManaged : Prop) : Prop :=
  (designated ∧ (enteredDesignated ∨ (enteredOther ∧ (retrieved ∨ printed)))) ∨
  (¬designated ∧ enteredManaged)

/-- 제6조제2항. 송신ㆍ수신의 시기 및 장소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem6p2
    (item1 : Prop) -- 수신자가 전자문서를 수신할 정보처리시스템을 지정한 경우: 지정된 정보처리시스템에 입력된 때. 다만, 전자문서가 지정된 정보처리시스템이 아닌 정보처리시스템에 입력된 경우에는 수신자가 이를 검색 또는 출력한 때를 말한다.
    (item2 : Prop) -- 수신자가 전자문서를 수신할 정보처리시스템을 지정하지 아니한 경우: 수신자가 관리하는 정보처리시스템에 입력된 때
    : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 영업소 수에 따른 송신ㆍ수신 장소. -/
def location {Place : Type} (count : Nat) (habitual sole main : Place) : Place :=
  if count = 0 then habitual else if count = 1 then sole else main

/-- 제7조제1항. 작성자가 송신한 것으로 보는 경우 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p1
    (item1 : Prop) -- 작성자의 대리인에 의하여 송신된 전자문서
    (item2 : Prop) -- 자동으로 전자문서를 송신ㆍ수신하도록 구성된 컴퓨터프로그램이나 그 밖의 전자적 수단에 의하여 송신된 전자문서
    : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 작성자가 송신한 것으로 보는 경우 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p2
    (item1 : Prop) -- 전자문서가 작성자의 것이었는지를 확인하기 위하여 수신자가 미리 작성자와 합의한 절차를 따른 경우
    (item2 : Prop) -- 수신된 전자문서가 작성자 또는 그 대리인과의 관계에 의하여 수신자가 그것이 작성자 또는 그 대리인의 의사에 기한 것이라고 믿을 만한 정당한 이유가 있는 자에 의하여 송신된 경우
    : Prop :=
  item1 ∨ item2

/-- 제7조제3항. 작성자가 송신한 것으로 보는 경우 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p3
    (item1 : Prop) -- 수신자가 작성자로부터 전자문서가 작성자의 것이 아님을 통지받고 그에 따라 필요한 조치를 할 상당한 시간이 있었던 경우
    (item2 : Prop) -- 제2항제2호의 경우에 전자문서가 작성자의 것이 아님을 수신자가 알았던 경우 또는 상당한 주의를 하였거나 작성자와 합의된 절차를 따랐으면 알 수 있었을 경우
    : Prop :=
  item1 ∨ item2

/-- 제8조. 수신 문서별 독립 간주와 중복 송신 예외. -/
abbrev independence (received duplicateDetectableByAgreedProcedure duplicateDetectableWithDueCare : Prop) : Prop :=
  received ∧ ¬(duplicateDetectableByAgreedProcedure ∨ duplicateDetectableWithDueCare)

/-- 제9조. 수신 확인이 없는 경우 송신 철회. -/
abbrev withdrawal (explicitRequest periodExpired acknowledgedInTime mayWithdraw : Prop) : Prop :=
  explicitRequest ∧ periodExpired ∧ ¬acknowledgedInTime → mayWithdraw

/-- 제12조제1항. 개인정보 보호 시책. -/
abbrev privacy (government planned implemented : Prop) : Prop :=
  government → planned ∧ implemented

/-- 제13조제1항. 영업비밀 보호 시책. -/
abbrev tradeSecrets (government planned implemented : Prop) : Prop :=
  government → planned ∧ implemented

/-- 제28조제2항. 전자문서 및 전자거래 통계의 실태조사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28p2
    (item1 : Prop) -- 국가기관등
    (item2 : Prop) -- 전자거래사업자
    (item3 : Prop) -- 전자문서 또는 전자거래 관련 법인ㆍ단체
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2. 지원센터의 지정취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem30a2
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지원센터 지정을 받은 경우
    (item2 : Prop) -- 정당한 사유 없이 계속하여 2년 이상 사업추진실적이 없는 경우
    (item3 : Prop) -- 제30조제3항에 따른 지정기준에 적합하지 아니하게 된 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3. 공인전자문서센터의 결격사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a3
    (item1 : Prop) -- 임원 및 전자문서보관등을 직접 수행하는 직원으로서 대통령령으로 정하는 직원(이하 "임원등"이라 한다) 중 다음 각 목의 어느 하나에 해당하는 사람이 있는 자
    (item2 : Prop) -- 제31조의5제1항에 따라 지정이 취소되거나 제31조의19에 따라 인증이 취소된 날부터 2년이 지나지 아니한 자
    : Prop :=
  item1 ∨ item2

/-- 제31조의4. 시정명령 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a4
    (item1 : Prop) -- 제31조의2제4항에 따른 공인전자문서센터의 지정기준에 적합하지 아니하게 된 경우
    (item2 : Prop) -- 임원등이 제31조의3제1호 각 목의 어느 하나에 해당하게 된 경우
    (item3 : Prop) -- 제31조의8제1항을 위반하여 전자문서보관등 업무준칙의 신고를 하지 아니한 경우
    (item4 : Prop) -- 제31조의8제2항을 위반하여 전자문서보관등 업무준칙의 변경신고를 하지 아니한 경우
    (item5 : Prop) -- 제31조의9제1항을 위반하여 전자문서보관등의 서비스의 제공을 거부한 경우
    (item6 : Prop) -- 제31조의9제2항을 위반하여 이용자를 부당하게 차별한 경우
    (item7 : Prop) -- 제31조의9제3항을 위반하여 보관된 전자문서의 내용이 훼손되거나 변경되지 아니하도록 필요한 조치를 하지 아니한 경우
    (item8 : Prop) -- 공인전자문서센터의 업무수행의 방법 또는 절차가 부적절하여 전자문서의 보관ㆍ송신 또는 수신의 안전성이나 전자문서에 관한 증명의 정확성을 저해할 우려가 있는 경우
    (item9 : Prop) -- 제31조의16제2항을 위반하여 보험에 가입하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제31조의4. 시정명령의 수치 요건 ‘6개월 이내’. -/
abbrev bound31a4 (months : Nat) : Prop := months ≤ 6

/-- 제31조의5제1항. 지정취소 및 과징금 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a5p1
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 제31조의2제1항에 따른 지정을 받은 경우
    (item2 : Prop) -- 업무정지기간에 업무를 계속하여 수행한 경우
    (item3 : Prop) -- 제31조의2제1항에 따른 지정을 받은 날부터 1년 이상 업무를 시작하지 아니하거나 업무 시작 후 1년 이상 계속하여 전자문서보관등의 업무를 하지 아니한 경우
    (item4 : Prop) -- 제31조의4에 따른 시정명령을 그 정하여진 기간 이내에 이행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의5제1항. 지정취소 및 과징금의 수치 요건 ‘1년 이내’. -/
abbrev bound31a5p1 (years : Nat) : Prop := years ≤ 1

/-- 제31조의6제2항. 공인전자문서센터를 통한 보관의 효력 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a6p2
    (item1 : Prop) -- 전자화대상문서가 구겨지거나 노후화되어 전자화문서의 가독성을 확보할 수 없는 경우
    (item2 : Prop) -- 제5조제2항 단서에 해당하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제31조의8제1항. 전자문서보관등 업무준칙의 신고 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems31a8p1
    (item1 : Prop) -- 업무의 종류
    (item2 : Prop) -- 업무의 수행방법 및 수행절차
    (item3 : Prop) -- 전자문서보관등의 서비스의 이용조건 및 이용요금
    (item4 : Prop) -- 그 밖에 업무수행에 필요한 것으로서 과학기술정보통신부령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제31조의14제1항. 공인전자문서센터 영업의 양도ㆍ양수 등의 수치 요건 ‘60일 전까지’. -/
abbrev bound31a14p1 (days : Nat) : Prop := days ≥ 60

/-- 제31조의14제3항. 공인전자문서센터 영업의 양도ㆍ양수 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound31a14p3 (months : Nat) : Prop := months ≤ 1

/-- 제31조의15제1항. 전자문서보관등 영업의 폐지의 수치 요건 ‘60일 전까지’. -/
abbrev bound31a15p1 (days : Nat) : Prop := days ≥ 60

/-- 제31조의15제3항. 전자문서보관등 영업의 폐지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a15p3
    (item1 : Prop) -- 제2항 단서에 따른 신고를 받은 경우
    (item2 : Prop) -- 제31조의5에 따라 공인전자문서센터의 지정을 취소한 경우
    (item3 : Prop) -- 그 밖에 공인전자문서센터가 전자문서보관등의 업무를 수행하지 못할 부득이한 사유가 발생한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의19. 공인전자문서중계자의 인증취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a19
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 제31조의18제1항에 따른 인증을 받은 경우
    (item2 : Prop) -- 제31조의18제2항에 따른 공인전자문서중계자의 인증요건을 갖추지 못하게 된 경우
    : Prop :=
  item1 ∨ item2

/-- 제31조의23. 시정명령 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a23
    (item1 : Prop) -- 제31조의18제4항에 따른 업무준칙을 위반한 경우
    (item2 : Prop) -- 공인전자문서중계자의 업무수행의 방법 또는 절차가 부적절하여 전자문서유통의 안정성과 신뢰성을 현저하게 해칠 우려가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제31조의23. 시정명령의 수치 요건 ‘6개월 이내’. -/
abbrev bound31a23 (months : Nat) : Prop := months ≤ 6

/-- 제32조제2항. 전자문서ㆍ전자거래분쟁조정위원회의 설치 및 구성 등의 수치 요건 ‘15명 이상’. -/
abbrev bound32p2n1 (persons : Nat) : Prop := persons ≥ 15

/-- 제32조제2항. 전자문서ㆍ전자거래분쟁조정위원회의 설치 및 구성 등의 수치 요건 ‘50명 이하’. -/
abbrev bound32p2n2 (persons : Nat) : Prop := persons ≤ 50

/-- 제32조제3항. 전자문서ㆍ전자거래분쟁조정위원회의 설치 및 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem32p3
    (item1 : Prop) -- 대학이나 공인된 연구기관에서 부교수급 이상 또는 이에 상당하는 직(職)에 있거나 있었던 사람으로서 전자문서 또는 전자거래 관련 분야를 전공한 사람
    (item2 : Prop) -- 4급 이상 공무원(고위공무원단에 속하는 일반직공무원을 포함한다) 또는 이에 상당하는 공공기관의 직에 있거나 있었던 사람으로서 전자문서 또는 전자거래 업무에 관한 경험이 있는 사람
    (item3 : Prop) -- 판사ㆍ검사 또는 변호사의 자격이 있는 사람
    (item4 : Prop) -- 「비영리민간단체 지원법」 제2조에 따른 비영리민간단체에서 추천한 사람
    (item5 : Prop) -- 그 밖에 전자문서 또는 전자거래와 분쟁조정에 관한 학식과 경험이 있는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제4항. 전자문서ㆍ전자거래분쟁조정위원회의 설치 및 구성 등의 임기 연수. -/
def termYears32p4 : Nat := 3

/-- 제32조제5항. 전자문서ㆍ전자거래분쟁조정위원회의 설치 및 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem32p5
    (item1 : Prop) -- 자격정지 이상의 형을 선고받은 경우
    (item2 : Prop) -- 심신장애로 인하여 직무를 수행할 수 없게 된 경우
    (item3 : Prop) -- 직무와 관련된 비위사실이 있는 경우
    (item4 : Prop) -- 직무태만이나 품위손상으로 인하여 위원으로 적합하지 아니하다고 인정되는 경우
    (item5 : Prop) -- 제32조의2제1항 각 호의 어느 하나 또는 같은 조 제2항 전단에 해당하는 데에도 불구하고 회피하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem32a2p1
    (item1 : Prop) -- 위원이나 그 배우자 또는 배우자였던 사람이 사건의 당사자가 되거나 사건의 당사자와 공동권리자ㆍ공동의무자의 관계에 있는 경우
    (item2 : Prop) -- 위원이 사건의 당사자와 친족이거나 친족이었던 경우
    (item3 : Prop) -- 위원이 해당 사건에 관하여 증언이나 감정(鑑定)을 한 경우
    (item4 : Prop) -- 위원이 해당 사건에 관하여 당사자의 대리인으로서 관여하거나 관여하였던 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 분쟁의 조정의 수치 요건 ‘3명 이내’. -/
abbrev bound33p2 (persons : Nat) : Prop := persons ≤ 3

/-- 제33조제3항. 분쟁의 조정의 수치 요건 ‘1명 이상’. -/
abbrev bound33p3 (persons : Nat) : Prop := persons ≥ 1

/-- 제33조제4항. 분쟁의 조정의 수치 요건 ‘45일 이내’. -/
abbrev bound33p4 (days : Nat) : Prop := days ≤ 45

/-- 제33조제6항. 분쟁의 조정의 수치 요건 ‘15일 이내’. -/
abbrev bound33p6n1 (days : Nat) : Prop := days ≤ 15

/-- 제33조제6항. 분쟁의 조정의 수치 요건 ‘15일 이내’. -/
abbrev bound33p6n2 (days : Nat) : Prop := days ≤ 15

/-- 제34조의2제1항. 조정의 거부와 중지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem34a2p1
    (item1 : Prop) -- 다른 법률에 따라 분쟁조정이 완료된 경우
    (item2 : Prop) -- 사건의 성질상 위원회에서 조정하는 것이 적합하지 아니하다고 인정되는 경우
    (item3 : Prop) -- 부정한 목적으로 분쟁의 조정을 신청한 것으로 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 조정의 성립 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem35p1
    (item1 : Prop) -- 제33조제4항에 따른 조정안에 대하여 당사자가 동의한 경우
    (item2 : Prop) -- 당사자가 위원회에 조정합의서를 제출한 경우
    : Prop :=
  item1 ∨ item2

/-- 제36조. 조정의 불성립 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem36
    (item1 : Prop) -- 분쟁조정의 신청이 취하되거나 당사자 어느 한 쪽이 분쟁의 조정에 응하지 아니하는 경우
    (item2 : Prop) -- 당사자가 위원회의 조정안을 거부한 경우
    : Prop :=
  item1 ∨ item2

/-- 제41조. 청문 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem41
    (item1 : Prop) -- 제30조의2에 따라 지원센터의 지정을 취소하려는 경우
    (item2 : Prop) -- 제31조의5제1항에 따라 공인전자문서센터의 지정을 취소하려는 경우
    (item3 : Prop) -- 제31조의19에 따라 공인전자문서중계자의 인증을 취소하려는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 적용 시의 공무원 의제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42
    (item1 : Prop) -- 공인전자문서센터의 임원 또는 직원
    (item2 : Prop) -- 위원회의 위원 중 공무원이 아닌 위원
    : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43p1
    (item1 : Prop) -- 제31조의12제1항을 위반하여 공인전자문서센터에 보관된 전자문서나 그 밖의 관련 정보를 위조 또는 변조하거나 위조 또는 변조된 정보를 행사한 자
    (item2 : Prop) -- 제31조의12제2항을 위반하여 공인전자문서센터의 정보처리시스템에 거짓 정보나 부정한 명령을 입력하는 등의 방법으로 제31조의7제2항에 따른 증명서가 거짓으로 발급되게 한 자
    : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 벌칙의 수치 요건 ‘10년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop := years ≤ 10

/-- 제44조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44
    (item1 : Prop) -- 제31조의12제3항을 위반하여 공인전자문서센터에 보관된 전자문서나 그 밖의 관련 정보를 멸실 또는 훼손하거나 그 비밀을 침해한 자
    (item2 : Prop) -- 제31조의12제4항을 위반하여 직무상 알게 된 전자문서의 내용이나 그 밖의 관련 정보의 내용을 누설하거나 자신이 이용하거나 제3자로 하여금 이용하게 한 공인전자문서센터의 임원 또는 직원이거나 임원 또는 직원이었던 자
    (item3 : Prop) -- 제37조의2를 위반하여 직무상 알게 된 비밀을 타인에게 누설하거나 직무상 목적 외의 용도로 사용한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound44 (years : Nat) : Prop := years ≤ 5

/-- 제46조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p1
    (item1 : Prop) -- 제18조의6을 위반하여 공인전자주소를 수집ㆍ판매하거나 제공한 자
    (item2 : Prop) -- 제18조의7을 위반하여 수신자의 공인전자주소에 영리 또는 홍보를 목적으로 광고를 송신한 자
    (item3 : Prop) -- 제31조의9제4항을 위반하여 전자문서나 그 밖의 관련 정보를 제공ㆍ공개 등을 한 공인전자문서센터
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p2
    (item2 : Prop) -- 제31조의8제1항을 위반하여 전자문서보관등 업무준칙의 신고를 하지 아니한 자
    (item3 : Prop) -- 제31조의8제2항을 위반하여 전자문서보관등 업무준칙의 변경신고를 하지 아니한 자
    (item4 : Prop) -- 제31조의8제3항에 따른 전자문서보관등 업무준칙의 변경에 관한 명령을 이행하지 아니한 자
    (item5 : Prop) -- 제31조의8제4항을 위반하여 시설 또는 장비의 변경신고를 하지 아니한 자
    (item6 : Prop) -- 제31조의9제1항을 위반하여 정당한 사유 없이 전자문서보관등의 서비스의 제공을 거부한 자
    (item7 : Prop) -- 제31조의9제2항을 위반하여 이용자를 부당하게 차별한 자
    (item8 : Prop) -- 제31조의9제3항을 위반하여 공인전자문서센터에 보관된 전자문서의 내용이 훼손되거나 변경되지 아니하도록 필요한 조치를 하지 아니한 자
    (item9 : Prop) -- 제31조의10제1항 또는 제2항을 위반하여 점검을 받지 아니한 자
    (item10 : Prop) -- 제31조의11제1항에 따른 자료제출이나 보고를 하지 아니한 자, 거짓 자료를 제출하거나 거짓 보고를 한 자 또는 관계 공무원의 출입이나 검사를 거부ㆍ방해 또는 기피한 자
    (item11 : Prop) -- 제31조의14제1항 후단을 위반하여 전자문서보관등 영업의 양도 또는 합병을 이용자에게 통지하지 아니한 자
    (item12 : Prop) -- 제31조의14제3항을 위반하여 공인전자문서센터의 지위승계 사실을 신고하지 아니한 자
    (item13 : Prop) -- 제31조의15제1항을 위반하여 전자문서보관등 영업의 폐지를 이용자에게 통지하지 아니하거나 그 사실을 과학기술정보통신부장관에게 신고하지 아니한 자
    (item14 : Prop) -- 제31조의15제2항을 위반하여 보관문서등을 인계하지 아니하거나 신고하지 아니한 자
    (item15 : Prop) -- 제31조의16제2항을 위반하여 보험에 가입하지 아니한 자
    (item18 : Prop) -- 제38조제1항을 위반하여 공인전자문서센터 또는 이와 유사한 명칭을 사용한 자
    (item19 : Prop) -- 제38조제2항을 위반하여 공인전자문서중계자 또는 이와 유사한 명칭을 사용한 자
    (item20 : Prop) -- 제38조제3항을 위반하여 공인전자주소 또는 이와 유사한 명칭을 사용한 자
    : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12
    ∨ item13 ∨ item14 ∨ item15 ∨ item18 ∨ item19 ∨ item20

end KoreanLaw.ElectronicDocuments
