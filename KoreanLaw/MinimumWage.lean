import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 최저임금법 -/

namespace KoreanLaw.MinimumWage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«근로자» : LegalTerm .minimumWage :=
  ⟨"근로자", "제2조", "이 법에서 \"근로자\", \"사용자\" 및 \"임금\"이란 「근로기준법」 제2조에 따른 근로자, 사용자 및 임금을 말한다."⟩

/-- 제2조. 정의 선언. -/
def «정의».«사용자» : LegalTerm .minimumWage :=
  ⟨"사용자", "제2조", "이 법에서 \"근로자\", \"사용자\" 및 \"임금\"이란 「근로기준법」 제2조에 따른 근로자, 사용자 및 임금을 말한다."⟩

/-- 제2조. 정의 선언. -/
def «정의».«임금» : LegalTerm .minimumWage :=
  ⟨"임금", "제2조", "이 법에서 \"근로자\", \"사용자\" 및 \"임금\"이란 「근로기준법」 제2조에 따른 근로자, 사용자 및 임금을 말한다."⟩

/-- 제12조. 설치 선언. -/
def «설치».«최저임금위원회» : Institution .minimumWage :=
  ⟨"최저임금위원회", "제12조", .required, "최저임금에 관한 심의와 그 밖에 최저임금에 관한 중요 사항을 심의하기 위하여 고용노동부에 최저임금위원회를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .minimumWage :=
  ⟨"전문위원회", "제19조제1항", .optional, "위원회는 필요하다고 인정하면 사업의 종류별 또는 특정 사항별로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 근로자를 사용하는 사업의 적용 범위. -/
abbrev scope (employsWorkers onlyCohabitingRelatives domesticServant : Prop) : Prop :=
  employsWorkers ∧ ¬ onlyCohabitingRelatives ∧ ¬ domesticServant

/-- 제4조제1항. 최저임금 결정 시 고려 요소. -/
abbrev considerations (livingCosts comparableWages productivity incomeDistribution : Prop) : Prop :=
  livingCosts ∧ comparableWages ∧ productivity ∧ incomeDistribution

/-- 제5조제1항. 최저임금액의 단위와 시간급 병기. -/
inductive PayPeriod where
  | hour | day | week | month
  deriving Repr, DecidableEq
abbrev hourlyDisplay (unit : PayPeriod) (hourlyShown : Prop) : Prop :=
  unit ≠ .hour → hourlyShown

/-- 제5조제2항. 최저임금액의 수치 요건 ‘1년 이상’. -/
abbrev bound5p2n1 (years : Nat) : Prop := years ≥ 1

/-- 제5조제2항. 최저임금액의 수치 요건 ‘3개월 이내’. -/
abbrev bound5p2n2 (months : Nat) : Prop := months ≤ 3

/-- 제6조제1항. 최저임금 적용 근로자에 대한 임금 지급. -/
abbrev minimumPay (wage minimum : Nat) : Prop := minimum ≤ wage

/-- 제6조제2항. 최저임금을 이유로 한 임금 인하 금지. -/
abbrev noReduction (dueToMinimumWage : Prop) (previous current : Nat) : Prop :=
  dueToMinimumWage → previous ≤ current

/-- 제6조제3항. 최저임금 미달 계약 부분에 대한 임금액. -/
def effectiveWage (agreed minimum : Nat) : Nat := max agreed minimum

/-- 제6조제4항. 최저임금의 효력 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem6p4
    (item1 : Prop) -- 「근로기준법」 제2조제1항제8호에 따른 소정(所定)근로시간(이하 "소정근로시간"이라 한다) 또는 소정의 근로일에 대하여 지급하는 임금 외의 임금으로서 고용노동부령으로 정하는 임금
    (item2 : Prop) -- 상여금, 그 밖에 이에 준하는 것으로서 고용노동부령으로 정하는 임금의 월 지급액 중 해당 연도 시간급 최저임금액을 기준으로 산정된 월 환산액의 100분의 25에 해당하는 부분
    (item3 : Prop) -- 식비, 숙박비, 교통비 등 근로자의 생활 보조 또는 복리후생을 위한 성질의 임금으로서 다음 각 목의 어느 하나에 해당하는 것
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 최저임금의 효력의 수치 요건 ‘1회 이상’. -/
abbrev bound6p4 (times : Nat) : Prop := times ≥ 1

/-- 제6조제6항. 최저임금의 효력 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem6p6
    (item1 : Prop) -- 근로자가 자기의 사정으로 소정근로시간 또는 소정의 근로일의 근로를 하지 아니한 경우
    (item2 : Prop) -- 사용자가 정당한 이유로 근로자에게 소정근로시간 또는 소정의 근로일의 근로를 시키지 아니한 경우
    : Prop :=
  item1 ∨ item2

/-- 제7조. 최저임금의 적용 제외 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7
    (item1 : Prop) -- 정신장애나 신체장애로 근로능력이 현저히 낮은 사람
    (item2 : Prop) -- 그 밖에 최저임금을 적용하는 것이 적당하지 아니하다고 인정되는 사람
    : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 최저임금 결정 기한. -/
def decisionDeadline : Nat × Nat := (8, 5)

/-- 제8조제2항. 최저임금의 결정의 수치 요건 ‘90일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop := days ≤ 90

/-- 제8조제3항. 최저임금의 결정의 수치 요건 ‘20일 이내’. -/
abbrev bound8p3n1 (days : Nat) : Prop := days ≤ 20

/-- 제8조제3항. 최저임금의 결정의 수치 요건 ‘10일 이상’. -/
abbrev bound8p3n2 (days : Nat) : Prop := days ≥ 10

/-- 제9조제2항. 최저임금안에 대한 이의 제기의 수치 요건 ‘10일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop := days ≤ 10

/-- 제10조제1항. 결정 후 고시. -/
abbrev notice (decided publishedWithoutDelay : Prop) : Prop := decided → publishedWithoutDelay

/-- 제10조제2항. 별도로 정하지 않은 경우의 효력 발생일. -/
def defaultStart (year : Nat) : Nat × Nat × Nat := (year + 1, 1, 1)

/-- 제14조제3항. 위원회의 구성 등의 임기 연수. -/
def termYears14p3 : Nat := 3

/-- 제16조제1항. 특별위원의 수치 요건 ‘3명 이내’. -/
abbrev bound16p1 (persons : Nat) : Prop := persons ≤ 3

/-- 제17조제4항. 회의의 수치 요건 ‘2회 이상’. -/
abbrev bound17p4 (times : Nat) : Prop := times ≥ 2

/-- 제19조제3항. 전문위원회의 수치 요건 ‘5명 이내’. -/
abbrev bound19p3 (persons : Nat) : Prop := persons ≤ 5

/-- 제20조제2항. 사무국의 수치 요건 ‘3명 이내’. -/
abbrev bound20p2 (persons : Nat) : Prop := persons ≤ 3

/-- 제28조제1항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop := years ≤ 3

/-- 제28조제2항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop := years ≤ 2

/-- 제31조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31p1
    (item1 : Prop) -- 제11조를 위반하여 근로자에게 해당 최저임금을 같은 조에서 규정한 방법으로 널리 알리지 아니한 자
    (item2 : Prop) -- 제25조에 따른 임금에 관한 사항의 보고를 하지 아니하거나 거짓 보고를 한 자
    (item3 : Prop) -- 제26조제2항에 따른 노동감독관의 요구 또는 검사를 거부ㆍ방해 또는 기피하거나 질문에 대하여 거짓 진술을 한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제3항. 과태료의 수치 요건 ‘30일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop := days ≤ 30

end KoreanLaw.MinimumWage
