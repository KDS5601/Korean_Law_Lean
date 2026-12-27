import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가를 당사자로 하는 계약에 관한 법률 -/

namespace KoreanLaw.NationalContracts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제29조제1항. 설치 선언. -/
def «설치».«국가계약분쟁조정위원회» : Institution .nationalContracts :=
  ⟨"국가계약분쟁조정위원회", "제29조제1항", .required, "국가를 당사자로 하는 계약에서 발생하는 분쟁을 심사ㆍ조정하게 하기 위하여 재정경제부에 국가계약분쟁조정위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국제입찰에 따른 정부조달계약의 범위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem4p1
    (item1 : Prop) -- 재판매(再販賣)나 판매를 위한 생산에 필요한 물품이나 용역을 조달하는 경우
    (item2 : Prop) -- 「중소기업제품 구매촉진 및 판로지원에 관한 법률」에 따라 중소기업제품을 제조ㆍ구매하는 경우
    (item3 : Prop) -- 「양곡관리법」, 「농수산물 유통 및 가격안정에 관한 법률」 및 「축산법」에 따른 농ㆍ수ㆍ축산물을 구매하는 경우
    (item4 : Prop) -- 그 밖에 정부조달협정에 규정된 내용으로서 대통령령으로 정한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제1항. 계약의 기본 원칙. -/
abbrev agreement (equalStanding mutualConsent goodFaith : Prop) : Prop :=
  equalStanding ∧ mutualConsent ∧ goodFaith

/-- 제5조제4항. 부당한 특약 등의 무효. -/
abbrev unfairTerms (unfair validTerm : Prop) : Prop := unfair → ¬ validTerm

/-- 제7조제1항. 경쟁 방식의 원칙. -/
abbrev competition (exceptionApplies openBidding : Prop) : Prop :=
  ¬ exceptionApplies → openBidding

/-- 제8조제1항. 입찰에 관한 공고 또는 통지. -/
abbrev notice (bidding announced notified : Prop) : Prop := bidding → announced ∨ notified

/-- 제10조제2항. 경쟁입찰에서의 낙찰자 결정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10p2
    (item1 : Prop) -- 충분한 계약이행 능력이 있다고 인정되는 자로서 최저가격으로 입찰한 자
    (item2 : Prop) -- 입찰공고나 입찰설명서에 명기된 평가기준에 따라 국가에 가장 유리하게 입찰한 자
    (item3 : Prop) -- 그 밖에 계약의 성질, 규모 등을 고려하여 대통령령으로 특별히 기준을 정한 경우에는 그 기준에 가장 적합하게 입찰한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 계약서 작성 시 계약 확정의 기명날인 또는 서명. -/
abbrev execution (officialSealed officialSigned partySealed partySigned : Prop) : Prop :=
  (officialSealed ∨ officialSigned) ∧ (partySealed ∨ partySigned)

/-- 제15조제1항. 대가 지급에 앞선 검사 원칙. -/
abbrev payment (exempt paid priorInspection priorReport : Prop) : Prop :=
  ¬ exempt ∧ paid → priorInspection ∨ priorReport

/-- 제23조제1항. 개산계약 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23p1
    (item1 : Prop) -- 개발시제품(開發試製品)의 제조계약
    (item2 : Prop) -- 시험ㆍ조사ㆍ연구 용역계약
    (item3 : Prop) -- 「공공기관의 운영에 관한 법률」에 따른 공공기관과의 관계 법령에 따른 위탁 또는 대행 계약
    (item4 : Prop) -- 시간적 여유가 없는 긴급한 재해복구를 위한 계약
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 부정당업자의 입찰 참가자격 제한 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27p1
    (item1 : Prop) -- 계약을 이행할 때에 부실ㆍ조잡 또는 부당하게 하거나 부정한 행위를 한 자
    (item2 : Prop) -- 경쟁입찰, 계약 체결 또는 이행 과정에서 입찰자 또는 계약상대자 간에 서로 상의하여 미리 입찰가격, 수주 물량 또는 계약의 내용 등을 협정하였거나 특정인의 낙찰 또는 납품대상자 선정을 위하여 담합한 자
    (item3 : Prop) -- 「건설산업기본법」, 「전기공사업법」, 「정보통신공사업법」, 「소프트웨어 진흥법」 및 그 밖의 다른 법률에 따른 하도급에 관한 제한규정을 위반(하도급통지의무위반의 경우는 제외한다)하여 하도급한 자 및 발주관서의 승인 없이 하도급을 하거나 발주관서의 승인을 얻은 하도급조건을 변경한 자
    (item4 : Prop) -- 사기, 그 밖의 부정한 행위로 입찰ㆍ낙찰 또는 계약의 체결ㆍ이행 과정에서 국가에 손해를 끼친 자
    (item5 : Prop) -- 「독점규제 및 공정거래에 관한 법률」 또는 「하도급거래 공정화에 관한 법률」을 위반하여 공정거래위원회로부터 입찰참가자격 제한의 요청이 있는 자
    (item6 : Prop) -- 「대ㆍ중소기업 상생협력 촉진에 관한 법률」 제28조의2제2항에 따라 중소벤처기업부장관으로부터 입찰참가자격 제한의 요청이 있는 자
    (item7 : Prop) -- 입찰ㆍ낙찰 또는 계약의 체결ㆍ이행과 관련하여 관계 공무원(제29조제1항에 따른 국가계약분쟁조정위원회, 「건설기술 진흥법」에 따른 중앙건설기술심의위원회ㆍ특별건설기술심의위원회 및 기술자문위원회, 그 밖에 대통령령으로 정하는 위원회의 위원을 포함한다)에게 뇌물을 준 자
    (item8 : Prop) -- 계약을 이행할 때에 「산업안전보건법」에 따른 안전ㆍ보건 조치 규정을 위반하여 근로자에게 대통령령으로 정하는 기준에 따른 사망 등 중대한 위해를 가한 자
    (item9 : Prop) -- 그 밖에 다음 각 목의 어느 하나에 해당하는 자로서 대통령령으로 정하는 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제27조제1항. 부정당업자의 입찰 참가자격 제한 등의 수치 요건 ‘2년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop := years ≤ 2

/-- 제27조의2제1항. 과징금 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27a2p1
    (item1 : Prop) -- 부정당업자의 위반행위가 예견할 수 없음이 명백한 경제여건 변화에 기인하는 등 부정당업자의 책임이 경미한 경우로서 대통령령으로 정하는 경우: 위반행위와 관련된 계약의 계약금액(계약을 체결하지 아니한 경우에는 추정가격을 말한다)의 100분의 10에 해당하는 금액
    (item2 : Prop) -- 입찰 참가자격 제한으로 유효한 경쟁입찰이 명백히 성립되지 아니하는 경우로서 대통령령으로 정하는 경우: 위반행위와 관련된 계약의 계약금액(계약을 체결하지 아니한 경우에는 추정가격을 말한다)의 100분의 30에 해당하는 금액
    : Prop :=
  item1 ∨ item2

/-- 제27조의4제2항. 하도급대금 직불조건부 입찰참가의 수치 요건 ‘1년 이내’. -/
abbrev bound27a4p2 (years : Nat) : Prop := years ≤ 1

/-- 제28조제1항. 이의신청 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28p1
    (item1 : Prop) -- 제4조제1항의 국제입찰에 따른 정부조달계약의 범위와 관련된 사항
    (item1a2 : Prop) -- 제5조제3항에 따른 부당한 특약등과 관련된 사항
    (item2 : Prop) -- 제7조에 따른 입찰 참가자격과 관련된 사항
    (item3 : Prop) -- 제8조에 따른 입찰 공고 등과 관련된 사항
    (item4 : Prop) -- 제10조제2항에 따른 낙찰자 결정과 관련된 사항
    (item5 : Prop) -- 그 밖에 대통령령으로 정하는 사항
    : Prop :=
  item1 ∨ item1a2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제2항. 이의신청의 수치 요건 ‘30일 이내’. -/
abbrev bound28p2n1 (days : Nat) : Prop := days ≤ 30

/-- 제28조제2항. 이의신청의 수치 요건 ‘25일 이내’. -/
abbrev bound28p2n2 (days : Nat) : Prop := days ≤ 25

/-- 제28조제3항. 이의신청의 수치 요건 ‘15일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop := days ≤ 15

/-- 제28조제4항. 이의신청의 수치 요건 ‘30일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop := days ≤ 30

/-- 제28조의2제2항. 분쟁해결방법의 합의 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28a2p2
    (item1 : Prop) -- 제29조에 따른 국가계약분쟁조정위원회의 조정
    (item2 : Prop) -- 「중재법」에 따른 중재
    : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 국가계약분쟁조정위원회의 수치 요건 ‘15명 이내’. -/
abbrev bound29p2 (persons : Nat) : Prop := persons ≤ 15

/-- 제29조제3항. 국가계약분쟁조정위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem29p3
    (item1 : Prop) -- 「고등교육법」에 따른 대학에서 법학ㆍ재정학ㆍ무역학 또는 회계학의 부교수 이상의 직에 5년 이상 근무한 경력이 있는 사람
    (item2 : Prop) -- 변호사의 자격을 가진 사람으로서 그 자격과 관련된 업무에 5년 이상 재직 중이거나 재직한 사람
    (item3 : Prop) -- 정부의 회계 및 조달계약 업무에 관한 학식과 경험이 풍부한 사람으로서 제1호 또는 제2호의 기준에 상당하다고 인정되는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제4항. 국가계약분쟁조정위원회의 임기 연수. -/
def termYears29p4 : Nat := 2

/-- 제31조제1항. 심사ㆍ조정의 수치 요건 ‘50일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop := days ≤ 50

/-- 제31조제3항. 심사ㆍ조정의 수치 요건 ‘15일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop := days ≤ 15

end KoreanLaw.NationalContracts
