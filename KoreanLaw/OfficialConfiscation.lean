import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원범죄에 관한 몰수 특례법 -/

namespace KoreanLaw.OfficialConfiscation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정공무원범죄» : LegalTerm .officialConfiscation :=
  ⟨"특정공무원범죄", "제2조제1호", "“특정공무원범죄”란 다음 각 목의 어느 하나에 해당하는 죄[해당 죄와 다른 죄가 「형법」 제40조에 따른 상상적 경합(想像的 競合) 관계인 경우에는 그 다른 죄를 포함한다]를 말한다.\n가. 「형법」 제129조부터 제132조까지의 죄\n나. 「회계관계직원 등의 책임에 관한 법률」 제2조제1호ㆍ제2호 또는 제4호(같은 조 제1호 또는 제2호에 규정된 사람의 보조자로서 그 회계사무의 일부를 처리하는 사람만 해당한다)에 규정된 사람이 국고(國庫) 또는 지방자치단체에 손실을 입힐 것을 알면서도 그 직무에 관하여 범한 「형법」 제355조의 죄\n다. 「특정범죄가중처벌 등에 관한 법률」 제2조 및 제5조의 죄"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«불법수익» : LegalTerm .officialConfiscation :=
  ⟨"불법수익", "제2조제2호", "“불법수익”이란 특정공무원범죄의 범죄행위로 얻은 재산을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«불법수익에서 유래한 재산» : LegalTerm .officialConfiscation :=
  ⟨"불법수익에서 유래한 재산", "제2조제3호", "“불법수익에서 유래한 재산”이란 불법수익의 과실(果實)로서 얻은 재산, 불법수익의 대가로서 얻은 재산, 이들 재산의 대가로서 얻은 재산 등 불법수익이 변형되거나 증식되어 형성된 재산(불법수익이 불법수익과 관련 없는 재산과 합하여져 변형되거나 증식된 경우에는 불법수익에서 비롯된 부분으로 한정한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«불법재산» : LegalTerm .officialConfiscation :=
  ⟨"불법재산", "제2조제4호", "“불법재산”이란 불법수익과 불법수익에서 유래한 재산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제4항. 제3항 각 호 외의 참가신청 허가 의무와 검사의 몰수 불가·불필요 의견 인정 예외. -/
abbrev intervention (excluded acceptedImpossibility acceptedNoNeed allowed : Prop) : Prop :=
  ¬excluded ∧ ¬acceptedImpossibility ∧ ¬acceptedNoNeed → allowed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조. 몰수재판에 따른 등기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 참가 절차 중 ‘14일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제14조제3항. 참가 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 몰수재판의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 몰수보전명령의 실효 중 ‘30일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제1항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제3항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제4항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제5항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제6항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.OfficialConfiscation
