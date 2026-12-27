import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 근로복지기본법 -/

namespace KoreanLaw.WorkerWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .workerWelfare :=
  ⟨"근로자", "제2조제1호", "\"근로자\"란 직업의 종류와 관계없이 임금을 목적으로 사업이나 사업장에 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .workerWelfare :=
  ⟨"사용자", "제2조제2호", "\"사용자\"란 사업주 또는 사업 경영 담당자, 그 밖에 근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주택사업자» : LegalTerm .workerWelfare :=
  ⟨"주택사업자", "제2조제3호", "\"주택사업자\"란 근로자에게 분양 또는 임대하는 것을 목적으로 주택을 건설하거나 구입하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«우리사주조합» : LegalTerm .workerWelfare :=
  ⟨"우리사주조합", "제2조제4호", "\"우리사주조합\"이란 주식회사의 소속 근로자가 그 주식회사의 주식을 취득ㆍ관리하기 위하여 이 법에서 정하는 요건을 갖추어 설립한 단체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«우리사주» : LegalTerm .workerWelfare :=
  ⟨"우리사주", "제2조제5호", "\"우리사주\"란 주식회사의 소속 근로자 등이 그 주식회사에 설립된 우리사주조합을 통하여 취득하는 그 주식회사의 주식을 말한다."⟩

/-- 제35조제6항. 설치 선언. -/
def «설치».«우리사주운영위원회» : Institution .workerWelfare :=
  ⟨"우리사주운영위원회", "제35조제6항", .optional, "우리사주제도 실시회사와 우리사주조합은 우리사주조합에 대한 지원내용, 지원조건 등을 협의하기 위하여 대통령령으로 정하는 바에 따라 우리사주제도 실시회사와 우리사주조합을 각각 대표하는 같은 수의 위원으로 우리사주운영위원회를 둘 수 있다."⟩

/-- 제86조의4제1항. 설치 선언. -/
def «설치».«공동근로복지기금협의회» : Institution .workerWelfare :=
  ⟨"공동근로복지기금협의회", "제86조의4제1항", .required, "공동기금법인은 기금의 운용에 관한 주요사항을 협의ㆍ결정하기 위하여 공동근로복지기금협의회(이하 \"공동기금협의회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 사업주 및 노동조합의 책무. -/
abbrev employerDuty (employer welfareEffort policyCooperation : Prop) : Prop :=
  employer → welfareEffort ∧ policyCooperation

/-- 제7조제1항. 재원의 조성 등. -/
abbrev financing (state localGov activeFundingEffort : Prop) : Prop :=
  (state ∨ localGov) → activeFundingEffort

/-- 제9조제1항. 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제9조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items9p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제16조제1항. 근로자주택자금의 융자 중 각 호의 결합(어느 하나). -/
abbrev items16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 신용보증 지원 및 대상 중 각 호의 결합(모두). -/
abbrev items22p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제25조. 통지의무 중 각 호의 결합(어느 하나). -/
abbrev items25 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 우리사주조합의 설립 중 수치 기준 ‘2명 이상’. -/
abbrev bound33p1 (people : Nat) : Prop := 2 ≤ people

/-- 제34조제2항. 우리사주조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev items34p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제4항. 우리사주조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev items34p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제3항. 우리사주매수선택권의 부여의 범위 등 중 각 호의 결합(모두). -/
abbrev items39p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제39조제4항. 우리사주매수선택권의 부여의 범위 등 중 수치 기준 ‘6개월 이상’. -/
abbrev bound39p4_1 (months : Nat) : Prop := 6 ≤ months

/-- 제39조제4항. 우리사주매수선택권의 부여의 범위 등 중 수치 기준 ‘2년 이하’. -/
abbrev bound39p4_2 (years : Nat) : Prop := years ≤ 2

/-- 제40조. 우리사주매수선택권 부여의 취소 중 각 호의 결합(어느 하나). -/
abbrev items40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의2제1항. 우리사주 취득 강요금지 등 중 각 호의 결합(어느 하나). -/
abbrev items42s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제3항. 우리사주의 예탁 등 중 각 호의 결합(어느 하나). -/
abbrev items43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제3항. 예탁 우리사주의 손실보전거래 중 각 호의 결합(모두). -/
abbrev items43s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제43조의3. 예탁 우리사주 대여 중 각 호의 결합(모두). -/
abbrev items43s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제45조제3항. 비상장법인의 우리사주의 처분 중 주기 ‘매년’. -/
def intervalYears45p3 : Nat := 1

/-- 제45조의2제1항. 비상장법인의 우리사주 환매수 중 각 호의 결합(모두). -/
abbrev items45s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제45조의2제3항. 비상장법인의 우리사주 환매수 중 수치 기준 ‘6개월 이내’. -/
abbrev bound45s2p3 (months : Nat) : Prop := months ≤ 6

/-- 제45조의2제4항. 비상장법인의 우리사주 환매수 중 수치 기준 ‘30일 이내’. -/
abbrev bound45s2p4 (days : Nat) : Prop := days ≤ 30

/-- 제47조제1항. 우리사주조합의 해산 중 각 호의 결합(어느 하나). -/
abbrev items47p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제6항. 법인격 및 설립 중 각 호의 결합(어느 하나). -/
abbrev items52p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제1항. 복지기금협의회의 구성 중 수치 기준 ‘2명 이상’. -/
abbrev bound55p1_1 (people : Nat) : Prop := 2 ≤ people

/-- 제55조제1항. 복지기금협의회의 구성 중 수치 기준 ‘10명 이하’. -/
abbrev bound55p1_2 (people : Nat) : Prop := people ≤ 10

/-- 제58조제1항. 이사 및 감사 중 수치 기준 ‘3명 이내’. -/
abbrev bound58p1 (people : Nat) : Prop := people ≤ 3

/-- 제62조제2항. 기금법인의 사업 중 각 호의 결합(어느 하나). -/
abbrev items62p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조의6제2항. 기본재산의 공동기금 사업에의 사용 중 각 호의 결합(어느 하나). -/
abbrev items86s6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조의2제1항. 특수형태근로종사자 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev items95s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제96조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items96 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제96조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound96_1 (years : Nat) : Prop := years ≤ 1

/-- 제96조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound96_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제97조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items97 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제97조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound97_1 (years : Nat) : Prop := years ≤ 1

/-- 제97조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound97_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제99조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound99p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제99조제2항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound99p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제99조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items99p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제3항. 과태료 중 수치 기준 ‘200만원 이하’. -/
abbrev bound99p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 200

/-- 제99조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items99p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제99조제4항. 과태료 중 수치 기준 ‘100만원 이하’. -/
abbrev bound99p4 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 100

end KoreanLaw.WorkerWelfare
