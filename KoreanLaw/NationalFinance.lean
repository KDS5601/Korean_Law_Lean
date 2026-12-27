import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가재정법 -/

namespace KoreanLaw.NationalFinance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 정의 선언. -/
def «정의».«독립기관» : LegalTerm .nationalFinance :=
  ⟨"독립기관", "제6조제1항", "이 법에서 “독립기관”이라 함은 국회ㆍ대법원ㆍ헌법재판소 및 중앙선거관리위원회를 말한다."⟩

/-- 제6조제2항. 정의 선언. -/
def «정의».«중앙관서» : LegalTerm .nationalFinance :=
  ⟨"중앙관서", "제6조제2항", "이 법에서 “중앙관서”라 함은 「헌법」 또는 「정부조직법」 그 밖의 법률에 따라 설치된 중앙행정기관을 말한다."⟩

/-- 제74조제1항. 설치 선언. -/
def «설치».«기금운용심의회» : Institution .nationalFinance :=
  ⟨"기금운용심의회", "제74조제1항", .qualified, "기금관리주체는 기금의 관리ㆍ운용에 관한 중요한 사항을 심의하기 위하여 기금별로 기금운용심의회(이하 “심의회”라 한다)를 설치하여야 한다. 다만, 심의회를 설치할 필요가 없다고 인정되는 기금의 경우에는 기획예산처장관과 협의하여 설치하지 아니할 수 있다."⟩

/-- 제76조제1항. 설치 선언. -/
def «설치».«자산운용위원회» : Institution .nationalFinance :=
  ⟨"자산운용위원회", "제76조제1항", .qualified, "기금관리주체는 자산운용에 관한 중요한 사항을 심의하기 위하여 다른 법률에서 따로 정하는 경우를 제외하고는 심의회에 자산운용위원회(이하 “자산운용위원회”라 한다)를 설치하여야 한다. 다만, 「외국환거래법」 제13조에 따른 외국환평형기금이나 기획예산처장관과 협의하여 자산운용위원회를 설치할 필요가 없다고 인정되는 기금의 경우에는 자산운용위원회를 설치하지 아니할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 회계연도 시작일과 종료일. -/
def fiscalStart : Nat × Nat := (1, 1)
def fiscalEnd : Nat × Nat := (12, 31)

/-- 제3조. 회계연도 독립의 원칙. -/
abbrev annualFunding (coveredByCurrentRevenue coveredByCurrentReceipts : Prop) : Prop :=
  coveredByCurrentRevenue ∨ coveredByCurrentReceipts

/-- 제4조제1항. 회계의 구분. -/
inductive Account where
  | general | special
  deriving Repr, DecidableEq

/-- 제5조제1항. 기금 설치에 필요한 공통 요건. -/
abbrev fundCreation (created specificPurpose flexibleFundingNeeded establishedByAct : Prop) : Prop :=
  created → specificPurpose ∧ flexibleFundingNeeded ∧ establishedByAct

/-- 제7조제1항. 국가재정운용계획의 수립 등의 수치 요건 ‘120일 전까지’. -/
abbrev bound7p1 (days : Nat) : Prop := days ≥ 120

/-- 제7조제2항. 국가재정운용계획의 수립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7p2
    (item1 : Prop) -- 재정운용의 기본방향과 목표 및 그 이행방안
    (item2 : Prop) -- 중기 재정전망 및 근거
    (item3 : Prop) -- 분야별 재원배분계획 및 투자방향
    (item4 : Prop) -- 재정규모증가율 및 그 근거
    (item4a2 : Prop) -- 의무지출(재정지출 중 법률에 따라 지출의무가 발생하고 법령에 따라 지출규모가 결정되는 법정지출 및 이자지출을 말하며, 그 구체적인 범위는 대통령령으로 정한다)의 증가율 및 산출내역
    (item4a3 : Prop) -- 재량지출(재정지출에서 의무지출을 제외한 지출을 말한다)의 증가율에 대한 분야별 전망과 근거 및 관리계획
    (item4a4 : Prop) -- 세입ㆍ세외수입ㆍ기금수입 등 재정수입의 증가율 및 그 근거
    (item5 : Prop) -- 조세부담률 및 국민부담률 전망
    (item6 : Prop) -- 통합재정수지[일반회계, 특별회계 및 기금을 통합한 재정통계로서 순(純) 수입에서 순 지출을 뺀 금액을 말한다. 이하 같다] 전망과 관리계획. 다만, 통합재정수지에서 제외되는 기금은 국제기구에서 권고하는 기준에 준하여 대통령령으로 정한다.
    (item8 : Prop) -- 그 밖에 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4a2 ∧ item4a3 ∧ item4a4 ∧ item5 ∧ item6 ∧ item8

/-- 제7조제4항. 국가재정운용계획의 수립 등의 주기 중 ‘5년마다’. -/
def intervalYears7p4 : Nat := 5

/-- 제8조의2제3항. 전문적인 조사ㆍ연구기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8a2p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 제1항에 따른 지정기준에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 제1항에 따른 업무를 적정하게 수행하지 아니하는 등 수행하는 업무가 그 지정의 목적을 벗어난 것으로 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 재정정보의 공표의 수치 요건 ‘1회 이상’. -/
abbrev bound9p1 (times : Nat) : Prop := times ≥ 1

/-- 제9조의2. 재정 관련 자료의 제출의 수치 요건 ‘120일 전까지’. -/
abbrev bound9a2 (days : Nat) : Prop := days ≥ 120

/-- 제15조. 특별회계 및 기금의 통합ㆍ폐지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem15
    (item1 : Prop) -- 설치목적을 달성한 경우
    (item2 : Prop) -- 설치목적의 달성이 불가능하다고 판단되는 경우
    (item3 : Prop) -- 특별회계와 기금 간 또는 특별회계 및 기금 상호 간에 유사하거나 중복되게 설치된 경우
    (item4 : Prop) -- 그 밖에 재정운용의 효율성 및 투명성을 높이기 위하여 일반회계에서 통합 운용하는 것이 바람직하다고 판단되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 세입과 세출의 범위. -/
abbrev grossBudget (receipts payments revenue expenditure : Nat) : Prop :=
  revenue = receipts ∧ expenditure = payments

/-- 제17조제2항. 예산총계주의의 예외. -/
abbrev inclusion (article53 article90p1 article90p6 revenueIncluded spendingIncluded : Prop) : Prop :=
  ¬(article53 ∨ article90p1 ∨ article90p6) → revenueIncluded ∧ spendingIncluded

/-- 제19조. 예산의 구성. -/
inductive BudgetPart where
  | generalProvisions | revenueAndExpenditure | continuingExpenses
  | specifiedCarryover | treasuryObligations
  deriving Repr, DecidableEq

/-- 제23조제2항. 계속비의 수치 요건 ‘5년 이내’. -/
abbrev bound23p2n1 (years : Nat) : Prop := years ≤ 5

/-- 제23조제2항. 계속비의 수치 요건 ‘10년 이내’. -/
abbrev bound23p2n2 (years : Nat) : Prop := years ≤ 10

/-- 제33조. 예산안 승인과 국회 제출 기한. -/
abbrev budgetSubmission (presidentialApproval submittedToAssembly : Prop) (daysBeforeYear : Nat) : Prop :=
  presidentialApproval ∧ submittedToAssembly ∧ 120 ≤ daysBeforeYear

/-- 제37조제3항. 총액계상의 수치 요건 ‘3개월 이내’. -/
abbrev bound37p3 (months : Nat) : Prop := months ≤ 3

/-- 제38조제1항. 예비타당성조사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38p1
    (item1 : Prop) -- 건설공사가 포함된 사업. 다만, 「과학기술기본법」 제12조의3제1항에 따른 구축형 연구개발사업 중 해당 연구개발의 수행에 필수적인 시설물의 건설공사가 포함된 사업은 제외한다.
    (item2 : Prop) -- 「지능정보화 기본법」 제14조제1항에 따른 지능정보화 사업
    (item4 : Prop) -- 그 밖에 「과학기술기본법」 제11조에 따른 국가연구개발사업이 아닌 사업으로서 사회복지, 보건, 교육, 노동, 문화 및 관광, 환경 보호, 농림해양수산, 산업ㆍ중소기업 분야의 사업
    : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제38조제2항. 예비타당성조사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38p2
    (item1 : Prop) -- 공공청사, 교정시설, 초ㆍ중등 교육시설의 신ㆍ증축 사업
    (item2 : Prop) -- 「국가유산기본법」 제3조에 따른 국가유산 복원사업
    (item3 : Prop) -- 국가안보와 관계되거나 보안이 필요한 국방 관련 사업
    (item4 : Prop) -- 남북교류협력과 관계되거나 국가 간 협약ㆍ조약에 따라 추진하는 사업
    (item5 : Prop) -- 도로 유지보수, 노후 상수도 개량 등 기존 시설의 효용 증진을 위한 단순개량 및 유지보수사업
    (item6 : Prop) -- 「재난 및 안전관리기본법」 제3조제1호에 따른 재난(이하 "재난"이라 한다)복구 지원, 시설 안전성 확보, 보건ㆍ식품 안전 문제 등으로 시급한 추진이 필요한 사업
    (item7 : Prop) -- 재난예방을 위하여 시급한 추진이 필요한 사업으로서 국회 소관 상임위원회의 동의를 받은 사업
    (item8 : Prop) -- 법령에 따라 추진하여야 하는 사업
    (item9 : Prop) -- 출연ㆍ보조기관의 인건비 및 경상비 지원, 융자 사업 등과 같이 예비타당성조사의 실익이 없는 사업
    (item10 : Prop) -- 지역 균형발전, 긴급한 경제ㆍ사회적 상황 대응 등을 위하여 국가 정책적으로 추진이 필요한 사업(종전에 경제성 부족 등을 이유로 예비타당성조사를 통과하지 못한 사업은 연계사업의 시행, 주변지역의 개발 등으로 해당 사업과 관련한 경제ㆍ사회 여건이 변동하였거나, 예비타당성조사 결과 등을 반영하여 사업을 재기획한 경우에 한정한다)으로서 다음 각 목의 요건을 모두 갖춘 사업. 이 경우, 예비타당성조사 면제 사업의 내역 및 사유를 지체 없이 국회 소관 상임위원회에 보고하여야 한다.
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제39조제2항. 대규모 개발사업예산의 편성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem39p2
    (item1 : Prop) -- 국가기간 교통망 구축을 위하여 필수적인 사업
    (item2 : Prop) -- 재해복구를 위하여 시급히 추진하여야 하는 사업
    (item3 : Prop) -- 공사가 지연될 경우 추가 재정부담이 큰 사업
    (item4 : Prop) -- 그 밖에 국민편익, 사업성격 및 효과 등을 고려하여 시급히 추진할 필요가 있는 사업
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제3항. 예산의 전용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p3
    (item1 : Prop) -- 당초 예산에 계상되지 아니한 사업을 추진하는 경우
    (item2 : Prop) -- 국회가 의결한 취지와 다르게 사업 예산을 집행하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 예산의 이용ㆍ이체 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem47p1
    (item1 : Prop) -- 법령상 지출의무의 이행을 위한 경비 및 기관운영을 위한 필수적 경비의 부족액이 발생하는 경우
    (item2 : Prop) -- 환율변동ㆍ유가변동 등 사전에 예측하기 어려운 불가피한 사정이 발생하는 경우
    (item3 : Prop) -- 재해대책 재원 등으로 사용할 시급한 필요가 있는 경우
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제2항. 세출예산의 이월 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem48p2
    (item1 : Prop) -- 명시이월비
    (item2 : Prop) -- 연도 내에 지출원인행위를 하고 불가피한 사유로 인하여 연도 내에 지출하지 못한 경비와 지출원인행위를 하지 아니한 그 부대경비
    (item3 : Prop) -- 지출원인행위를 위하여 입찰공고를 한 경비 중 입찰공고 후 지출원인행위까지 장기간이 소요되는 경우로서 대통령령으로 정하는 경비
    (item4 : Prop) -- 공익사업의 시행에 필요한 손실보상비로서 대통령령으로 정하는 경비
    (item5 : Prop) -- 경상적 성격의 경비로서 대통령령으로 정하는 경비
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제1항. 총사업비의 관리의 수치 요건 ‘2년 이상’. -/
abbrev bound50p1 (years : Nat) : Prop := years ≥ 2

/-- 제50조제2항. 총사업비의 관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem50p2
    (item1 : Prop) -- 총사업비 또는 국가의 재정지원 규모가 예비타당성조사 대상 규모에 미달하여 예비타당성조사를 실시하지 않았으나 사업추진 과정에서 총사업비와 국가의 재정지원 규모가 예비타당성조사 대상 규모로 증가한 사업
    (item2 : Prop) -- 예비타당성조사 대상사업 중 예비타당성조사를 거치지 않고 예산에 반영되어 추진 중인 사업
    (item3 : Prop) -- 총사업비가 대통령령으로 정하는 규모 이상 증가한 사업
    (item4 : Prop) -- 사업여건의 변동 등으로 해당 사업의 수요예측치가 대통령령으로 정하는 규모 이상 감소한 사업
    (item5 : Prop) -- 그 밖에 예산낭비 우려가 있는 등 타당성을 재조사할 필요가 있는 사업
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제3항. 총사업비의 관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem50p3
    (item1 : Prop) -- 사업의 상당부분이 이미 시공되어 매몰비용이 차지하는 비중이 큰 경우
    (item2 : Prop) -- 총사업비 증가의 주요 원인이 법정경비 반영 및 상위계획의 변경 등과 같이 타당성재조사의 실익이 없는 경우
    (item3 : Prop) -- 지역 균형발전, 긴급한 경제ㆍ사회적 상황에 대응할 목적으로 추진되는 사업의 경우
    (item4 : Prop) -- 재해예방ㆍ복구 지원 또는 안전 문제 등으로 시급한 추진이 필요한 사업의 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제2항. 예비비의 관리와 사용 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems51p2
    (item1 : Prop) -- 해당 회계연도 예산을 편성할 때 예측이 불가능하였을 것
    (item2 : Prop) -- 해당 회계연도 중 시급하게 지출할 필요성이 있을 것
    (item3 : Prop) -- 기존에 편성된 예산으로 충당하기 어려울 것
    (item4 : Prop) -- 해당 회계연도 내 집행이 가능할 것
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제68조제1항. 기금운용계획안의 국회제출 등의 수치 요건 ‘120일 전까지’. -/
abbrev bound68p1 (days : Nat) : Prop := days ≥ 120

/-- 제70조제3항. 기금운용계획의 변경 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem70p3
    (item1 : Prop) -- 별표 3에 규정된 금융성 기금 외의 기금은 주요항목 지출금액의 변경범위가 10분의 2 이하
    (item2 : Prop) -- 별표 3에 규정된 금융성 기금은 주요항목 지출금액의 변경범위가 10분의 3 이하. 다만, 기금의 관리 및 운용에 소요되는 경상비에 해당하는 주요항목 지출금액에 대하여는 10분의 2 이하로 한다.
    (item3 : Prop) -- 다른 법률의 규정에 따른 의무적 지출금액
    (item4 : Prop) -- 다음 각 목의 어느 하나에 해당하는 지출금액
    (item5 : Prop) -- 기존 국채를 새로운 국채로 대체하기 위한 국채 원리금 상환
    (item6 : Prop) -- 일반회계 예산의 세입 부족을 보전하기 위한 목적으로 해당 연도에 이미 발행한 국채의 금액 범위에서 해당 연도에 예상되는 초과 조세수입을 이용한 국채 원리금 상환
    (item7 : Prop) -- 일반회계 예산의 세입 부족을 보전하거나 국채를 상환하기 위한 미래대응기금의 일반회계로의 전출금
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제70조제3항제7호. 미래대응기금의 일반회계 전출 목적. -/
abbrev futureFund (toGeneralAccount coverShortfall repayNationalBonds : Prop) : Prop :=
  toGeneralAccount ∧ (coverShortfall ∨ repayNationalBonds)

/-- 제73조의4제2항. 중장기 기금재정관리계획 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems73a4p2
    (item1 : Prop) -- 재정 수지 등의 전망과 근거 및 관리계획
    (item2 : Prop) -- 부채의 증감에 대한 전망과 근거 및 관리계획
    (item3 : Prop) -- 전년도 중장기 기금재정관리계획 대비 변동사항, 변동요인 및 관리계획 등에 대한 평가ㆍ분석
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제76조제4항. 자산운용위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p4
    (item1 : Prop) -- 해당 기금관리주체 및 수탁기관의 임ㆍ직원 또는 공무원
    (item2 : Prop) -- 자산운용에 관한 학식과 경험이 풍부한 사람으로서 대통령령으로 정하는 자격을 갖춘 사람
    : Prop :=
  item1 ∨ item2

/-- 제79조제1항. 자산운용지침의 제정 등의 수치 요건 ‘14일 이내’. -/
abbrev bound79p1 (days : Nat) : Prop := days ≤ 14

/-- 제79조제3항. 자산운용지침의 제정 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems79p3
    (item1 : Prop) -- 투자결정 및 위험관리 등에 관련된 기준과 절차에 관한 사항
    (item2 : Prop) -- 투자자산별 배분에 관한 사항
    (item3 : Prop) -- 자산운용 실적의 평가 및 공시에 관한 사항
    (item4 : Prop) -- 보유주식의 의결권 행사에 대한 기준과 절차에 관한 사항
    (item5 : Prop) -- 자산운용과 관련된 부정행위 등을 방지하기 위하여 자산운용업무를 수행하는 자가 지켜야 할 사항
    (item6 : Prop) -- 그 밖에 자산운용과 관련하여 기금관리주체가 필요하다고 인정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제82조제1항. 기금운용의 평가의 주기 중 ‘3년마다’. -/
def intervalYears82p1 : Nat := 3

/-- 제85조의4제1항. 재정사업 성과관리 기본계획의 수립 등의 주기 중 ‘5년마다’. -/
def intervalYears85a4p1 : Nat := 5

/-- 제89조제1항. 추가경정예산안의 편성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem89p1
    (item1 : Prop) -- 전쟁이나 대규모 재해(「재난 및 안전관리 기본법」 제3조에서 정의한 자연재난과 사회재난의 발생에 따른 피해를 말한다)가 발생한 경우
    (item2 : Prop) -- 경기침체, 대량실업, 남북관계의 변화, 경제협력과 같은 대내ㆍ외 여건에 중대한 변화가 발생하였거나 발생할 우려가 있는 경우
    (item3 : Prop) -- 법령에 따라 국가가 지급하여야 하는 지출이 발생하거나 증가하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제91조제2항. 국가채무의 관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem91p2
    (item1 : Prop) -- 국가의 회계 또는 기금(재원의 조성 및 운용방식 등에 따라 실질적으로 국가의 회계 또는 기금으로 보기 어려운 회계 또는 기금으로서 대통령령으로 정하는 회계 또는 기금은 제외한다. 이하 이 항에서 같다)이 발행한 채권
    (item2 : Prop) -- 국가의 회계 또는 기금의 차입금
    (item3 : Prop) -- 국가의 회계 또는 기금의 국고채무부담행위
    (item4 : Prop) -- 그 밖에 제1호 및 제2호에 준하는 채무로서 대통령령으로 정하는 채무
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제91조제3항. 국가채무의 관리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem91p3
    (item1 : Prop) -- 「국고금관리법」 제32조제1항의 규정에 따른 재정증권 또는 한국은행으로부터의 일시차입금
    (item2 : Prop) -- 제2항제1호에 해당하는 채권 중 국가의 회계 또는 기금이 인수 또는 매입하여 보유하고 있는 채권
    (item3 : Prop) -- 제2항제2호에 해당하는 차입금 중 국가의 다른 회계 또는 기금으로부터의 차입금
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound102n1 (years : Nat) : Prop := years ≤ 5

/-- 제102조. 벌칙의 수치 요건 ‘10년 이하’. -/
abbrev bound102n2 (years : Nat) : Prop := years ≤ 10

end KoreanLaw.NationalFinance
