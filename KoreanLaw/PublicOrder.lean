import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 질서위반행위규제법 -/

namespace KoreanLaw.PublicOrder

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«질서위반행위» : LegalTerm .publicOrder :=
  ⟨"질서위반행위", "제2조제1호", "“질서위반행위”란 법률(지방자치단체의 조례를 포함한다. 이하 같다)상의 의무를 위반하여 과태료를 부과하는 행위를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 행위를 제외한다.\n가. 대통령령으로 정하는 사법(私法)상ㆍ소송법상 의무를 위반하여 과태료를 부과하는 행위\n나. 대통령령으로 정하는 법률에 따른 징계사유에 해당하여 과태료를 부과하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정청» : LegalTerm .publicOrder :=
  ⟨"행정청", "제2조제2호", "“행정청”이란 행정에 관한 의사를 결정하여 표시하는 국가 또는 지방자치단체의 기관, 그 밖의 법령 또는 자치법규에 따라 행정권한을 가지고 있거나 위임 또는 위탁받은 공공단체나 그 기관 또는 사인(私人)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«당사자» : LegalTerm .publicOrder :=
  ⟨"당사자", "제2조제3호", "“당사자”란 질서위반행위를 한 자연인 또는 법인(법인이 아닌 사단 또는 재단으로서 대표자 또는 관리인이 있는 것을 포함한다. 이하 같다)을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 질서위반행위 법정주의. -/
abbrev legality (imposeFine statutoryBasis : Prop) := imposeFine → statutoryBasis

/-- 제7조. 고의 또는 과실이 없는 때의 과태료 배제. -/
abbrev lackOfFault (intent negligence fine : Prop) := ¬ (intent ∨ negligence) → ¬ fine

/-- 제8조. 위법성의 착오에 정당한 이유가 있는 경우. -/
abbrev mistake (believedLawful justified : Prop) := believedLawful ∧ justified

/-- 제9조. 다른 법률의 특별규정을 유보한 책임연령. -/
abbrev ageExemption (age : Nat) (specialRule : Prop) := age < 14 ∧ ¬ specialRule

/-- 제10조제1항. 심신장애로 인한 판단·행위 능력의 결여. -/
abbrev incapacity (lossOfJudgmentDueToDisorder lossOfControlDueToDisorder : Prop) :=
  lossOfJudgmentDueToDisorder ∨ lossOfControlDueToDisorder

/-- 제12조제1항. 다수인의 가담 시 각자의 행위 의제. -/
abbrev participation (participants : Nat) (eachDeemedActor : Prop) := 2 ≤ participants → eachDeemedActor

/-- 제13조제1항. 한 행위가 여러 질서위반행위에 해당할 때 가장 중한 과태료. -/
def highestFine (first second : Nat) (others : List Nat) : Nat :=
  others.foldl max (max first second)

/-- 제16조제1항. 의견 제출 기회의 최저 기간. -/
abbrev opportunity (days : Nat) := 10 ≤ days

/-- 제20조. 부과 통지를 받은 날부터 서면 이의제기 및 처분의 효력 상실. -/
abbrev objection (days : Nat) (written filedWithAgency : Prop) :=
  days ≤ 60 ∧ written ∧ filedWithAgency
abbrev effect (properObjection remainsEffective : Prop) := properObjection → ¬ remainsEffective

/-- 제21조제1항 본문. 법원 통보 기한의 일수. -/
def notificationDays : Nat := 14

end KoreanLaw.PublicOrder
