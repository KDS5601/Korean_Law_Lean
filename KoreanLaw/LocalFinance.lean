import KoreanLaw.Core

/-! 지방재정법 -/

namespace KoreanLaw.LocalFinance

/-- 제6조제1항. 회계연도 시작일과 종료일. -/
def fiscalStart : Nat × Nat := (1, 1)
def fiscalEnd : Nat × Nat := (12, 31)

/-- 제7조제1항. 해당 회계연도 세입에 의한 충당. -/
abbrev financing (expenseYear revenueYear : Nat) : Prop := expenseYear = revenueYear

/-- 제9조제1항. 회계의 구분. -/
inductive Account where
  | general | special
  deriving Repr, DecidableEq

/-- 제9조제3항. 특별회계의 존속기한과 예외. -/
abbrev specialAccount (mandatedByAct specifiedInOrdinance : Prop) (years : Nat) : Prop :=
  ¬ mandatedByAct → specifiedInOrdinance ∧ years ≤ 5

/-- 제17조제1항. 기부 또는 보조의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem17p1
    (item1 : Prop) -- 법률에 규정이 있는 경우
    (item2 : Prop) -- 국고 보조 재원(財源)에 의한 것으로서 국가가 지정한 경우
    (item3 : Prop) -- 용도가 지정된 기부금의 경우
    (item4 : Prop) -- 보조금을 지출하지 아니하면 사업을 수행할 수 없는 경우로서 지방자치단체가 권장하는 사업을 위하여 필요하다고 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 기부 또는 보조의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem17p2
    (item1 : Prop) -- 그 목적과 설립이 법령 또는 법령의 근거에 따라 그 지방자치단체의 조례에 정하여진 기관
    (item2 : Prop) -- 지방자치단체를 회원으로 하는 공익법인
    : Prop :=
  item1 ∨ item2

/-- 제27조의2제2항. 지방재정관리위원회의 수치 요건 ‘15명 이내’. -/
abbrev bound27a2p2 (persons : Nat) : Prop := persons ≤ 15

/-- 제27조의2제5항. 지방재정관리위원회의 수치 요건 ‘1회 이상’. -/
abbrev bound27a2p5 (times : Nat) : Prop := times ≥ 1

/-- 제28조의2제2항. 지방세 감면의 제한 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28a2p2
    (item1 : Prop) -- 기존 지방세 감면의 축소 또는 폐지
    (item2 : Prop) -- 국고보조사업의 국고 부담비율 상향조정
    (item3 : Prop) -- 지방자치단체 예산지원 등 그 밖에 지방재정 보전을 위하여 필요한 사항
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 중기지방재정계획의 계획기간과 지방의회 제출. -/
abbrev financialPlan (startsNextFiscalYear submittedWithBudget : Prop) (years : Nat) : Prop :=
  startsNextFiscalYear ∧ 5 ≤ years ∧ submittedWithBudget

/-- 제33조제3항. 중기지방재정계획의 수립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems33p3
    (item1 : Prop) -- 재정운용의 기본방향과 목표
    (item2 : Prop) -- 중장기 재정여건과 재정규모전망
    (item3 : Prop) -- 관련 국가계획 및 지역계획 중 해당 사항
    (item4 : Prop) -- 분야별 재원배분계획
    (item5 : Prop) -- 예산과 기금별 운용방향
    (item6 : Prop) -- 의무지출(법령 등에 따라 지출과 지출규모가 결정되는 지출 및 이자지출을 말하며 그 구체적인 범위는 대통령령으로 정한다. 이하 같다)의 증가율 및 산출내역과 재량지출(의무지출 외의 지출을 말한다. 이하 같다)의 증가율에 대한 분야별 전망과 근거 및 관리계획
    (item7 : Prop) -- 제59조에 따른 지역통합재정통계의 전망과 근거
    (item8 : Prop) -- 통합재정수지[일반회계, 특별회계 및 기금을 통합한 재정통계로서 순(純) 수입에서 순 지출을 뺀 금액을 말한다] 전망과 관리방안
    (item9 : Prop) -- 투자심사와 지방채 발행 대상사업
    (item10 : Prop) -- 그 밖에 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제37조의2제1항. 타당성조사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37a2p1
    (item1 : Prop) -- 「국가재정법」 제38조제1항에 따른 예비타당성조사를 실시한 경우
    (item2 : Prop) -- 「국가재정법」 제38조제5항에 따른 사업계획 적정성 검토를 받은 경우
    (item3 : Prop) -- 「공공기관의 운영에 관한 법률」 제40조제3항 각 호 외의 부분 본문에 따른 예비타당성조사를 실시한 경우
    (item4 : Prop) -- 「사회기반시설에 대한 민간투자법」 제9조제1항에 따라 제안된 사업으로서 해당 사업에 대한 제안내용을 다음 각 목의 어느 하나에 해당하는 기관에서 대통령령으로 정하는 바에 따라 검토 및 적격성 조사를 실시한 경우
    (item5 : Prop) -- 그 밖에 제1호부터 제4호까지에 따른 조사 또는 검토와 유사한 절차를 이미 거친 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조의3제2항. 지방재정투자심사위원회의 수치 요건 ‘15명 이내’. -/
abbrev bound37a3p2 (persons : Nat) : Prop := persons ≤ 15

/-- 제37조의3제5항. 지방재정투자심사위원회의 수치 요건 ‘3년 이내’. -/
abbrev bound37a3p5 (years : Nat) : Prop := years ≤ 3

/-- 제37조의3제6항. 지방재정투자심사위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37a3p6
    (item1 : Prop) -- 위원 또는 위원과 친족관계에 있는 자가 해당 심의 대상 안건에 관하여 이해관계가 있는 경우
    (item2 : Prop) -- 위원이 속한 기관이 해당 심의 대상 안건과 관련하여 용역ㆍ자문을 수행하는 등 이해관계가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 계속비 등의 수치 요건 ‘5년 이내’. -/
abbrev bound42p2 (years : Nat) : Prop := years ≤ 5

/-- 제42조제3항. 계속비 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p3
    (item1 : Prop) -- 시급하게 추진하여야 하는 사업으로서 「재난 및 안전관리 기본법」 제3조제1호의 재난(이하 "재난"이라 한다) 복구사업
    (item2 : Prop) -- 중단 없이 이행하여야 하는 사업
    : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 채무부담행위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44p1
    (item1 : Prop) -- 법령이나 조례에 따른 것
    (item2 : Prop) -- 세출예산ㆍ명시이월비 또는 계속비 총액 범위의 것
    : Prop :=
  item1 ∨ item2

/-- 제44조의2제2항. 예산안의 첨부서류 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems44a2p2
    (item1 : Prop) -- 행정안전부령으로 정하는 재정지표
    (item2 : Prop) -- 통합부채[「지방공기업법」에 따른 지방공기업(이하 "지방공기업"이라 한다) 및 「지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률」에 따른 출자기관ㆍ출연기관(이하 "지방자치단체 출자ㆍ출연기관"이라 한다)의 부채를 포함한 부채를 말한다. 이하 같다]
    (item3 : Prop) -- 우발부채(보증ㆍ협약 등에 따라 지방자치단체의 부채로 바뀔 가능성이 있는 것을 말한다. 이하 같다)
    (item4 : Prop) -- 의무지출과 재량지출의 비중
    (item5 : Prop) -- 재정운용 관련 감사원 등의 감사결과
    (item6 : Prop) -- 지방교부세 감액사항
    (item7 : Prop) -- 재정분석 및 재정진단 내용
    (item8 : Prop) -- 지방세지출현황
    (item9 : Prop) -- 그 밖에 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제44조의2제3항. 예산안의 첨부서류의 수치 요건 ‘10일 이내’. -/
abbrev bound44a2p3 (days : Nat) : Prop := days ≤ 10

/-- 제49조제2항. 예산의 전용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem49p2
    (item1 : Prop) -- 예산에 계상되지 아니한 사업을 추진하는 경우
    (item2 : Prop) -- 지방의회가 의결한 취지와 다르게 사업 예산을 집행하는 경우
    (item3 : Prop) -- 그 밖에 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제2항. 세출예산의 이월 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem50p2
    (item1 : Prop) -- 회계연도 내에 지출원인행위를 하고 불가피한 사유로 회계연도 내에 지출하지 못한 경비와 지출하지 아니한 그 부대 경비
    (item2 : Prop) -- 지출원인행위를 위하여 입찰공고를 한 경비 중 입찰공고 후 지출원인행위를 할 때까지 오랜 기간이 걸리는 경우로서 대통령령으로 정하는 경비
    (item3 : Prop) -- 공익ㆍ공공 사업의 시행에 필요한 손실보상비로서 대통령령으로 정하는 경비
    (item4 : Prop) -- 경상적 성격의 경비로서 대통령령으로 정하는 경비
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제3항. 재정분석 및 재정진단 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem55p3
    (item1 : Prop) -- 제1항에 따른 재정분석 결과 재정의 건전성과 효율성 등이 현저히 떨어지는 지방자치단체
    (item2 : Prop) -- 제2항에 따른 점검 결과 재정위험 수준이 대통령령으로 정하는 기준을 초과하는 지방자치단체
    : Prop :=
  item1 ∨ item2

/-- 제55조제5항. 재정분석 및 재정진단 등의 수치 요건 ‘3개월 이내’. -/
abbrev bound55p5 (months : Nat) : Prop := months ≤ 3

/-- 제55조의3제7항. 재정위기단체 등의 의무 등의 수치 요건 ‘2회 이상’. -/
abbrev bound55a3p7 (times : Nat) : Prop := times ≥ 2

/-- 제60조제1항. 지방재정 운용상황의 공시 등의 수치 요건 ‘2개월 이내’. -/
abbrev bound60p1 (months : Nat) : Prop := months ≤ 2

/-- 제60조제6항. 지방재정 운용상황의 공시 등의 수치 요건 ‘5일 이내’. -/
abbrev bound60p6 (days : Nat) : Prop := days ≤ 5

/-- 제60조의3제1항. 긴급재정관리단체의 지정 및 해제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem60a3p1
    (item1 : Prop) -- 제55조의2에 따라 재정위기단체로 지정된 지방자치단체가 제55조의3에 따른 재정건전화계획을 3년간 이행하였음에도 불구하고 재정위기단체로 지정된 때부터 3년이 지난 날 또는 그 이후의 지방자치단체의 재정위험 수준이 재정위기단체로 지정된 때보다 대통령령으로 정하는 수준 이하로 악화된 경우
    (item2 : Prop) -- 소속 공무원의 인건비를 30일 이상 지급하지 못한 경우
    (item3 : Prop) -- 상환일이 도래한 채무의 원금 또는 이자에 대한 상환을 60일 이상 이행하지 못한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의3제6항. 긴급재정관리단체의 지정 및 해제의 수치 요건 ‘60일 이내’. -/
abbrev bound60a3p6 (days : Nat) : Prop := days ≤ 60

/-- 제60조의6제6항. 긴급재정관리계획의 이행 등의 수치 요건 ‘2회 이상’. -/
abbrev bound60a6p6 (times : Nat) : Prop := times ≥ 2

/-- 제60조의7제2항. 긴급재정관리단체의 예산안 편성 등의 수치 요건 ‘60일 이내’. -/
abbrev bound60a7p2 (days : Nat) : Prop := days ≤ 60

/-- 제60조의7제5항. 긴급재정관리단체의 예산안 편성 등의 수치 요건 ‘15일 이내’. -/
abbrev bound60a7p5 (days : Nat) : Prop := days ≤ 15

end KoreanLaw.LocalFinance
