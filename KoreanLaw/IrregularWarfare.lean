import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 6ㆍ25전쟁 전후 적 지역에서 활동한 비정규군 공로자 보상에 관한 법률 -/

namespace KoreanLaw.IrregularWarfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«비정규군» : LegalTerm .irregularWarfare :=
  ⟨"비정규군", "제2조제1호", "“비정규군”이란 1948년 8월 15일부터 1953년 7월 27일까지의 기간 동안 「국군조직법」에 따른 국군이 아닌 신분으로 다음 각 목의 조직이나 부대에 소속되어 비정규전을 수행한 사람을 말한다.\n가. 미국 극동군사령부 주한연락처(Korea Liaison Office)\n나. 미군 8240부대(한국군 8250부대로 전환된 인원)\n다. 그 밖에 대통령령으로 정하는 조직 또는 부대"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비정규전» : LegalTerm .irregularWarfare :=
  ⟨"비정규전", "제2조제2호", "“비정규전”이란 적의 점령ㆍ지배ㆍ활동 지역(이하 “적 지역”이라 한다)으로 침투하여 수행한 적 병력살상, 주요시설 파괴, 화력유도 등 유격 또는 첩보수집 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공로자» : LegalTerm .irregularWarfare :=
  ⟨"공로자", "제2조제3호", "“공로자”란 비정규군으로서 특수하고 중대한 임무를 수행하였거나 특별한 희생을 하여 그 보상 필요성이 국민적 공감대를 얻어 제4조제1항에 따른 비정규군 공로자 보상심의위원회에서 공로자로 인정된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«유족» : LegalTerm .irregularWarfare :=
  ⟨"유족", "제2조제4호", "“유족”이란 공로자의 배우자 및 직계존비속을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«비정규군 공로자 보상심의위원회» : Institution .irregularWarfare :=
  ⟨"비정규군 공로자 보상심의위원회", "제4조제1항", .required, "공로자 또는 그 유족의 보상 등에 관한 다음 각 호의 사항을 심사ㆍ의결하기 위하여 국방부장관 소속으로 비정규군 공로자 보상심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 공로자 또는 그 유족에 해당되는지의 여부에 관한 사항\n2. 제3조 각 호 외의 부분 단서에 따른 이 법 적용대상자 결정에 관한 사항\n3. 공로자 또는 그 유족에 대한 제5조에 따른 공로금의 지급에 관한 사항\n4. 제18조에 따른 공로자 또는 그 유족 등으로 구성된 단체에 대한 재정지원\n5. 그 밖에 보상 등과 관련하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 공로금 신청 후 위원회의 지급 여부·금액 결정과 사실조사 지연 등 예외. -/
abbrev award (claimed reasonableDelay decidedAmountAndPayment : Prop) (monthsFromClaim : Nat) : Prop
    :=
  claimed ∧ ¬reasonableDelay → decidedAmountAndPayment ∧ monthsFromClaim ≤ 12

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제2항. 비정규군 공로자 보상심의위원회 중 ‘9명 이내’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조제1항. 지급결정 중 ‘1년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제2항. 지급결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 결정서의 송달 중 ‘1개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제1항. 재심의 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제2항. 결정전치주의 중 ‘60일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제1항. 공로금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 중복 보상의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.IrregularWarfare
