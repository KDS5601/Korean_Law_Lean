import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방회계법 -/

namespace KoreanLaw.LocalAccounting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .localAccounting :=
  ⟨"중앙관서의 장", "제2조", "이 법에서 \"중앙관서의 장\"이란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 「헌법」이나 「정부조직법」, 그 밖의 법률에 따라 설치된 중앙행정기관의 장\n2. 국회사무총장, 법원행정처장, 헌법재판소사무처장 및 중앙선거관리위원회사무총장"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 정의 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem2
    (item1 : Prop) -- 「헌법」이나 「정부조직법」, 그 밖의 법률에 따라 설치된 중앙행정기관의 장
    (item2 : Prop) -- 국회사무총장, 법원행정처장, 헌법재판소사무처장 및 중앙선거관리위원회사무총장
    : Prop :=
  item1 ∨ item2

/-- 제3조. 적용 대상. -/
abbrev scope (generalAccount specialAccount statutoryFund : Prop) : Prop :=
  generalAccount ∨ specialAccount ∨ statutoryFund

/-- 제5조. 회계처리 원칙. -/
abbrev accounting (objectiveData evidence fairness sufficientInformation simple clear : Prop) : Prop :=
  objectiveData ∧ evidence ∧ fairness ∧ sufficientInformation ∧ simple ∧ clear

/-- 제6조제1항. 회계연도 시작일과 종료일. -/
def fiscalStart : Nat × Nat := (1, 1)
def fiscalEnd : Nat × Nat := (12, 31)

/-- 제7조제1항. 출납 폐쇄기한 및 출납사무 완결기한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p1
    (item1 : Prop) -- 회계연도 말에 계약 이행이 완료되어 회계연도 내에 지출하기가 곤란한 경우
    (item2 : Prop) -- 국가나 다른 지방자치단체 등으로부터 자금이 교부되지 아니하여 회계연도 내에 지출하기가 곤란한 경우
    (item3 : Prop) -- 그 밖에 해당 회계연도 내에 지출 또는 수입 처리하기가 곤란한 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 회계처리 방식. -/
abbrev method (accrual doubleEntry : Prop) : Prop := accrual ∧ doubleEntry

/-- 제13조제3항. 지방회계 등에 대한 전문기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 제1항에 따른 지정기준에 맞지 아니하게 된 경우
    (item3 : Prop) -- 이 법이나 다른 법령을 위반하여 전문기관으로서의 업무를 수행하는 것이 적당하지 아니하다고 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 지방회계 등에 대한 전문기관의 지정 등의 수치 요건 ‘6개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop := months ≤ 6

/-- 제14조제1항. 연간 결산에 통합하는 범위. -/
abbrev consolidated (generalAccount specialAccounts funds : Prop) : Prop :=
  generalAccount ∧ specialAccounts ∧ funds

/-- 제14조제1항. 검사 의뢰. -/
abbrev inspection (requested appointedByCouncil : Prop) : Prop :=
  requested ∧ appointedByCouncil

/-- 제14조제5항. 결산의 수행의 수치 요건 ‘5일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop := days ≤ 5

/-- 제15조. 결산서의 구성. -/
abbrev report (overview budgetAccounts financialStatementsIncludingNotes performance : Prop) : Prop :=
  overview ∧ budgetAccounts ∧ financialStatementsIncludingNotes ∧ performance

/-- 제15조. 재무제표의 구성. -/
abbrev statements (position operations netAssetsChange : Prop) : Prop :=
  position ∧ operations ∧ netAssetsChange

/-- 제19조. 결산상 잉여금의 처리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem19
    (item1 : Prop) -- 다른 법률에 따라 용도가 정하여진 금액
    (item2 : Prop) -- 「지방재정법」 제50조에 따른 이월금
    : Prop :=
  item1 ∨ item2

/-- 제23조. 징수관의 현금출납 겸직 금지. -/
abbrev collection (collector cashHandling exceptionByDecree : Prop) : Prop :=
  ¬ exceptionByDecree → ¬ (collector ∧ cashHandling)

/-- 제36조. 재무관·지출원·현금출납의 겸직 제한. -/
abbrev separation (finance disbursement cashHandling exceptionByDecree : Prop) : Prop :=
  ¬ exceptionByDecree → ¬ (finance ∧ disbursement) ∧ ¬ (finance ∧ cashHandling) ∧
    ¬ (disbursement ∧ cashHandling)

/-- 제38조제1항. 금고의 설치 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38p1
    (item1 : Prop) -- 「농업협동조합법」 제2조제1호에 따른 조합 중 신용사업을 하는 조합
    (item2 : Prop) -- 「수산업협동조합법」 제2조제4호에 따른 조합 중 신용사업을 하는 조합
    (item3 : Prop) -- 「산림조합법」 제2조제1호에 따른 조합 중 신용사업을 하는 조합
    (item4 : Prop) -- 「새마을금고법」 제2조제1항에 따른 새마을금고
    (item5 : Prop) -- 「신용협동조합법」 제2조제1호에 따른 신용협동조합
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제2항. 내부통제의 절차와 방법. -/
abbrev controls (procedures methods : Prop) : Prop := procedures ∧ methods

/-- 제52조. 회계장부 비치 및 보고. -/
abbrev books (maintained recorded managed reported : Prop) : Prop :=
  maintained ∧ recorded ∧ managed ∧ reported

/-- 제55조. 예외에 해당하지 않을 때 선택 가능한 10원 미만 끝수 처리. -/
def discardRemainder (won : Nat) : Nat := (won / 10) * 10

end KoreanLaw.LocalAccounting
