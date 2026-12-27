import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지뢰피해자 지원에 관한 특별법 -/

namespace KoreanLaw.MineVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지뢰사고» : LegalTerm .mineVictims :=
  ⟨"지뢰사고", "제2조제1호", "“지뢰사고”란 「지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률」 제2조제1호에 따른 지뢰의 폭발로 인하여 사람이 사망하거나 상이(傷痍)를 입은 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .mineVictims :=
  ⟨"피해자", "제2조제2호", "“피해자”란 1953년 7월 27일 한국 군사정전에 관한 협정이 체결된 이후부터 이 법 시행일 3년 전까지의 지뢰사고로 인하여 사망(상이를 입고 그 후유증으로 인하여 사망한 사람을 포함한다. 이하 같다)하거나 상이(대통령령으로 정하는 질병을 포함한다. 이하 같다)를 입은 사람을 말한다. 다만, 군인 등 공무원이 직무수행과 관련하여 사망하거나 상이를 입은 경우는 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .mineVictims :=
  ⟨"유족", "제2조제3호", "“유족”이란 피해자로서 사망하거나 사망한 것으로 인정된 사람의 「민법」에 따른 재산상속인을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«피해자 지원 심의위원회» : Institution .mineVictims :=
  ⟨"피해자 지원 심의위원회", "제3조제1항", .required, "피해자 및 그 유족의 지원에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국방부장관 소속으로 피해자 지원 심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 피해자 또는 유족에의 해당 여부\n2. 지뢰사고로 인한 피해의 사실 여부\n3. 지뢰사고로 인한 피해의 과실 여부 및 정도에 관한 사항\n4. 피해자 또는 유족에 대한 위로금 및 의료지원금의 지급에 관한 사항\n5. 피해자 관련 단체의 지원에 관한 사항\n6. 그 밖에 피해자의 지원 등과 관련하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 위로금등 지급 또는 부지급 결정일부터 신청인에 대한 결정서 정본 송달. -/
abbrev service (approved refused served : Prop) (days : Nat) : Prop :=
  approved ∨ refused → served ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 피해자 지원 심의위원회 중 ‘15명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제3조제3항. 피해자 지원 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 위로금등의 지급제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 지급결정 중 ‘5개월 이내’. -/
abbrev bound9 (months : Nat) : Prop :=
  months ≤ 5

/-- 제9조. 지급결정 중 ‘5개월 이내’. -/
abbrev bound9n2 (months : Nat) : Prop :=
  months ≤ 5

/-- 제10조제1항. 결정서 송달 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제1항. 위로금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.MineVictims
