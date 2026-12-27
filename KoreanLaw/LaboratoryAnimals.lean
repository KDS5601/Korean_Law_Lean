import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 실험동물에 관한 법률 -/

namespace KoreanLaw.LaboratoryAnimals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동물실험» : LegalTerm .laboratoryAnimals :=
  ⟨"동물실험", "제2조제1호", "“동물실험”이란 교육ㆍ시험ㆍ연구 및 생물학적 제제(製劑)의 생산 등 과학적 목적을 위하여 실험동물을 대상으로 실시하는 실험 또는 그 과학적 절차를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«실험동물» : LegalTerm .laboratoryAnimals :=
  ⟨"실험동물", "제2조제2호", "“실험동물”이란 동물실험을 목적으로 사용 또는 사육되는 척추동물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재해» : LegalTerm .laboratoryAnimals :=
  ⟨"재해", "제2조제3호", "“재해”란 동물실험으로 인한 사람과 동물의 감염, 전염병 발생, 유해물질 노출 및 환경오염 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«동물실험시설» : LegalTerm .laboratoryAnimals :=
  ⟨"동물실험시설", "제2조제4호", "“동물실험시설”이란 동물실험 또는 이를 위하여 실험동물을 사육하는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«실험동물생산시설» : LegalTerm .laboratoryAnimals :=
  ⟨"실험동물생산시설", "제2조제5호", "“실험동물생산시설”이란 실험동물을 생산 및 사육하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«운영자» : LegalTerm .laboratoryAnimals :=
  ⟨"운영자", "제2조제6호", "“운영자”란 동물실험시설 혹은 실험동물생산시설을 운영하는 자를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«실험동물운영위원회» : Institution .laboratoryAnimals :=
  ⟨"실험동물운영위원회", "제7조제1항", .qualified, "동물실험시설에는 동물실험의 윤리성, 안전성 및 신뢰성 등을 확보하기 위하여 실험동물운영위원회를 설치ㆍ운영하여야 한다. 다만, 해당 동물실험시설에 「동물보호법」 제51조제1항에 따른 동물실험윤리위원회가 설치되어 있고(「동물보호법」 제51조제2항에 따라 동물실험윤리위원회를 설치한 것으로 보는 경우를 포함한다), 그 위원회의 구성이 제2항 및 제3항의 요건을 충족하는 경우에는 그 위원회를 실험동물운영위원회로 본다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«실험동물협회» : Institution .laboratoryAnimals :=
  ⟨"실험동물협회", "제23조제1항", .optional, "동물실험의 신뢰성 증진 및 실험동물산업의 건전한 발전을 위하여 실험동물협회(이하 “협회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 등록사항 변경등록과 총리령상 경미한 사항의 식품의약품안전처장 보고. -/
abbrev change (intendsChange minor registered reportedToMFDS : Prop) : Prop :=
  (intendsChange ∧ ¬minor → registered) ∧ (intendsChange ∧ minor → reportedToMFDS)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 실험동물운영위원회 설치 등 중 ‘4명 이상 15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 4 ∧ people ≤ 15

/-- 제7조제3항. 실험동물운영위원회 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 동물실험 실태보고 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조제2항. 동물실험 실태보고 중 각 호의 결합(모두). -/
abbrev allItems22p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제24조제1항. 지정 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제2항. 지정 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조제4항. 과징금 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제6항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제7항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LaboratoryAnimals
