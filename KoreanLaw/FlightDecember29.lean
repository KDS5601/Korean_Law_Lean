import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법 -/

namespace KoreanLaw.FlightDecember29

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«12ㆍ29여객기참사» : LegalTerm .flightDecember29 :=
  ⟨"12ㆍ29여객기참사", "제2조제1호", "“12ㆍ29여객기참사”란 2024년 12월 29일 전남광주통합특별시 무안군 망운면 무안국제공항에서 발생한 제주항공 2216편 여객기 사고로 인하여 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .flightDecember29 :=
  ⟨"희생자", "제2조제2호", "“희생자”란 12ㆍ29여객기참사 당시 해당 여객기에 탑승한 사람 중 사망한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .flightDecember29 :=
  ⟨"피해자", "제2조제3호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 12ㆍ29여객기참사 당시 해당 여객기에 탑승한 사람 중 희생자 외의 사람\n나. 희생자의 배우자(사실상의 배우자를 포함한다. 이하 같다)ㆍ직계존비속ㆍ형제자매(이하 “유가족”이라 한다)\n다. 가목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해지역» : LegalTerm .flightDecember29 :=
  ⟨"피해지역", "제2조제4호", "“피해지역”이란 12ㆍ29여객기참사로 희생자와 피해자가 다수 발생한 전남광주통합특별시를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유가족단체» : LegalTerm .flightDecember29 :=
  ⟨"유가족단체", "제2조제5호", "“유가족단체”란 대통령령으로 정하는 바에 따라 유가족으로 구성된 단체를 말한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«12ㆍ29여객기참사 피해자 지원 및 희생자 추모위원회» : Institution .flightDecember29 :=
  ⟨"12ㆍ29여객기참사 피해자 지원 및 희생자 추모위원회", "제25조제1항", .required, "이 법에 따른 피해자 지원 및 희생자 추모사업 등에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 12ㆍ29여객기참사 피해자 지원 및 희생자 추모위원회(이하 “지원ㆍ추모위원회”라 한다)를 둔다."⟩

/-- 제25조제7항. 설치 선언. -/
def «설치».«희생자 추모사업 분과위원회» : Institution .flightDecember29 :=
  ⟨"희생자 추모사업 분과위원회", "제25조제7항", .required, "지원ㆍ추모위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 피해자 지원 분과위원회와 희생자 추모사업 분과위원회를 둔다."⟩

/-- 제25조제7항. 설치 선언. -/
def «설치».«피해자 지원 분과위원회» : Institution .flightDecember29 :=
  ⟨"피해자 지원 분과위원회", "제25조제7항", .required, "지원ㆍ추모위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 피해자 지원 분과위원회와 희생자 추모사업 분과위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호. 사고 발생일과 편명. -/
def date : Nat × Nat × Nat := (2024, 12, 29)
def flightNumber : Nat := 2216

/-- 제2조제2호. 참사 당시 해당 여객기에 탑승한 사람 중 사망한 사람. -/
abbrev deceasedVictim (onBoard died : Prop) := onBoard ∧ died

/-- 제2조제3호. 배우자는 사실상 배우자를 포함한다. -/
abbrev relative (spouseOrDeFactoSpouse directAncestorOrDescendant sibling : Prop) :=
  spouseOrDeFactoSpouse ∨ directAncestorOrDescendant ∨ sibling
abbrev affected (survivingOccupant relativeOfDeceased relativeOfSurvivor : Prop) :=
  survivingOccupant ∨ relativeOfDeceased ∨ relativeOfSurvivor

/-- 제5조제1항. 열거한 방법으로 공연히 한 명예훼손 또는 모욕. -/
abbrev secondaryHarm (listedMethod publicly defamation insult : Prop) :=
  listedMethod ∧ publicly ∧ (defamation ∨ insult)

/-- 제6조. 법문에 명시된 우선 적용 범위. -/
abbrev priority (reliefOrSupportRelatedToDisaster thisActHasPriority : Prop) :=
  reliefOrSupportRelatedToDisaster → thisActHasPriority

/-- 제7조제1항. 피해 회복 지원 대책의 세 범위. -/
abbrev recovery (physical psychological economic : Prop) := physical ∧ psychological ∧ economic

/-- 제10조제1항. 생활지원금등의 구분. -/
inductive Support where
  | living | medical
  deriving Repr, DecidableEq

/-- 제11조제1항. 특별지원금을 지급할 수 있는 희생자의 연령 요건. -/
abbrev specialSupport (deceased : Prop) (age : Nat) := deceased ∧ age < 15

/-- 제14조제1항. 시행 후 치유휴직 신청기간(년). -/
def applicationYears (exceptionByDecree : Bool) := if exceptionByDecree then 3 else 1

/-- 제14조제2항. 치유휴직 기간과 별도의 연장 기간(개월). -/
abbrev leaveDuration (initial extra : Nat) (extensionByDecree : Prop) :=
  initial ≤ 6 ∧ (extra = 0 ∨ (extensionByDecree ∧ extra ≤ 6))

/-- 제14조제3항. 사업 계속이 불가능한 경우의 단서를 둔 해고·불이익 금지. -/
abbrev leaveProtection (businessCanContinue adverseBecauseOfLeave dismissalDuringLeave : Prop) :=
  businessCanContinue → ¬ adverseBecauseOfLeave ∧ ¬ dismissalDuringLeave

/-- 제23조제2항. 유가족단체 의견 청취와 자문위원 위촉. -/
abbrev advisoryGroup (members : Nat) (familiesHeard appointedByChair : Prop) :=
  members ≤ 20 ∧ familiesHeard ∧ appointedByChair

/-- 제25조제3항·제4항. 지원ㆍ추모위원회의 두 위원장과 정원. -/
abbrev committee (total chairs : Nat) (primeMinister designatedCivilian : Prop) :=
  chairs = 2 ∧ chairs ≤ total ∧ total ≤ 20 ∧ primeMinister ∧ designatedCivilian

/-- 제38조제1항. 부정 수급 또는 다른 사람이 부정 수급하게 한 경우의 상한. -/
def imprisonmentMaxYears : Nat := 5
def fineMaxWon : Nat := 50000000

end KoreanLaw.FlightDecember29
