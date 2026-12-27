import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 회계관계직원 등의 책임에 관한 법률 -/

namespace KoreanLaw.AccountingLiability

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«회계관계직원» : LegalTerm .accountingLiability :=
  ⟨"회계관계직원", "제2조", "이 법에서 “회계관계직원”이란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 「국가재정법」, 「국가회계법」, 「국고금관리법」 등 국가의 예산 및 회계에 관계되는 사항을 정한 법령에 따라 국가의 회계사무를 집행하는 사람으로서 다음 각 목의 어느 하나에 해당하는 사람\n가. 수입징수관, 재무관, 지출관, 계약관 및 현금출납 공무원\n나. 유가증권 취급 공무원\n다. 선사용자금출납명령관\n라. 기금의 회계사무를 처리하는 사람\n마. 채권관리관\n바. 물품관리관, 물품운용관, 물품출납 공무원 및 물품 사용 공무원\n사. 재산관리관\n아. 국세환급금의 지급을 명하는 공무원\n자. 관세환급금의 지급을 명하는 공무원\n차. 회계책임관\n카. 그 밖에 국가의 회계사무를 처리하는 사람\n타. 가목부터 카목까지에 규정된 사람의 대리자, 분임자(分任者) 또는 분임자의 대리자\n2. 「지방재정법」 및 「지방회계법」 등 지방자치단체의 예산 및 회계에 관계되는 사항을 정한 법령에 따라 지방자치단체의 회계사무를 집행하는 사람으로서 다음 각 목의 어느 하나에 해당하는 사람\n가. 징수관, 재무관, 지출원, 출납원, 물품관리관 및 물품 사용 공무원\n나. 가목에 규정되지 아니한 사람으로서 제1호 각 목에 규정된 사람이 집행하는 회계사무에 준하는 사무를 처리하는 사람\n3. 「감사원법」에 따라 감사원의 감사를 받는 단체 등의 회계사무를 집행하는 사람으로서 다음 각 목의 어느 하나에 해당하는 사람\n가. 관계 법령, 정관, 사규(社規) 등에 규정된 사람\n나. 관계 법령, 정관, 사규 등에 따라 임명된 사람\n다. 가목 또는 나목의 대리자, 분임자 또는 분임자의 대리자\n4. 제1호부터 제3호까지에 규정된 사람의 보조자로서 그 회계사무의 일부를 처리하는 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 제1항·제2항의 손해에 대한 회계관계직원의 기여도별 변상과 불분명할 때 균등 간주. -/
abbrev sharedDamage (apportioned unclear deemedEqual : Prop) (employees : Nat) : Prop :=
  (employees ≥ 2 → apportioned) ∧ (employees ≥ 2 ∧ unclear → deemedEqual)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제4항. 회계관계직원의 변상책임 중 ‘2명 이상’. -/
abbrev bound4p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조. 변상금액의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 감사원의 판정 전의 회계관계직원의 변상책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.AccountingLiability
