import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공적자금관리 특별법 -/

namespace KoreanLaw.PublicFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공적자금» : LegalTerm .publicFunds :=
  ⟨"공적자금", "제2조제1호", "“공적자금”이란 다음 각 목의 기금 또는 재산 등에서 금융회사등 또는 기업의 구조조정에 지원되는 자금을 말한다.\n가. 「예금자보호법」에 따른 예금보험기금채권상환기금 및 예금보험기금. 다만, 예금보험기금의 경우에는 다음 어느 하나에 해당하는 재원(財源)을 수입으로 한 경우만 해당한다.\n1) 정부의 출연금\n2) 「예금자보호법」 제26조의2에 따라 정부가 원리금 상환에 대하여 보증한 예금보험기금채권으로 조성된 자금\n3) 「예금자보호법」 제24조의2에 따라 정부가 예금보험공사에 양여한 국유재산\n나. 「한국자산관리공사 설립 등에 관한 법률」에 따른 부실채권정리기금 및 구조조정기금\n다. 「공공자금관리기금법」에 따른 공공자금관리기금\n라. 「국유재산법」에 따른 국유재산\n마. 「한국은행법」에 따른 한국은행이 금융회사등에 출자한 자금\n바. 「공공차관의 도입 및 관리에 관한 법률」에 따른 공공차관\n사. 「금융산업의 구조개선에 관한 법률」에 따른 금융안정기금"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .publicFunds :=
  ⟨"금융회사등", "제2조제2호", "“금융회사등”이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「금융산업의 구조개선에 관한 법률」에 따른 금융기관\n나. 「예금자보호법」에 따른 부보금융회사(이하 “부보금융회사”라 한다)\n다. 「한국자산관리공사 설립 등에 관한 법률」에 따른 금융회사등"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«공적자금관리위원회» : Institution .publicFunds :=
  ⟨"공적자금관리위원회", "제3조제1항", .required, "공적자금의 운용 등에 관한 사항을 종합적으로 심의ㆍ조정하기 위하여 금융위원회에 공적자금관리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .publicFunds :=
  ⟨"소위원회", "제12조제1항", .optional, "위원회의 기능을 효율적으로 수행하기 위하여 필요한 경우에는 소위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조. 해당 연도의 유효한 발간 월일과 백서 발간 의무. -/
abbrev whitePaper (issued : Prop) (month day : Nat) : Prop :=
  issued ∧ (month < 8 ∨ (month = 8 ∧ day ≤ 31))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 위원의 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 공평한 손실분담의 원칙 등 중 ‘2회 이상’. -/
abbrev bound14p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조제1항. 국회에 대한 보고 등 중 ‘1회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제1항. 국회에 대한 보고 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 금융회사등과의 이행약정 체결 등 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제17조제6항. 금융회사등과의 이행약정 체결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조. 백서 발간 중 ‘매년’의 주기. -/
abbrev annual21 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.PublicFunds
